-- 관찰 2-4: 이미 쓰는 전화번호. 오류가 나야 합니다.
PRAGMA foreign_keys = ON;
INSERT INTO members (member_id, name, phone, joined_on)
VALUES (903, '시험용', '010-0000-0001', '2026-12-23');
