-- ============================================================
-- 업무 질문 (아래는 AI가 낸 후보입니다. 고르거나 고쳐서 자기 말로 다시 쓰세요.)
--
-- 사용 대상 후보: 동네 작은 도서관에서 대여를 맡는 담당자
-- 업무 문제 후보: 누가 어떤 책을 빌려 갔고 무엇이 늦었는지,
--                 어떤 책과 분야가 많이 나가는지 바로 확인하기 어렵다.
--
-- 직접 채우기: 사용 대상 =
-- 직접 채우기: 업무 문제 =
-- 직접 채우기: 질문 1 =
-- 직접 채우기: 질문 2 =
-- 직접 채우기: 질문 3 =
-- 직접 채우기: 질문 4 =
-- 직접 채우기: 질문 5 =
-- 직접 채우기: 질문 6 =
-- 직접 채우기: 질문 7 =
-- 직접 채우기: 질문 8 =
-- ============================================================
-- 실행 전에 schema.sql, sample_data.sql 순서로 실행합니다.
-- 9번과 10번은 데이터를 바꿉니다. 처음부터 다시 하려면 두 파일을 다시 실행하세요.
-- 오늘 날짜는 결과가 달라지지 않도록 '2026-12-23'으로 고정했습니다.
-- 점(.)으로 시작하는 줄은 sqlite3 명령줄 전용입니다.

PRAGMA foreign_keys = ON;
.headers on
.mode box
.nullvalue NULL


.print '--- Q1 ---'
-- [Q1 일반 조회] 후보 질문: 반납일이 지난 대여 중 오래된 것 5건은?
-- 전용 문법: LIMIT (SQLite, MySQL, PostgreSQL에서 쓰며 표준 SQL은 FETCH FIRST)
-- 직접 채우기 (결과 요약):
SELECT loan_id, member_id, book_id, due_on
FROM loans
WHERE returned_on IS NULL
  AND due_on < '2026-12-23'
ORDER BY due_on, loan_id
LIMIT 5;


.print '--- Q2 ---'
-- [Q2 일반 조회] 후보 질문: 2020년 이후에 나온 책 중 최신 5종은?
-- 전용 문법: LIMIT
-- 직접 채우기 (결과 요약):
SELECT title, author, published_year
FROM books
WHERE published_year >= 2020
ORDER BY published_year DESC, title
LIMIT 5;


.print '--- Q3 ---'
-- [Q3 INNER JOIN] 후보 질문: 지금 대여 중인 책은 누가 언제까지 빌렸나?
-- 전용 문법: 없음
-- 직접 채우기 (결과 요약):
SELECT m.name, m.phone, b.title, l.due_on
FROM loans AS l
INNER JOIN members AS m ON m.member_id = l.member_id
INNER JOIN books   AS b ON b.book_id   = l.book_id
WHERE l.returned_on IS NULL
ORDER BY l.due_on, l.loan_id;


.print '--- Q4 ---'
-- [Q4 INNER JOIN] 후보 질문: 대여 기록이 있는 회원의 대여 내역은?
-- Q5와 같은 두 테이블을 씁니다. 결과 행 수를 비교합니다.
-- 전용 문법: 없음
-- 직접 채우기 (행 수와 결과 요약):
SELECT m.member_id, m.name, l.loan_id, l.loaned_on
FROM members AS m
INNER JOIN loans AS l ON l.member_id = m.member_id
ORDER BY m.member_id, l.loan_id;


.print '--- Q5 ---'
-- [Q5 LEFT JOIN] 후보 질문: 대여가 없는 회원까지 포함한 전체 회원의 대여 내역은?
-- 대여가 없는 회원은 loan_id와 loaned_on이 NULL로 나옵니다.
-- 전용 문법: 없음
-- 직접 채우기 (행 수와 결과 요약):
SELECT m.member_id, m.name, l.loan_id, l.loaned_on
FROM members AS m
LEFT JOIN loans AS l ON l.member_id = m.member_id
ORDER BY m.member_id, l.loan_id;


.print '--- Q6 ---'
-- [Q6 GROUP BY] 후보 질문: 어느 분야가 많이 대여되었나?
-- 세는 쪽: 대여(loans) 행을 분야별로 셉니다. 책 권수가 아닙니다.
-- INNER JOIN이므로 대여가 한 번도 없는 분야는 나오지 않습니다.
-- 전용 문법: 없음
-- 직접 채우기 (결과 요약):
SELECT c.name AS category, COUNT(l.loan_id) AS loan_count
FROM categories AS c
INNER JOIN books AS b ON b.category_id = c.category_id
INNER JOIN loans AS l ON l.book_id = b.book_id
GROUP BY c.category_id, c.name
ORDER BY loan_count DESC, c.name;


.print '--- Q7 ---'
-- [Q7 GROUP BY + HAVING] 후보 질문: 3번 이상 빌린 회원은?
-- 세는 쪽: 회원마다 연결된 대여(loans) 행을 셉니다.
-- WHERE는 묶기 전의 행을, HAVING은 묶은 뒤의 그룹을 거릅니다.
-- 전용 문법: 없음
-- 직접 채우기 (결과 요약):
SELECT m.name, COUNT(l.loan_id) AS loan_count, MAX(l.loaned_on) AS last_loaned_on
FROM members AS m
INNER JOIN loans AS l ON l.member_id = m.member_id
GROUP BY m.member_id, m.name
HAVING COUNT(l.loan_id) >= 3
ORDER BY loan_count DESC, m.name;


.print '--- Q8 ---'
-- [Q8 서브쿼리] 후보 질문: 한 번도 대여되지 않은 책은?
-- loans.book_id는 NOT NULL이라 NOT IN 목록에 NULL이 섞이지 않습니다.
-- 전용 문법: 없음
-- 직접 채우기 (결과 요약):
SELECT book_id, title
FROM books
WHERE book_id NOT IN (SELECT book_id FROM loans)
ORDER BY book_id;


.print '--- Q9 UPDATE ---'
-- [Q9 UPDATE] 15번 대여의 반납 처리. 이미 반납된 행은 바꾸지 않습니다.
-- 전용 문법: 없음
-- 직접 채우기 (실행 전후의 returned_on):
SELECT loan_id, returned_on FROM loans WHERE loan_id = 15;   -- 실행 전 확인

UPDATE loans
SET returned_on = '2026-12-23'
WHERE loan_id = 15
  AND returned_on IS NULL;

SELECT loan_id, returned_on FROM loans WHERE loan_id = 15;   -- 실행 후 확인


.print '--- Q10 DELETE ---'
-- [Q10 DELETE] 잘못 입력했다고 가정한 24번 대여를 지웁니다.
-- 전용 문법: 없음
-- 직접 채우기 (실행 전후의 행 수):
SELECT COUNT(*) AS loans_before FROM loans;

DELETE FROM loans
WHERE loan_id = 24;

SELECT COUNT(*) AS loans_after FROM loans;
