-- 관찰 1-1: 한 표에 회원 정보를 반복해서 저장합니다.
-- 실행: sqlite3 practice.db ".read practice/01_duplicate.sql"
.headers on
.mode box

DROP TABLE IF EXISTS loans_flat;
CREATE TABLE loans_flat (
    loan_id      INTEGER PRIMARY KEY,
    member_name  TEXT NOT NULL,
    member_phone TEXT NOT NULL,
    book_title   TEXT NOT NULL
);

-- 같은 회원의 전화번호가 세 번 들어갑니다.
INSERT INTO loans_flat VALUES
    (1, '김하늘', '010-0000-0001', '달빛 골목의 우체부'),
    (2, '김하늘', '010-0000-0001', '손으로 익히는 SQL'),
    (3, '김하늘', '010-0000-0001', '별을 세는 방법');

.print '--- 수정 전 ---'
SELECT * FROM loans_flat;

-- 전화번호가 바뀌었는데 한 행만 고친 상황
UPDATE loans_flat SET member_phone = '010-0000-9999' WHERE loan_id = 1;

.print '--- 한 행만 수정한 뒤 ---'
SELECT * FROM loans_flat;
