-- 관찰 2-0: 외래 키 검사 설정을 확인하고 켭니다. (0이면 꺼짐, 1이면 켜짐)
.headers on
.mode box

.print '--- 켜기 전 ---'
PRAGMA foreign_keys;

PRAGMA foreign_keys = ON;

.print '--- 켠 뒤 ---'
PRAGMA foreign_keys;
