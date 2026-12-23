-- 동네 도서관 대여: 테이블 정의 (SQLite)
-- 다시 실행하면 기존 테이블과 데이터를 지우고 새로 만듭니다.

-- 외래 키 검사는 연결할 때마다 켜야 합니다. (SQLite 전용 PRAGMA)
PRAGMA foreign_keys = ON;

-- 자식 테이블부터 지웁니다.
DROP TABLE IF EXISTS loans;
DROP TABLE IF EXISTS books;
DROP TABLE IF EXISTS members;
DROP TABLE IF EXISTS categories;

-- 분야: 분야 하나에 책이 여러 권 (1:N)
CREATE TABLE categories (
    category_id INTEGER PRIMARY KEY,
    name        TEXT NOT NULL UNIQUE
);

-- 회원: 전화번호는 겹칠 수 없습니다.
CREATE TABLE members (
    member_id INTEGER PRIMARY KEY,
    name      TEXT NOT NULL,
    phone     TEXT NOT NULL UNIQUE,
    joined_on TEXT NOT NULL              -- 'YYYY-MM-DD'
);

-- 도서: 한 행은 책 한 종이고, 가진 권수는 total_copies에 적습니다.
CREATE TABLE books (
    book_id        INTEGER PRIMARY KEY,
    category_id    INTEGER NOT NULL REFERENCES categories (category_id),
    isbn           TEXT    NOT NULL UNIQUE,
    title          TEXT    NOT NULL,
    author         TEXT    NOT NULL,
    published_year INTEGER NOT NULL,
    total_copies   INTEGER NOT NULL CHECK (total_copies >= 1)
);

-- 대여: 회원 1:N 대여, 도서 1:N 대여
-- returned_on이 NULL이면 아직 반납하지 않은 것입니다.
CREATE TABLE loans (
    loan_id     INTEGER PRIMARY KEY,
    member_id   INTEGER NOT NULL REFERENCES members (member_id),
    book_id     INTEGER NOT NULL REFERENCES books (book_id),
    loaned_on   TEXT    NOT NULL,
    due_on      TEXT    NOT NULL,
    returned_on TEXT,
    CHECK (due_on >= loaned_on),
    CHECK (returned_on IS NULL OR returned_on >= loaned_on)
);
