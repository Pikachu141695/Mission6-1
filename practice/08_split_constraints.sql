-- 관찰 2 보충: 관찰 1에서 나눈 두 표에 제약을 모두 걸고 같은 네 가지 위반을 시도합니다.
-- 실행: sqlite3 practice.db ".read practice/08_split_constraints.sql"
-- SQLite는 이미 만든 컬럼에 제약을 붙일 수 없어 CREATE TABLE에서 선언합니다.
.headers on
.mode box

DROP TABLE IF EXISTS loans_split;
DROP TABLE IF EXISTS members_split;

CREATE TABLE members_split (
    member_id INTEGER PRIMARY KEY,
    name      TEXT NOT NULL,
    phone     TEXT NOT NULL UNIQUE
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

-- 검사를 끄면 없는 회원(999번)의 대여도 저장됩니다. 확인만 하고 ROLLBACK으로 되돌립니다.
PRAGMA foreign_keys = OFF;
BEGIN;
INSERT INTO loans_split VALUES (90, 999, '주인 없는 대여');
.print '--- 검사를 껐을 때: 999번 회원의 대여가 저장됨 ---'
SELECT * FROM loans_split WHERE member_id = 999;
.print '--- 회원 표와 JOIN하면 그 대여만 조용히 빠짐 ---'
SELECT (SELECT COUNT(*) FROM loans_split) AS loans,
       (SELECT COUNT(*) FROM loans_split AS l
        INNER JOIN members_split AS m ON m.member_id = l.member_id) AS loans_joined;
ROLLBACK;

-- 검사를 켜고 네 가지 위반을 시도합니다. 모두 오류가 나야 합니다.
PRAGMA foreign_keys = ON;
.print '--- 기본 키 중복 ---'
INSERT INTO members_split VALUES (1, '시험용', '010-0000-8881');
.print '--- 없는 회원을 가리키는 외래 키 ---'
INSERT INTO loans_split VALUES (91, 999, '시험용 책');
.print '--- NOT NULL ---'
INSERT INTO members_split VALUES (2, NULL, '010-0000-8882');
.print '--- UNIQUE ---'
INSERT INTO members_split VALUES (3, '시험용', '010-0000-0001');

.print '--- 거부된 뒤 행 수 (처음과 같음) ---'
SELECT (SELECT COUNT(*) FROM members_split) AS members,
       (SELECT COUNT(*) FROM loans_split)   AS loans;
