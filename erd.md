# ERD: 동네 도서관 대여

정의의 원본은 [schema.sql](schema.sql)입니다.

```mermaid
erDiagram
    categories ||--o{ books : "분야에 속한 책"
    members    ||--o{ loans : "회원의 대여"
    books      ||--o{ loans : "책의 대여"

    categories {
        INTEGER category_id PK
        TEXT name UK "NOT NULL"
    }
    members {
        INTEGER member_id PK
        TEXT name "NOT NULL"
        TEXT phone UK "NOT NULL"
        TEXT joined_on "NOT NULL"
    }
    books {
        INTEGER book_id PK
        INTEGER category_id FK "NOT NULL"
        TEXT isbn UK "NOT NULL"
        TEXT title "NOT NULL"
        TEXT author "NOT NULL"
        INTEGER published_year "NOT NULL"
        INTEGER total_copies "NOT NULL, 1 이상"
    }
    loans {
        INTEGER loan_id PK
        INTEGER member_id FK "NOT NULL"
        INTEGER book_id FK "NOT NULL"
        TEXT loaned_on "NOT NULL"
        TEXT due_on "NOT NULL, loaned_on 이상"
        TEXT returned_on "NULL 허용"
    }
```

## 관계

| 관계 | 뜻 | 외래 키 |
| --- | --- | --- |
| categories 1:N books | 분야 하나에 책이 0종 이상, 책은 분야 하나 | `books.category_id` |
| members 1:N loans | 회원 한 명에 대여가 0건 이상, 대여는 회원 한 명 | `loans.member_id` |
| books 1:N loans | 책 한 종에 대여가 0건 이상, 대여는 책 한 종 | `loans.book_id` |

회원과 책은 대여를 사이에 두고 N:M 관계가 됩니다.

## 키와 제약

| 테이블 | 기본 키 | UNIQUE (키가 아닌 컬럼) | 그 밖의 제약 |
| --- | --- | --- | --- |
| categories | `category_id` | `name` | `name` NOT NULL |
| members | `member_id` | `phone` | 모든 일반 컬럼 NOT NULL |
| books | `book_id` | `isbn` | 모든 일반 컬럼 NOT NULL, `total_copies >= 1` |
| loans | `loan_id` | 없음 | `returned_on`만 NULL 허용, 날짜 순서 CHECK 2개 |

외래 키에 `ON DELETE`를 따로 지정하지 않았습니다. 외래 키 검사를 켠 상태에서는 자식 행이 있는 부모 행을 지울 수 없습니다.

## 설계 이유

### 테이블을 4개로 나눈 이유

한 가지 사실은 한 곳에만 두려고 나눴습니다. 대여할 때마다 회원의 전화번호나 책 제목을 다시 적으면 [관찰 1](observations.md)처럼 일부만 고쳐져 값이 어긋납니다. 그래서 대여마다 바뀌는 것(누가, 무엇을, 언제)만 `loans`에 두고, 회원과 책의 정보는 따로 뗐습니다. 분야 이름은 여러 책이 함께 쓰므로 `categories`로 뗐습니다. 책마다 글자로 적으면 "컴퓨터"와 "컴퓨터 " 같은 오타가 서로 다른 분야로 세어집니다.

업무 질문 8개에 답할 때 필요한 정보가 어느 표에 있는지도 확인했습니다.

| 테이블 | 답하는 업무 질문 |
| --- | --- |
| `loans` | Q1 늦은 대여, Q3부터 Q5까지 대여 내역, Q6과 Q7 대여 건수, Q8 대여된 책 목록 |
| `members` | Q3부터 Q5까지와 Q7의 회원 이름 (Q3은 전화번호도) |
| `books` | Q2 새 책, Q3 책 제목, Q6 책의 분야, Q8 대여되지 않은 책 |
| `categories` | Q6 분야 이름 |

### 한 행의 뜻과 기본 키

| 테이블 | 한 행 | 기본 키를 이렇게 정한 이유 |
| --- | --- | --- |
| `categories` | 분야 하나 | 분야 이름은 나중에 바꿀 수 있어서 바뀌지 않는 번호를 씁니다. |
| `members` | 회원 한 명 | 이름은 같은 사람이 있을 수 있고 전화번호는 바뀝니다. 바뀌어도 대여 기록이 끊기지 않도록 번호를 씁니다. |
| `books` | 책 한 종 | ISBN을 잘못 입력해 고치더라도 대여 기록은 그대로 두려고 번호를 씁니다. ISBN에는 UNIQUE만 걸었습니다. |
| `loans` | 대여 한 건 | 같은 회원이 같은 책을 다시 빌릴 수 있어 회원 번호와 책 번호만으로는 구분되지 않습니다. |

### 대여를 별도 테이블로 둔 이유

회원 한 명이 여러 번 빌리고, 책 한 종도 여러 번 나갑니다. 대여를 `members`의 컬럼으로 두면 마지막 대여만 남거나, `대여1`, `대여2`처럼 컬럼을 계속 늘려야 합니다. `books`에 두어도 마찬가지입니다. 별도 테이블로 두면 빌릴 때마다 한 행을 더하면 되고 지난 이력도 남습니다. 회원과 책의 N:M 관계도 이렇게 해서 1:N 두 개로 풀립니다.

외래 키는 N쪽인 `loans`와 `books`에 뒀습니다. 대여 한 건의 회원은 한 명뿐이라 한 칸이면 충분하기 때문입니다.

### 제약을 정한 이유

- **NOT NULL:** 이름, 전화번호, 반납 예정일이 비면 늦은 책을 누구에게 언제 알릴지 답할 수 없습니다. 그래서 `returned_on`을 뺀 모든 일반 컬럼에 걸었습니다.
- **UNIQUE:** `phone`은 한 사람이 두 번 가입하는 것을, `isbn`은 같은 책이 두 번 등록되는 것을, `categories.name`은 같은 분야가 둘로 갈라지는 것을 막습니다. 가족이 번호 하나를 함께 쓰면 한 명만 등록할 수 있다는 불편은 있습니다.
- **NULL을 허용한 `returned_on`:** 빌린 직후에는 반납일이 아직 없습니다. NULL은 "아직 반납하지 않음"을 뜻하고 `IS NULL`로 바로 고를 수 있습니다. `0000-00-00` 같은 가짜 날짜를 넣으면 날짜를 비교할 때 진짜 날짜와 섞입니다.
- **CHECK:** 반납 예정일이나 반납일이 대여일보다 앞서는 입력과, 보유 권수가 0 이하인 입력을 막습니다.

## 샘플 데이터에서 보는 1:N

| 관계 | 1쪽의 한 행 | N쪽에 연결된 행 | 자식이 없는 부모 |
| --- | --- | --- | --- |
| categories 1:N books | 1번 소설 | 책 1, 2, 14번 | 10번 어린이 |
| members 1:N loans | 1번 김하늘 | 대여 1, 4, 9, 17, 24번 | 11번 한결, 12번 오보람 |
| books 1:N loans | 9번 손으로 익히는 SQL | 대여 3, 4, 7, 13, 20번 | 3, 6, 11, 13번 책 |

실행해서 확인한 결과는 [observations.md](observations.md)의 "샘플 데이터 확인"에 있습니다.
