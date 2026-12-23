-- 관찰 2-3: 이름이 NULL인 회원. 오류가 나야 합니다.
PRAGMA foreign_keys = ON;
INSERT INTO members (member_id, name, phone, joined_on)
VALUES (902, NULL, '010-0000-8882', '2026-12-23');
