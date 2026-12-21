#!/usr/bin/env bash
# M팀 사이트 및 이슈 관리 - GitHub 초기 설정
# 사용법: ./scripts/setup.sh <owner> <repo>
#   예)   ./scripts/setup.sh my-org m-team-tracker
# 필요: gh CLI 로그인 (gh auth login), project 권한 (gh auth refresh -s project)
set -euo pipefail

OWNER="${1:?owner를 입력하세요}"
REPO="${2:?repo를 입력하세요}"
R="$OWNER/$REPO"

label() { # name color description
  gh label create "$1" --repo "$R" --color "$2" --description "${3:-}" --force >/dev/null
  echo "  label: $1"
}

echo "== 라벨 생성 =="
# 유형
label "type:일감"   "0e8a16" "일감 내역"
label "type:고객사" "1d76db" "고객사"
label "type:금액"   "fbca04" "금액 관리"

# 일감 상태
label "상태:시작되지 않음" "ededed"
label "상태:진행 중"       "0052cc"
label "상태:일감 승인 대기" "d93f0b"
label "상태:완료"          "0e8a16"
label "상태:아카이브"      "fef2c0"

# 금액 상태
label "금액:Pending"   "fbca04"
label "금액:Completed" "0e8a16"
label "금액:Cancelled" "b60205"

# 구분 / 카테고리
label "구분:프로젝트(납품)" "b60205"
label "구분:MA"            "d93f0b"
label "구분:Presales"      "0e8a16"
label "구분:WA"            "5319e7"

# 제품
for p in EDR WK MI WSG WSGDLP PF "P8(Discover)" "P7(Discover)" "P6(Discover)" P6DLP P8DLP P7DLP S4; do
  label "제품:$p" "c5def5"
done

echo "== GitHub Project 생성 =="
NUM=$(gh project create --owner "$OWNER" --title "M팀 사이트 및 이슈 관리" --format json --jq '.number')
echo "  project #$NUM"

field() { gh project field-create "$NUM" --owner "$OWNER" "$@" >/dev/null; echo "  field: $2"; }

field --name "일감 상태"      --data-type SINGLE_SELECT --single-select-options "시작되지 않음,진행 중,일감 승인 대기,완료,아카이브"
field --name "일감번호"       --data-type TEXT
field --name "고객사"         --data-type TEXT
field --name "요청일자"       --data-type DATE
field --name "완료 목표 일자" --data-type DATE
field --name "요구사항 정의서" --data-type TEXT
field --name "구분"           --data-type SINGLE_SELECT --single-select-options "프로젝트(납품),MA,Presales,WA"
field --name "매출 (백만원)"   --data-type NUMBER
field --name "매출(이익)"      --data-type NUMBER
field --name "금액 상태"      --data-type SINGLE_SELECT --single-select-options "Pending,Completed,Cancelled"

gh project link "$NUM" --owner "$OWNER" --repo "$R" >/dev/null
echo "== 완료: https://github.com/orgs/$OWNER/projects/$NUM (개인 계정이면 /users/$OWNER/projects/$NUM) =="
