# 다시 실행하는 방법

저장소 폴더에서 위부터 차례로 실행하면 [observations.md](observations.md)와 같은 결과가 나옵니다. SQLite 3.55.0으로 확인했고, 버전이 다르면 표의 모양이 조금 다를 수 있습니다. `sqlite3` 명령은 윈도우, 맥, 리눅스에서 같습니다.

## 1. 준비

```powershell
sqlite3 --version
```

버전이 나오지 않으면 설치합니다. 윈도우는 `winget install SQLite.SQLite`, 우분투는 `sudo apt install sqlite3`를 씁니다. 맥에는 보통 이미 있습니다. 설치한 뒤에는 창을 새로 엽니다.

윈도우에서 한글이 깨지면 `chcp 65001`을 먼저 실행합니다.

## 2. 관찰 1: 중복과 수정 불일치

```powershell
sqlite3 practice.db ".read practice/01_duplicate.sql"
sqlite3 practice.db ".read practice/02_split.sql"
```

첫 번째는 전화번호 세 개 중 하나만 바뀌고, 두 번째는 세 개가 모두 바뀌어 보입니다.

## 3. 관찰 2: 제약 위반 거부

```powershell
sqlite3 library.db ".read schema.sql"
sqlite3 library.db ".read sample_data.sql"
sqlite3 library.db ".read practice/03_foreign_keys.sql"
sqlite3 library.db ".read practice/04_duplicate_pk.sql"
sqlite3 library.db ".read practice/05_missing_fk.sql"
sqlite3 library.db ".read practice/06_not_null.sql"
sqlite3 library.db ".read practice/07_unique.sql"
sqlite3 practice.db ".read practice/08_split_constraints.sql"
```

04번부터 07번까지는 오류가 나야 정상입니다. 08번에서도 오류가 네 번 나옵니다.

## 4. 쿼리 10개

Q9와 Q10이 데이터를 바꾸므로 DB를 새로 만든 뒤 실행합니다.

```powershell
sqlite3 library.db ".read schema.sql"
sqlite3 library.db ".read sample_data.sql"
sqlite3 library.db ".read practice/09_check_data.sql"
sqlite3 library.db ".read queries.sql"
```

`sample_data.sql`만 두 번 실행하면 기본 키가 겹쳐 오류가 납니다. 항상 `schema.sql`부터 다시 실행합니다.

## 5. 보너스

```powershell
sqlite3 library.db ".read schema.sql"
sqlite3 library.db ".read sample_data.sql"
sqlite3 library.db ".read bonus/index.sql"
sqlite3 library.db ".read bonus/join_vs_subquery.sql"
```

대여 30만 건으로 시간을 재는 실험은 따로 만든 `big.db`에서 합니다. 걸린 시간은 컴퓨터마다 다릅니다.

```powershell
sqlite3 big.db ".read schema.sql"
sqlite3 big.db ".read sample_data.sql"
sqlite3 big.db ".read bonus/index_many_rows.sql"
```

`.db` 파일은 `.gitignore`에 있어 저장소에 올라가지 않습니다.
