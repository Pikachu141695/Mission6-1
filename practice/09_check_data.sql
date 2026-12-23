-- 샘플 데이터 확인: 테이블별 행 수, 1:N 관계의 실제 예, 자식이 없는 부모
-- 실행: sqlite3 library.db ".read practice/09_check_data.sql" (sample_data.sql 바로 다음에 실행)
.headers on
.mode box

.print '--- 테이블별 행 수 ---'
SELECT 'categories' AS table_name, COUNT(*) AS row_count FROM categories
UNION ALL SELECT 'members', COUNT(*) FROM members
UNION ALL SELECT 'books',   COUNT(*) FROM books
UNION ALL SELECT 'loans',   COUNT(*) FROM loans;

.print '--- categories 1:N books: 소설(1번) 분야의 책 ---'
SELECT category_id, book_id, title FROM books WHERE category_id = 1 ORDER BY book_id;

.print '--- members 1:N loans: 김하늘(1번) 회원의 대여 ---'
SELECT member_id, loan_id, loaned_on FROM loans WHERE member_id = 1 ORDER BY loan_id;

.print '--- books 1:N loans: 손으로 익히는 SQL(9번)의 대여 ---'
SELECT book_id, loan_id, loaned_on FROM loans WHERE book_id = 9 ORDER BY loan_id;

.print '--- 자식이 없는 부모의 수 ---'
SELECT
    (SELECT COUNT(*) FROM categories WHERE category_id NOT IN (SELECT category_id FROM books)) AS categories_no_book,
    (SELECT COUNT(*) FROM members    WHERE member_id   NOT IN (SELECT member_id   FROM loans)) AS members_no_loan,
    (SELECT COUNT(*) FROM books      WHERE book_id     NOT IN (SELECT book_id     FROM loans)) AS books_no_loan;
