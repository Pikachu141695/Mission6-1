-- 보너스 2: '과학' 분야 책을 빌린 적이 있는 회원을 두 방식으로 조회합니다.
-- 실행: sqlite3 library.db ".read bonus/join_vs_subquery.sql"
.headers on
.mode box

.print '--- JOIN ---'
-- 한 회원이 여러 번 빌리면 행이 겹치므로 DISTINCT를 씁니다.
SELECT DISTINCT m.member_id, m.name
FROM members AS m
JOIN loans      AS l ON l.member_id = m.member_id
JOIN books      AS b ON b.book_id = l.book_id
JOIN categories AS c ON c.category_id = b.category_id
WHERE c.name = '과학'
ORDER BY m.member_id;

.print '--- 서브쿼리 ---'
SELECT m.member_id, m.name
FROM members AS m
WHERE m.member_id IN (
    SELECT l.member_id
    FROM loans AS l
    WHERE l.book_id IN (
        SELECT b.book_id
        FROM books AS b
        WHERE b.category_id = (SELECT category_id FROM categories WHERE name = '과학')
    )
)
ORDER BY m.member_id;

.print '--- JOIN 실행 계획 ---'
EXPLAIN QUERY PLAN
SELECT DISTINCT m.member_id, m.name
FROM members AS m
JOIN loans      AS l ON l.member_id = m.member_id
JOIN books      AS b ON b.book_id = l.book_id
JOIN categories AS c ON c.category_id = b.category_id
WHERE c.name = '과학'
ORDER BY m.member_id;

.print '--- 서브쿼리 실행 계획 ---'
EXPLAIN QUERY PLAN
SELECT m.member_id, m.name
FROM members AS m
WHERE m.member_id IN (
    SELECT l.member_id
    FROM loans AS l
    WHERE l.book_id IN (
        SELECT b.book_id
        FROM books AS b
        WHERE b.category_id = (SELECT category_id FROM categories WHERE name = '과학')
    )
)
ORDER BY m.member_id;

-- 직접 채우기 (두 결과가 같은지):
-- 직접 채우기 (실행 계획의 차이):
-- 직접 채우기 (어느 쪽을 쓸지에 대한 판단과 이유):
