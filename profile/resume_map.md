# Resume Map: Overleaf / `resume/base/` 소스 구조와 수정 포인트

Overleaf 프로젝트와 `resume/base/`는 구조가 같습니다.
수정 가이드를 줄 때는 **"파일 경로 + 항목 ID + 현재 문장(검색어) → 바꿀 문장"** 형식으로 씁니다.
줄 번호는 편집하다 보면 밀리므로 항상 **현재 문장 앞부분(검색어)**으로 위치를 가리킵니다.

## 파일 구조
| 파일 | 내용 | 비고 |
|---|---|---|
| `resume.tex` | 헤더(이름, 연락처), 섹션 순서 `\input{...}`, `\newpage` | 섹션 순서 변경 또는 summary 활성화 시 수정 |
| `resume/experience.tex` | Work Experience (`\cventry`) | 가장 자주 수정 |
| `resume/education.tex` | 학력 (`\cventry`) | 거의 고정 |
| `resume/skills.tex` | 기술 스택 (`\cvskill`) | JD 키워드에 맞춰 재배열 |
| `resume/projects.tex` | 주요 프로젝트 (`\cvproject`) | 직무에 따라 강조/축소 |
| `resume/awards.tex` | Awards, Scholarships, Certifications (`\cvhonor`) | 선택 섹션 |
| `resume/summary.tex` | Summary (`\cvparagraph`) — **기본 비활성** | `resume.tex`의 `% \input{resume/summary.tex}` 주석 해제 시 활성화 |

## 항목별 현재 내용 (`resume/base/` 기준 — `/onboard`에서 자동 갱신)

### `resume/experience.tex`
| ID | 항목 | 현재 bullet (검색어) |
|---|---|---|
| E1 | Company A / Role Title / YYYY – Present | ① "Designed and deployed..." ② "Collaborated with..." |
| E2 | Company B / Intern Role / YYYY – YYYY | ① "Built an automated..." ② "Reduced..." |

### `resume/projects.tex`
| ID | 항목 | 현재 bullet (검색어) |
|---|---|---|
| P1 | Project One Title (YYYY) | ① "Implemented..." ② "Evaluated..." |
| P2 | Project Two Title (YYYY) | ① "Created..." ② "Presented..." |

### `resume/skills.tex`
- Languages: `Python, TypeScript, C++`
- Frameworks & Libraries: `PyTorch, FastAPI, React`
- Infrastructure & Tools: `Linux, Docker, Kubernetes, Git`

### `resume/awards.tex`
- First Place, Example Hackathon, 2025
- Academic Excellence Scholarship, Example University, 2024

---

## 페이지 예산 원칙
- **기본 목표**: 신입·주니어는 **1페이지**, 경력/풍부한 이력은 **1~2페이지** (지원처가 1페이지를 명시하면 반드시 1페이지로 맞춤).
- **줄 수 맞바꾸기**: bullet을 추가할 때는 1페이지(또는 전체 페이지)가 넘치지 않도록 덜 관련된 bullet이나 스킬 행에서 같은 줄 수만큼 덜어냅니다.
- `resume.tex`에 `\newpage`가 있으면 1페이지가 1줄만 넘쳐도 빈 공간이 생기거나 3페이지로 밀릴 수 있으니 빌드 후 반드시 페이지 수를 확인합니다.

## LaTeX 주의사항
- 특수문자 이스케이프: `%`, `&`, `#`, `_` → `\%`, `\&`, `\#`, `\_`
- 굵게: `\textbf{...}`, 링크: `\href{url}{text}`
- bullet 형식: `\item {...}` (중괄호 닫기 필수)
- 한 bullet은 **1~2줄 이하**로 유지합니다 (3줄이 되면 가독성이 떨어지고 레이아웃이 밀림; 12pt A4 기준 한 줄 약 115~125자).
