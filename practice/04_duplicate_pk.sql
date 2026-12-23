-- 관찰 2-1: 기본 키 중복 (member_id 1은 이미 있습니다). 오류가 나야 합니다.
PRAGMA foreign_keys = ON;
INSERT INTO members (member_id, name, phone, joined_on)
VALUES (1, '시험용', '010-0000-8881', '2026-12-23');
