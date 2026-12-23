-- 보너스 1 보충: 대여가 30만 건 쌓였을 때 Q1의 실행 시간을 잽니다.
-- library.db를 건드리지 않도록 따로 만든 big.db에서 실행합니다.
-- 실행: sqlite3 big.db ".read schema.sql"
--       sqlite3 big.db ".read sample_data.sql"
--       sqlite3 big.db ".read bonus/index_many_rows.sql"
-- 전용 문법: date()의 날짜 계산과 .timer는 SQLite 전용입니다. 가짜 이력을 만들고 시간을 재려고 썼습니다.
PRAGMA foreign_keys = ON;
.headers on
.mode box

-- 이미 반납한 가짜 대여 30만 건을 만듭니다. (재귀 WITH로 번호를 하나씩 늘립니다)
WITH RECURSIVE n(i) AS (
    SELECT 1000 UNION ALL SELECT i + 1 FROM n WHERE i < 300999
)
INSERT INTO loans (loan_id, member_id, book_id, loaned_on, due_on, returned_on)
SELECT i, 1 + i % 12, 1 + i % 14,
       date('2016-01-01', '+' || (i % 3900)      || ' days'),
       date('2016-01-01', '+' || (i % 3900 + 14) || ' days'),
       date('2016-01-01', '+' || (i % 3900 + 10) || ' days')
FROM n;

SELECT COUNT(*) AS loans, SUM(returned_on IS NULL) AS not_returned FROM loans;

.print '--- 인덱스 없음 ---'
.timer on
SELECT loan_id, member_id, book_id, due_on FROM loans
WHERE returned_on IS NULL AND due_on < '2026-12-23' ORDER BY due_on, loan_id LIMIT 5;
.timer off

CREATE INDEX idx_due_only ON loans (due_on);
.print '--- due_on 하나만 ---'
.timer on
SELECT loan_id, member_id, book_id, due_on FROM loans
WHERE returned_on IS NULL AND due_on < '2026-12-23' ORDER BY due_on, loan_id LIMIT 5;
.timer off
DROP INDEX idx_due_only;

CREATE INDEX idx_loans_open_due ON loans (returned_on, due_on);
.print '--- returned_on, due_on 함께 ---'
.timer on
SELECT loan_id, member_id, book_id, due_on FROM loans
WHERE returned_on IS NULL AND due_on < '2026-12-23' ORDER BY due_on, loan_id LIMIT 5;
.timer off
