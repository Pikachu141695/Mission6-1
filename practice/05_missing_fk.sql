-- 관찰 2-2: 없는 회원(999번)의 대여. 오류가 나야 합니다.
PRAGMA foreign_keys = ON;
INSERT INTO loans (loan_id, member_id, book_id, loaned_on, due_on)
VALUES (901, 999, 1, '2026-12-23', '2027-01-06');
