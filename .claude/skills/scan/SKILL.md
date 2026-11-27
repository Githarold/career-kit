---
name: scan
description: 관심 회사들의 채용 페이지를 스캔해 신규 공고를 찾고 opportunities/YYYY-MM-DD_scan.md로 정리하거나, scan/portals.yml에 타겟 회사와 직무 키워드를 설정한다. 사용자가 "/scan", "공고 스캔해줘", "새로 올라온 공고 찾아줘", "관심 회사 추가해줘" 등을 요청할 때 사용한다.
---

# /scan: 타겟 회사 채용 공고 스캔

## 0. 사전 확인
- `tools/career-ops/node_modules`가 없으면 사용자에게 `bash scripts/setup.sh` (또는 `cd tools/career-ops && npm install`)를 먼저 실행하도록 안내한다.
- `scan/portals.yml`을 읽어 현재 설정된 `title_filter`, `location_filter`, `tracked_companies`를 확인한다.

## 1. 설정 변경 요청이 있는 경우
- 사용자가 회사 추가/제거나 직무·지역 필터 수정을 요청하면 `scan/portals.yml`만 편집한다 (`tools/career-ops/`는 수정하지 않는다).
- 지원되는 ATS(Ashby, Greenhouse, Lever 등)의 공개 채용 보드 URL을 확인해 `tracked_companies`에 추가한다.

## 2. 스캔 실행
1. 먼저 미리보기:
   ```bash
   scripts/scan.sh --dry-run
   ```
   으로 신규 공고 목록을 확인한다.
2. 사용자가 저장을 원하거나 정기 스캔이면:
   ```bash
   scripts/scan.sh
   ```
   을 실행해 `scan/data/pipeline.md`와 `scan/data/scan-history.tsv`에 기록한다.
3. `profile/master_profile.md`와 `profile/fit_rubric.md`를 참고해 신규 공고 중 지원 가치가 높은 항목을 우선순위로 정리해 `opportunities/YYYY-MM-DD_scan.md`에 저장한다.
4. 마음에 드는 공고가 있으면 바로 `/apply <공고 URL>`로 이어갈 수 있음을 안내한다.
