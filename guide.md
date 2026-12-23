# 따라 하기 안내 (윈도우 기준)

순서대로 실행하고, 화면에 나온 내용을 적힌 칸에 그대로 붙여 넣습니다. 맥과 리눅스는 1번만 다릅니다.

## 1. sqlite3 설치

PowerShell에서 먼저 확인합니다.

```powershell
sqlite3 --version
```

명령을 찾을 수 없으면 설치합니다.

```powershell
winget install SQLite.SQLite
```

설치한 뒤 PowerShell을 닫고 새로 열어 버전을 다시 확인합니다. `winget`을 쓸 수 없으면 <https://sqlite.org/download.html>의 "Precompiled Binaries for Windows"에서 `sqlite-tools` 압축 파일을 받아 풀고, `sqlite3.exe`가 있는 폴더를 PATH에 추가합니다.

맥에는 보통 이미 있습니다. 우분투는 `sudo apt install sqlite3`를 씁니다.

붙여 넣을 곳: `observations.md` 맨 위의 운영 체제와 버전

## 2. 폴더로 이동

```powershell
cd 저장소를_받은_경로\Mission6-1
chcp 65001
```

`chcp 65001`은 한글 표시를 위한 것이고 윈도우에서만 씁니다.

## 3. 질문과 설계 이유 먼저 쓰기

`schema.sql`, `erd.md`를 읽고 `queries.sql` 상단의 후보를 고르거나 고쳐 씁니다. 그다음 `erd.md`의 "설계 이유"와 `README.md`의 "업무 질문과 설계 이유"를 채웁니다. 질문을 바꾸면 아래 쿼리와 주석도 맞게 고칩니다.

## 4. DB 만들기

```powershell
sqlite3 library.db ".read schema.sql"
sqlite3 library.db ".read sample_data.sql"
```

`sample_data.sql`을 두 번 실행하면 키가 겹칩니다. 다시 하려면 `schema.sql`부터 실행합니다.

## 5. 관찰 1: 중복 저장

```powershell
sqlite3 practice.db ".read practice/01_duplicate.sql"
sqlite3 practice.db ".read practice/02_split.sql"
```

붙여 넣을 곳: `observations.md`의 1-1, 1-2 (표와 코드 칸)

## 6. 관찰 2: 제약 조건

```powershell
sqlite3 library.db ".read practice/03_foreign_keys.sql"
sqlite3 library.db ".read practice/04_duplicate_pk.sql"
sqlite3 library.db ".read practice/05_missing_fk.sql"
sqlite3 library.db ".read practice/06_not_null.sql"
sqlite3 library.db ".read practice/07_unique.sql"
```

04부터 07까지는 오류가 나야 정상입니다. 오류가 나지 않으면 4번부터 다시 확인합니다.

붙여 넣을 곳: 03의 값은 2-0 표, 04부터 07의 오류 메시지는 2-1부터 2-4의 "오류 메시지 원문"

## 7. 쿼리 실행

DB를 새로 만든 뒤 실행합니다.

```powershell
sqlite3 library.db ".read schema.sql"
sqlite3 library.db ".read sample_data.sql"
sqlite3 library.db ".read queries.sql"
```

붙여 넣을 곳:

- 전체 출력: `observations.md`의 "조회 결과"
- Q4, Q5의 행 수: 바로 아래 표
- 쿼리별 요약: `queries.sql`의 `직접 채우기` 줄 뒤. 줄이 늘어나면 줄마다 `--`를 붙입니다.

## 8. 보너스 (선택)

```powershell
sqlite3 library.db ".read bonus/index.sql"
sqlite3 library.db ".read bonus/join_vs_subquery.sql"
```

붙여 넣을 곳: `observations.md`의 "보너스", 각 SQL 파일 끝의 `직접 채우기`

## 9. 제출 전 확인

남은 빈칸을 찾습니다.

```powershell
Get-ChildItem -Recurse -Include *.md,*.sql | Select-String "직접 채우기"
```

맥과 리눅스는 `grep -rn "직접 채우기" --include="*.md" --include="*.sql" .`를 씁니다.

- `queries.sql`은 `직접 채우기:` 뒤에 내용을 적었는지 봅니다. 문구가 남아 있어도 뒤가 채워져 있으면 됩니다.
- `.md` 파일의 `<!-- ... -->`는 화면에 보이지 않습니다. 주석 자리를 지우고 그 위치에 내용을 씁니다.
- 코드 칸(```` ```text ````)이 비어 있지 않은지 확인합니다.
- `guide.md` 자체에 나오는 "직접 채우기"는 빈칸이 아닙니다.
- `library.db`, `practice.db`는 `.gitignore`에 있어 올라가지 않습니다.
