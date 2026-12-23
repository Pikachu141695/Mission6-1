-- 보너스 1: Q1(반납일이 지난 대여)에 인덱스를 적용하기 전과 뒤를 비교합니다.
-- 실행: sqlite3 library.db ".read bonus/index.sql"
-- 먼저 schema.sql, sample_data.sql을 다시 실행해 Q9와 Q10이 바꾼 데이터를 되돌립니다.
-- 인덱스 컬럼: loans의 returned_on, due_on. 둘 다 기본 키도 UNIQUE도 아닙니다.
-- 전용 문법: EXPLAIN QUERY PLAN. SQLite에서 실행 계획을 보려고 썼습니다.
.headers on
.mode box
.nullvalue NULL

DROP INDEX IF EXISTS idx_loans_open_due;

.print '--- 적용 전: 실행 계획 ---'
EXPLAIN QUERY PLAN
SELECT loan_id, member_id, book_id, due_on
FROM loans
WHERE returned_on IS NULL
  AND due_on < '2026-12-23'
ORDER BY due_on, loan_id
LIMIT 5;

.print '--- 적용 전: 결과 ---'
SELECT loan_id, member_id, book_id, due_on
FROM loans
WHERE returned_on IS NULL
  AND due_on < '2026-12-23'
ORDER BY due_on, loan_id
LIMIT 5;

-- 미반납(returned_on이 NULL)끼리 모으고, 그 안에서 예정일 순으로 늘어놓은 색인입니다.
CREATE INDEX idx_loans_open_due ON loans (returned_on, due_on);

.print '--- 적용 뒤: 실행 계획 ---'
EXPLAIN QUERY PLAN
SELECT loan_id, member_id, book_id, due_on
FROM loans
WHERE returned_on IS NULL
  AND due_on < '2026-12-23'
ORDER BY due_on, loan_id
LIMIT 5;

.print '--- 적용 뒤: 결과 ---'
SELECT loan_id, member_id, book_id, due_on
FROM loans
WHERE returned_on IS NULL
  AND due_on < '2026-12-23'
ORDER BY due_on, loan_id
LIMIT 5;

-- 비교가 끝나면 원래 스키마로 되돌립니다.
DROP INDEX idx_loans_open_due;
