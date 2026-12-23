-- 관찰 1-2: 회원 표와 대여 표로 나누고 같은 수정을 합니다.
-- 실행: sqlite3 practice.db ".read practice/02_split.sql"
PRAGMA foreign_keys = ON;
.headers on
.mode box

DROP TABLE IF EXISTS loans_split;
DROP TABLE IF EXISTS members_split;

CREATE TABLE members_split (
    member_id INTEGER PRIMARY KEY,
    name      TEXT NOT NULL,
    phone     TEXT NOT NULL
);
CREATE TABLE loans_split (
    loan_id    INTEGER PRIMARY KEY,
    member_id  INTEGER NOT NULL REFERENCES members_split (member_id),
    book_title TEXT NOT NULL
);

INSERT INTO members_split VALUES (1, '김하늘', '010-0000-0001');
INSERT INTO loans_split VALUES
    (1, 1, '달빛 골목의 우체부'),
    (2, 1, '손으로 익히는 SQL'),
    (3, 1, '별을 세는 방법');

.print '--- 수정 전 ---'
SELECT l.loan_id, m.name, m.phone, l.book_title
FROM loans_split AS l JOIN members_split AS m ON m.member_id = l.member_id
ORDER BY l.loan_id;

-- 전화번호는 회원 표의 한 곳만 고칩니다.
UPDATE members_split SET phone = '010-0000-9999' WHERE member_id = 1;

.print '--- 수정 후 ---'
SELECT l.loan_id, m.name, m.phone, l.book_title
FROM loans_split AS l JOIN members_split AS m ON m.member_id = l.member_id
ORDER BY l.loan_id;
