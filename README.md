# M팀 사이트 및 이슈 관리

Notion "M팀 사이트 및 이슈 관리" 페이지(고객사 / 일감 내역 / 금액 관리)를 GitHub Issues + Projects로 옮긴 구성입니다.

## Notion → GitHub 대응

| Notion | GitHub |
|---|---|
| 고객사 DB | `고객사` 이슈 (제목 = 고객사 이름) + `고객사:<이름>` 라벨 |
| 고객사.구분 / 제품 | `구분:*`, `제품:*` 라벨 |
| 고객사.연락처 / 주소 / 날짜 | 고객사 이슈 본문 항목 |
| 일감 내역 DB | `일감` 이슈 |
| 일감.고객사 (relation) | `고객사:<이름>` 라벨 (자동) |
| 일감.상태 | `상태:*` 라벨 + Project의 `일감 상태` 필드 |
| 일감.일감번호 / 요청일자 / 완료 목표 일자 / 요구사항 정의서 | 이슈 본문 항목 + Project 필드 |
| 금액 관리 DB | `금액` 이슈 + Project의 `매출 (백만원)`, `매출(이익)`, `금액 상태` 필드 |

고객사별 일감 보기: Issues에서 `label:"고객사:A은행"` 로 필터합니다.

## 설치

1. 이 폴더 내용을 저장소 루트에 올립니다.
2. 라벨과 Project를 만듭니다.
   ```bash
   gh auth login
   gh auth refresh -s project
   chmod +x scripts/setup.sh
   ./scripts/setup.sh <owner> <repo>
   ```
3. Project 화면 → `⋯` → Workflows → **Auto-add to project** 를 켜고 이 저장소를 지정합니다. 새 이슈가 Project에 자동으로 들어갑니다.
4. 저장소 Settings → Actions → General → Workflow permissions 가 "Read and write" 인지 확인합니다.

## 사용

- **New issue** → `고객사` / `일감` / `금액` 중 선택해 작성합니다.
- 이슈를 등록하거나 수정하면 `.github/workflows/issue-labeler.yml` 이 고객사·구분·제품 라벨을 자동으로 붙입니다.
- 일감 상태 변경: 라벨(`상태:진행 중` 등)을 바꾸거나 Project 보드에서 `일감 상태`를 옮깁니다. 완료 시 이슈를 Close 합니다.

## 참고

- GitHub 이슈 폼의 드롭다운은 고정 목록이라, 고객사는 텍스트로 입력하고 라벨로 연결합니다. 고객사 이슈 제목과 같은 이름을 쓰세요.
- 매출 합계 같은 계산은 Project의 Table 보기에서 필드별 합계(Field sum)로 봅니다.
