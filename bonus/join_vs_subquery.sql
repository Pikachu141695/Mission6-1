-- 보너스 2: Q8의 질문 "한 번도 대여되지 않은 책은?"을 두 방식으로 풉니다.
-- 실행: sqlite3 library.db ".read bonus/join_vs_subquery.sql"
-- 두 쿼리 모두 공통 문법만 사용했습니다.
.headers on
.mode box

.print '--- 조인 ---'
-- 책을 모두 남기고(LEFT JOIN), 짝이 되는 대여가 없어 NULL로 채워진 행만 고릅니다.
SELECT b.book_id, b.title
FROM books AS b
LEFT JOIN loans AS l ON l.book_id = b.book_id
WHERE l.loan_id IS NULL
ORDER BY b.book_id;

.print '--- 서브쿼리 (Q8과 같은 쿼리) ---'
-- 안쪽 쿼리가 대여된 책 번호 목록을 만들고, 바깥 쿼리가 그 목록에 없는 책을 고릅니다.
SELECT book_id, title
FROM books
WHERE book_id NOT IN (SELECT book_id FROM loans)
ORDER BY book_id;
