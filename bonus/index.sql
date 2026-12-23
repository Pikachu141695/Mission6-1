-- 보너스 1: 인덱스를 만들기 전과 후의 실행 계획을 비교합니다.
-- 실행: sqlite3 library.db ".read bonus/index.sql"
-- EXPLAIN QUERY PLAN은 SQLite 전용입니다. 출력 문구는 버전에 따라 다를 수 있습니다.

DROP INDEX IF EXISTS idx_loans_member;

.print '--- 인덱스 만들기 전 ---'
EXPLAIN QUERY PLAN
SELECT loan_id, book_id, loaned_on FROM loans WHERE member_id = 2;

CREATE INDEX idx_loans_member ON loans (member_id);

.print '--- 인덱스 만든 뒤 ---'
EXPLAIN QUERY PLAN
SELECT loan_id, book_id, loaned_on FROM loans WHERE member_id = 2;

-- 직접 채우기 (만들기 전 출력):
-- 직접 채우기 (만든 뒤 출력):
-- 직접 채우기 (무엇이 달라졌고, 이 인덱스를 둘지에 대한 판단과 이유):
