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

## 설계 이유 (직접 작성)

<!-- 직접 채우기: 왜 테이블을 이 4개로 나누었습니까? -->

<!-- 직접 채우기: 각 테이블의 한 행은 무엇을 뜻하고, 기본 키를 왜 그렇게 정했습니까? -->

<!-- 직접 채우기: 대여를 회원이나 책의 컬럼이 아니라 별도 테이블로 둔 이유는 무엇입니까? -->

<!-- 직접 채우기: NOT NULL, UNIQUE를 건 컬럼과 NULL을 허용한 returned_on을 왜 그렇게 정했습니까? -->
