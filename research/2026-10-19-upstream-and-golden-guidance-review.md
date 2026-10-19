# 업스트림·골든 문서 재검토: 2026-10 공식 지침과 하네스 변화

조사일: 2026-10-19. 기준: git `11c2377`, 프로토콜 P-0033. 사용자 요청으로 정기 탐지 문턱 없이 추적 소스 전체, Anthropic·OpenAI 공식 prompting guidance, Claude Code·Codex CLI의 최근 기능 변화를 함께 검토했다.

## 질문과 영향을 받는 결정

1. 저장 지점(2026-10-11) 이후 업스트림과 공식 지침에서 프로토콜·스킬이 놓치고 있는 사상이 있는가?
2. Claude Code·Codex CLI의 하네스 변화 중 프로토콜 전제(수기 상태 없음, live source, 조건부 작업 계약, 승인 경계)를 바꾸는 것이 있는가?
3. Anthropic·OpenAI 공식 prompting guidance를 최우선 골든 문서로 두면 어떤 문서가 그 범위에 들고, 다른 소스와 충돌할 때 어떻게 처리하는가?

방향을 바꿀 발견: 공식 지침이 프로토콜의 자율 실행·검증·설명 원칙과 반대 방향을 권하면 그 원칙을 재검토한다. 커뮤니티 소스가 공식 지침과 다른 방향으로 갔다면 골든 문서를 따르되 그 차이를 기록한다. 둘 다 발견되지 않았고, 세 계열이 같은 방향으로 수렴했다.

이 조사는 P-0034(골든 문서 선언)에 쓰였고, 아래 미확정 후보는 후속 리뷰 결정에 쓴다.

## 관찰한 사실

### 골든 문서 — Anthropic

- Prompt engineering overview는 모델 공통 living reference인 **Claude prompting best practices**로 안내하는 라우터가 됐다. 모델별 페이지는 Fable 5.1·Opus 5.5·Sonnet 5.5·Haiku 5.5 네 개가 있다. 어느 페이지에도 갱신일 표기가 없고, 본문 안의 beta 식별자는 2026-08 이후를 가리킨다. 2026-10-11에 인용한 결과 우선·조기 종료·추론 재현 거부 세 주장은 그대로 남아 있다.
- 자율성: 요청에서 따라 나오는 가역 행동은 진행하고 파괴적 행동이나 실제 범위 변경에서만 멈춘다. 예외는 사용자가 문제를 설명하거나 생각을 정리하거나 아이디어·계획을 요청하는 경우로, 이때 산출물은 평가나 계획이며 수정은 요청 뒤에 한다(Fable 5.1 "Finish the whole task", Sonnet 5.5 "Steer initiative and scope").
- 멈춤의 형태: Opus 5.5 "Unattended agentic runs"는 원치 않는 멈춤 네 가지(요약 뒤 다음 단계 예고, 계속할지 묻기, 아무것도 막지 않는 결정 목록, 중간 보고)와 정당한 멈춤 두 가지(그것 없이 진행 불가, 사용자가 의도적으로 보호한 행동)를 구분한다. Fable 5.1 "Delivering work"는 불가피한 질문을 진행 결과를 함께 전달하는 턴 끝에 두라고 한다.
- 검증: 변경을 실제로 실행하는 검사만 인정하고, 문법 검사나 시작에 실패한 검사는 검증이 아니며, 실행할 수 없었던 검사는 완료 보고 대신 이름과 이유를 밝힌다(Sonnet 5.5·Haiku 5.5 "Verification"). Claude Code best practices는 주장 대신 증거를 보이게 하고 검증 게이트를 프롬프트 → `/goal` → Stop hook → fresh-context 검증 subagent 순으로 높인다.
- 범위: 요청한 범위가 산출물이며 조용히 좁히거나 넓히거나 바꾸지 않는다. 축소는 사용자의 결정이다(Fable 5.1).
- 마지막 메시지: 무엇을 찾았고 무엇을 했고 다음에 무엇이 필요한지 단독으로 읽히게 쓴다. 가정한 것과 빠뜨린 것을 명시한다.
- 스캐폴딩 제거: 수기 CoT, "think carefully", 도구 호출 최소화 지시, prefill, budget_tokens, 진행 보고 억제는 제거 대상이다. 내부 추론을 써 달라는 지시는 프롬프트·스킬·도구 설명 어디에 있든 `reasoning_extraction` 거부를 유발할 수 있다. 짧은 설명이나 행동 요약은 허용된다.
- effort: 추론 깊이의 1차 조절 수단이며, 프롬프트로 덜 생각하게 하는 지시는 신뢰할 수 없다. 메시지 단위 effort 변경이 상위 값 변경보다 권장된다. 기본값은 Opus 5.5·Haiku 5.5가 `medium`, 나머지가 `high`다.
- 스킬: 자유도를 작업의 취약성에 맞춘다. 깨지기 쉽거나 순서가 중요한 작업만 저자유도(정확한 스크립트·체크리스트)로 쓴다. SKILL.md는 500줄 이하, 참조는 한 단계, 선택지 나열보다 기본값 제시를 권한다.
- subagent: 단순 작업은 직접 하고, 조사와 fresh-context 적대적 리뷰에 쓴다. Sonnet 5.5는 요청 없이 reviewer subagent를 띄우지 말라고 한다. 리뷰어는 과잉 보고 경향이 있어 "결함과 요구 공백만 보고"를 지시한다.
- Anthropic Engineering 블로그: 2026-09-06 이후 글은 2026-10-13 "Redesigning source control at Anthropic" 하나다. 하네스·프롬프팅과 무관하다. 2026-10-11 기록의 "2026-04-23 이후 글 없음"은 부정확했다(2026-05-25 "How we contain Claude across products"가 있다).

### 골든 문서 — OpenAI·Codex

- "Using GPT-6"(latest-model과 동일 본문)는 GPT-6 Astra·GPT-6.1 Sol·GPT-6 Luna를 다룬다. Astra의 알려진 실패 모드로 **과잉 질문**을 들고, 승인은 이미 허락된 일을 끝내고 구체적이고 검토 가능한 결과를 만든 뒤 마지막 단계로 두라고 한다. 가역 작업·읽기 전용·리뷰와 수정·세션에서 이미 승인된 일은 허락이 필요 없다. 가상의 위험을 이유로 경고·승인 흐름·체크리스트를 추가하지 말라고 한다.
- Astra는 스킬·AGENTS.md 지시에 더 민감하다. 상충하는 지침은 조기 중단을 일으키므로 **사용자 지시가 스킬 지침보다 우선**함을 명시하고, 스킬 때문에 멈출 때는 해당 SKILL.md와 문구를 인용하며 명시적 요구와 자신의 해석을 구분하라고 한다. 후자는 P-0029의 규칙과 같다.
- 위임: Codex는 사용자가 직접 요청하거나 AGENTS.md·스킬이 요청할 때 subagent에 위임한다. 읽기 위주 병렬 작업을 권하고 쓰기 위주 병렬은 신중하라고 한다.
- 검증: "변경에 맞는 테스트와 필수 검사를 끝내고, 통과하면 새 변경·실패·미해결 우려가 있을 때만 확대·반복한다." P-0029가 이미 같은 문장을 반영했다.
- reasoning 가이드: 목표·제약·출력 계약을 주고 중간 단계를 지정하지 말며, effort는 품질 복구 수단이 아니라 튜닝 노브다. agentic 작업에는 완료 기준과 검증 방식을 정의한다. `configuration_update`로 대화 중 effort를 바꿀 수 있다.
- Codex 프롬프팅: Goal/Context/Output/Boundaries. 결과로 시작하고 절차는 절차 자체가 중요할 때만 쓴다. 중요한 경계 한두 개에 집중한다. Goal mode의 완료는 Outcome·Constraints·Verification 세 요소다.
- AGENTS.md: 전역 → 레포 루트 → CWD 순으로 연결하고 가까운 파일이 우선한다. 32 KiB 상한. 매 실행 재구성. `## Code Review Rules` 절은 간결하게, 서식·lint는 CI에 맡긴다.
- 스킬: 초기 목록은 컨텍스트의 2% 또는 8,000자 예산 안에서 **설명이 먼저 잘리고** 일부 스킬이 생략될 수 있다. 핵심 용도와 트리거 단어를 앞에 둔다. 로드 경로는 CWD에서 레포 루트까지의 `.agents/skills` 체인, `~/.agents/skills`, `/etc/codex/skills`, 번들. "Write imperative steps with explicit inputs and outputs"는 결정론이 필요한 스킬에 맞춘 조언으로 읽히며, 같은 문서군의 "절차 자체가 중요할 때만 절차를 쓴다"와 함께 봐야 한다.
- memories: 필수 규칙은 AGENTS.md나 체크인 문서에 두고 memories는 회상 계층으로만 쓴다.
- Codex docs는 learn.chatgpt.com으로 이동·통합됐다. 블로그 2026-10-14 "Maintaining software with the GPT-6 family"는 짧은 outcome형 `/goal` 프롬프트, 모델이 "Permanent" 표시 때문에 삭제를 사람 검토로 올린 사례, 세션 재생으로 오지시한 AGENTS.md 문구를 찾는 프롬프트, 모델이 바뀌면 프롬프트를 다시 보는 권고를 담는다.

### 하네스 변화 — Claude Code 2.1.257(2026-09-01) ~ 2.1.302(2026-10-16)

- 2.1.277부터 CLAUDE.md가 없으면 AGENTS.md를 직접 읽는다(설정 `claude-md-or-agents-md` 기본). 2.1.281부터 모든 호스트에서 동작한다. CLAUDE.md의 `@AGENTS.md` 포인터(P-0010)는 여전히 이식성 있는 경로지만 더 이상 필수는 아니다.
- 2.1.268부터 현행 모델에서는 TodoWrite류 작업 추적 도구가 제공되지 않는다. 2.1.299부터 터미널 idle compaction이 자동 실행된다. 세션에만 둔 열린 가지는 사람이 자리를 비운 사이 사라질 수 있다.
- 2.1.283·2.1.284부터 대화형 세션의 기본 권한 모드가 auto mode다(분류기가 행동을 검토). 거부 시 더 안전한 방법을 시도하고 무관한 작업을 먼저 끝내도록 안내한다.
- 2.1.277부터 subagent 결과는 "subagent 출력" 헤더 아래 들여쓰기로 전달되어 세션의 지시로 오인되지 않는다. 2.1.302부터 fork subagent가 모든 호스트에서 기본이고 subagent는 백그라운드 실행이 기본이다.
- 2.1.283 `/doctor prompt-audit`가 CLAUDE.md·스킬·에이전트 파일의 낡은 경로·상충 지시·구모델 패턴을 점검한다. 2.1.286부터 `verify`라는 스킬이 있으면 커밋 직전에 실행하도록 안내한다.
- 2.1.300: 백그라운드 세션이 이어받은 workflow를 handoff 파일에서 바로 실행하지 않고 Workflow 도구의 승인 절차를 거친다. 로컬 transcript가 각 요청의 system prompt·도구·파라미터를 기록한다.
- memory 문서: CLAUDE.md는 200줄 이하, 절차는 스킬로, 코드 일부 규칙은 `.claude/rules/`의 `paths`로. 스킬 frontmatter에 `effort`·`context: fork`·`paths`·`disable-model-invocation` 등이 있다. 스킬 본문은 compaction 뒤 최근 호출분(스킬당 5,000 토큰, 합계 25,000)만 재부착된다.

### 하네스 변화 — Codex CLI 0.152(2026-09-01) ~ 0.163(2026-10-15)

- 승인 리뷰가 compaction·fork를 넘어 사용자 지시와 승인 근거를 보존하고(0.152·0.155), 새 사용자 지시로 무효화된 승인을 거부하며(0.154), 상태 질문이 대기 중 승인을 취소하지 않는다(0.158). Guardian이 agent handoff 맥락을 참조한다(0.160).
- 세션 재개 시 Plan mode 복원(0.156), 백그라운드 작업이 원래 턴의 권한 유지(0.161), 재개 시 권한·네트워크 승인 복원(0.163).
- 플러그인 업그레이드 뒤 스킬·hooks 자동 갱신(0.154), 번들 plugin-creator 스킬 제거(0.159), 즉시 steer 기본 활성화와 스킬·메모리·대화 이력 조회 병렬화(0.163).

### 추적 업스트림

변경 없음 5곳: mattpocock/skills(main `49dd158`, 1.3.2는 릴리스 패키징만 대기), obra/superpowers(v7.0.0), buildermethods/agent-os(`e892e61`), aihero.dev(2026-10-05 이후 글 없음), Geoffrey Litt(2026-07-02 이후 글 없음).

- **garrytan/gstack** 1.91.68.0 → 1.91.135.0(`25dbe34`, 2026-10-18). ETHOS.md에 "Honest Work" 절: 작업에 대한 보고서·대시보드는 누가 읽고 어떤 결정이 바뀌고 언제 폐기되는지 말할 수 없으면 ceremony다. 게이트 완화(테스트 skip, timeout 확대, `--no-verify`, golden 재생성)는 PR에 이유를 남기는 사람의 결정이다. 보고는 재실행 전까지 주장이며 자식 agent의 "tests pass"는 부모가 재확인한다. "done"과 "done, unverified"는 다른 보고다. `review/gate-integrity.md` 카탈로그와 탐지기는 목록화만 하고 판단하지 않는다. 무인 모드는 prose가 아니라 검증된 artifact로 끝난다.
- **github/spec-kit** v1.1.3 → v1.2.1(`9dca9bf`, 2026-10-16). 전달(delivery)과 전달 뒤 보존(persistence)을 분리했다. converge는 append-only로 남은 작업만 더하고 의도를 코드에 맞춰 고쳐 쓰지 않는다. "코드 승인은 문서화된 의도에 대한 동의가 아니다."
- **open-gsd/gsd-core** v1.16.0 → v1.17.0, `next` `4d8c0ae`(2026-10-18). STATE.md 쓰기가 단언과 범위를 선언하고 결과를 재읽어 검증한다. 검증 모듈은 `passed`만 완료로 인정하고 stale·missing·unparseable은 모두 완료에서 제외한다. 방향 변화 없음.
- **BMAD-METHOD** v6.12.1 → 안정판 v6.12.4(설치기 수정만), main `85186ed`는 v7 프리뷰. Product Owner 에이전트가 spec·ticket·correct-course를 대체한다. deep-recon의 Codebase 모드는 질문을 사실 하위 질문으로 나눠 사람이 승인하고, 코드와 git 이력에서만 답하며, 주장마다 라인·커밋을 인용하고, 추천은 하지 않는다. 리뷰 렌즈는 세션 로그에서 절반이 테스트·포매터를 돌리는 것이 확인된 뒤 inspect-only로 바뀌었다. 모델 행동을 바꾸지 않는 문구를 잘라내는 "cut mode"가 생겼다.

## 해석

- 세 계열(공식 지침, 하네스, 커뮤니티 소스)이 같은 방향이다. agent의 완료·리뷰 보고는 재확인 전까지 주장이고, 게이트 완화와 의도 변경은 사람의 결정이며, 승인은 검토 가능한 결과 뒤 마지막 단계다. 프로토콜의 P-0028·P-0029·P-0033은 이미 이 방향이고, 남은 것은 몇 문장의 선명화다.
- 골든 문서는 프로토콜과 충돌하지 않는다. 선명해지는 지점은 넷이다. 요청 유형에 따른 산출물 전환(질문·문제 설명·아이디어 요청은 평가로 끝냄), 검증으로 인정되는 검사의 기준과 수행하지 않은 검사의 명시, 멈춤의 형태(질문은 진행 결과와 함께, 아무것도 막지 않는 결정 목록은 멈춤 사유가 아님), 지시 우선순위 명시.
- 하네스 변화는 프로토콜 전제를 강화한다. 작업 추적 도구 부재와 idle compaction은 열린 가지를 레포에 착지시키는 park·mark 규칙을, subagent 출력의 데이터 취급은 "주장은 재확인"을, auto mode 기본값은 승인 범위 확인을 Act의 상시 조건으로 두는 설계를 뒷받침한다. AGENTS.md 직접 읽기는 CLAUDE.md 포인터를 조건부로 만든다.
- 양사 모두 지시 파일 감사 도구를 내놓았다(`/doctor prompt-audit`, 세션 재생으로 오지시 문구 찾기). friction log 리뷰 세션에서 쓸 보조 도구이며 프로토콜 절차로 만들 필요는 없다.
- Codex의 스킬 설명 예산은 배포 스킬의 description에 실질 제약이다. 현재 다섯 스킬의 설명은 한 문장이라 당장 문제는 없지만, 저작 규율에 예산과 "트리거 먼저"를 명시할 가치가 있다.

## 채택 후보 — 미확정

현재 프로토콜이 기본값이다. 각 후보는 놓친 맥락과 그대로 둘 비용을 함께 적었다. 채택·기각은 사용자 리뷰에서 정한다.

| # | 후보 | 근거 | 닿는 곳 | 권고 |
| --- | --- | --- | --- | --- |
| 1 | 검증 기준 선명화: 변경을 실제로 실행하는 검사만 검증으로 인정, 시작 실패·문법 검사는 불인정, 수행하지 못한 검사는 완료 대신 이름과 이유를 보고. 하위 agent·외부 보고의 완료 주장은 재확인 전까지 주장으로 취급 | Sonnet 5.5·Haiku 5.5 Verification; Claude Code best practices; gstack Honest Work; Claude Code 2.1.277 subagent 출력 프레이밍 | Act 완료 조건, Reorient 증거 문단 | 채택. 현재 "테스트 가능성을 주장으로 대신하지 않는다"가 어떤 검사가 검증인지 말하지 않는다 |
| 2 | 게이트 완화와 의도 수정은 Align 결정: 테스트 skip·threshold 확대·golden 재생성·hook 우회는 이유를 남기는 사람의 결정이고, 완료 검사는 남은 작업을 더할 뿐 합의된 결과를 고쳐 쓰지 않는다 | gstack ETHOS §4, gate-integrity; spec-kit converge append-only; Claude Code best practices의 `--no-verify` 금지 | Act의 "Align으로 돌아가는 발견", 승인 경계 | 채택. 범위 축소는 사용자 결정이라는 Fable 5.1 문구와 같은 방향이며 현재 문서에 게이트 완화 사례가 없다 |
| 3 | 승인은 마지막 단계: 허락된 일을 끝내고 검토 가능한 결과를 만든 뒤 묻는다. 가역 작업·읽기 전용·리뷰와 수정·이미 승인된 범위는 다시 묻지 않는다. 질문은 진행 결과와 함께 전달하고, 아무것도 막지 않는 결정 목록·계속할지 묻기·중간 보고는 멈춤 사유가 아니다 | Using GPT-6 Initiative; Fable 5.1 Delivering work; Opus 5.5 Unattended runs | Act 완료 전 요청 문단, Reorient | 채택. P-0033이 "검토 가능한 결과와 함께 묻는다"까지 반영했고 허락 불필요 범주와 멈춤 형태가 비어 있다 |
| 4 | 요청 유형별 산출물: 문제 설명·생각 정리·아이디어나 계획 요청은 평가·계획으로 끝내고 수정은 요청 뒤에 한다 | Fable 5.1 Finish the whole task 예외; Sonnet 5.5 Open-ended requests | Workflow 서문의 "상담·리뷰 요청" 문장 | 채택(문구 보강). 현재 "상담·리뷰"가 문제 설명과 아이디어 요청을 포함하는지 불분명하다 |
| 5 | 지시 우선순위 명시: 사용자의 현재 지시 > 스킬 지침 > AGENTS.md 기본 규칙, 단 상위 정책·권한 한계는 넘지 않는다. 멈출 때 인용 규칙과 함께 둔다 | Using GPT-6 Instruction following; skills/README의 기존 문장 | Act "지침 때문에 멈출 때" 문단, agents-block 템플릿 한 줄 | 채택 권고. 스킬 README에만 있던 규칙을 프로토콜로 올린다. AGENTS 블록이 한 줄 늘어나는 비용은 P-0033 보류 조건과 충돌하지 않는다 |
| 6 | 위임 조건: 읽기 위주 탐색·독립 조사·fresh-context 리뷰는 subagent에 위임할 수 있고, 쓰기 작업 병렬과 요청 없는 reviewer 띄우기는 피한다 | Codex subagents(AGENTS·스킬이 요청할 때 위임); Sonnet 5.5; Claude Code best practices | Parallel Work | 채택(한 문장). Codex는 지시 없이는 위임하지 않으므로 프로토콜이 말해 줘야 한다 |
| 7 | 스킬 저작 규율 보강: 설명은 Codex의 2%·8,000자 예산에서 먼저 잘리므로 트리거를 앞에 둔 한두 문장, 저자유도(정확한 절차)는 깨지기 쉽거나 순서가 중요한 작업에만, SKILL.md 500줄 이하·참조 한 단계 | Codex build skills; Agent Skills best practices | skills/README.md | 채택. 프로토콜 본문이 아닌 저작 규율 문서 |
| 8 | Align 2항 문구를 "성공을 보일 사례·증거와 검증 방식"으로 | Codex goal mode Outcome·Constraints·Verification | Align 다섯 항목 | 기각 권고. 2항 "성공을 판단할 사례나 증거"가 이미 포함한다 |
| 9 | cold-read·리뷰형 작업 inspect-only 명시 | BMAD `cc237d6`(리뷰 subagent 절반이 테스트·포매터 실행) | cold-read SKILL | 보류. 이 레포에서 같은 마찰이 관찰되지 않았다. friction log 대상 |
| 10 | orient·research에서 "인용 있는 사실"과 "추천" 분리, ADR은 승인 뒤 기록 | BMAD deep-recon Codebase 모드 | orient, workflow-research | 기각 권고. P-0033의 근거 연결과 Reorient의 판단·결과 분리가 같은 역할을 한다 |
| 11 | CLAUDE.md 포인터 규칙을 조건부로: Claude Code 2.1.277+는 AGENTS.md를 직접 읽으므로 포인터는 구버전·다른 도구가 필요할 때만 | Claude Code changelog 2.1.277·2.1.281; memory 문서 | Documents 절, setup-workflow 감지 | 채택(문구만). 현재 "필요한 환경에서는"이 이미 조건부라 setup 동작은 바꾸지 않는다 |

## 한계

- 공식 문서는 `.md` raw endpoint로 verbatim 수집했지만 갱신일이 없어 2026-10-11 대비 변경 여부는 본문 비교로만 추정했다. 모델별 페이지 세 개의 핵심 주장은 동일하게 남아 있었다.
- 업스트림 레포는 GitHub API와 릴리스 노트로 확인했다. gstack·gsd-core는 300개 이상 파일 변경으로 API 상한에 걸려 일부 diff만 봤다. 로컬 클론은 쓰지 않았다.
- 이 레포에서 개정 전후를 같은 모델·사례로 비교한 측정은 없다. 모든 후보는 공급자 권고와 타 소스의 관찰이며 이 레포의 실측이 아니다.
- Codex CLI 변화는 GitHub stable 릴리스 본문 기준이다. 날짜 없는 OpenAI 블로그 인덱스는 각 글 페이지에서 날짜를 읽었다.

## 결정 영향

- P-0034: Anthropic·OpenAI 공식 prompting guidance를 최우선 골든 문서로 명시하고, 다른 업스트림 흡수를 골든 문서와 충돌하지 않는 범위로 한정했다. 사용자 결정이며 이 조사에서 세 계열의 수렴이 확인됐다.
- **2026-10-20 결정**: 1·2 → P-0035, 3·4 → P-0036, 5 → P-0037, 11 → P-0038(이 레포 `CLAUDE.md` 삭제, setup은 포인터를 제안하지 않음), 7 → skills/README. 6은 subagent의 자율에 맡긴다는 사용자 판단으로 기각, 8·10 기각, 9 보류(P-0039). AGENTS 블록 템플릿은 줄 수를 늘리지 않고 기존 네 bullet의 문구를 보강했다. 위 표의 권고는 조사 시점의 기록으로 보존한다.

## 참조 원문

모두 2026-10-19 확인. 보존본은 [evidence/2026-10-19-golden-guidance/](evidence/2026-10-19-golden-guidance/)에 있고 무결성 식별자는 그 README에 있다.

| 출처 | 위치 | 버전·게시일 | 사용한 주장 | 보존본 |
| --- | --- | --- | --- | --- |
| Anthropic docs | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/claude-prompting-best-practices | 날짜 표기 없음 | 스캐폴딩 제거, 일반 지시 선호, 승인 경계 | `anthropic/claude-prompting-best-practices.md` |
| Anthropic docs | …/prompting-claude-fable-5-1, …/prompting-claude-opus-5-5, …/prompting-claude-sonnet-5-5, …/prompting-claude-haiku-5-5 | 날짜 표기 없음 | 요청 유형별 산출물, 멈춤 형태, 검증 기준, 범위 유지, 추론 재현 거부 | `anthropic/prompting-claude-*.md` |
| Anthropic docs | https://platform.claude.com/docs/en/build-with-claude/effort | 날짜 표기 없음 | effort 1차 조절, 메시지 단위 변경 | `anthropic/effort.md` |
| Anthropic docs | https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices | 날짜 표기 없음 | 자유도, 500줄, 참조 한 단계 | `anthropic/agent-skills-best-practices.md` |
| Claude Code docs | https://code.claude.com/docs/en/best-practices, …/memory, …/skills, …/sub-agents | 날짜 표기 없음 | 검증 게이트 단계, 증거 제시, CLAUDE.md 200줄, 스킬 frontmatter, subagent 용도 | `anthropic/claude-code-best-practices.md`, `claude-code/*.md` |
| Claude Code changelog | https://code.claude.com/docs/en/changelog, https://raw.githubusercontent.com/anthropics/claude-code/main/CHANGELOG.md | 2.1.257(2026-09-01)~2.1.302(2026-10-16), npm 배포 시각으로 교차 확인 | AGENTS.md 직접 읽기, todo 도구 부재, auto mode 기본, subagent 출력 프레이밍, idle compaction, prompt-audit, verify 스킬 | 없음(URL) |
| Anthropic Engineering | https://www.anthropic.com/engineering | 2026-10-13 | 하네스 관련 새 글 없음 | 없음 |
| OpenAI docs | https://developers.openai.com/api/docs/guides/latest-model (= …/latest-model/gpt-6-astra) | 날짜 표기 없음 | 승인 마지막 단계, 허락 불필요 범주, 과잉 질문, 지시 우선순위, 위임 명시 | `openai/gpt-6-astra-prompting-guide.md` |
| OpenAI docs | https://developers.openai.com/api/docs/guides/reasoning, …/reasoning-best-practices | 날짜 표기 없음 | effort 튜닝 노브, 완료·검증 정의 | `openai/reasoning.md`, `openai/reasoning-best-practices.md` |
| Codex docs | https://learn.chatgpt.com/codex/prompting, …/agent-configuration/agents-md, …/build-skills, …/skills-and-plugins, …/agent-configuration/subagents, …/long-running-work, …/permission-modes, …/sandboxing/auto-review, …/customization/memories | 날짜 표기 없음 | Goal/Context/Output/Boundaries, AGENTS.md 탐색·32 KiB, 스킬 2% 예산, 위임 조건, Outcome·Constraints·Verification, memories 역할 | `openai/codex-*.md` |
| Codex CLI releases | https://github.com/openai/codex/releases (rust-v0.152.0 ~ rust-v0.163.0) | 2026-09-01~2026-10-15 | 승인 보존, Plan mode 복원, 권한 유지 | 없음(URL) |
| OpenAI blog | https://developers.openai.com/blog/maintaining-software-with-the-gpt-6-family | 2026-10-14 | /goal 프롬프트, AGENTS.md 오지시 탐지 | `openai/blog-maintaining-software-with-the-gpt-6-family.md` |
| garrytan/gstack | https://github.com/garrytan/gstack/blob/25dbe34/ETHOS.md, review/gate-integrity.md, docs/designs/HONEST_WORK_GATE_INTEGRITY.md, autoplan/sections/unattended.md | 1.91.135.0 `25dbe34`, 2026-10-18 | Honest Work, 게이트 완화 결정, done/unverified, artifact 종료 | 없음 |
| github/spec-kit | https://github.com/github/spec-kit/blob/c6a4c18/docs/concepts/spec-persistence.md | v1.2.1 `9dca9bf`, 2026-10-16 | converge append-only | 없음 |
| open-gsd/gsd-core | https://github.com/open-gsd/gsd-core/pull/4935, CONTEXT.md Verification Module | v1.17.0, `4d8c0ae` 2026-10-18 | fail-closed 검증 | 없음 |
| BMAD-METHOD | https://github.com/bmad-code-org/BMAD-METHOD/commit/cc237d6, skills/bmad-deep-recon at `85186ed` | v6.12.4 `bab9082`; main `85186ed` 2026-10-18 | inspect-only 리뷰, 인용 있는 사실 분리, cut mode | 없음 |
| mattpocock/skills | https://github.com/mattpocock/skills/compare/main...changeset-release/main | v1.3.1 `49dd158`; 1.3.2 대기 | 변경 없음 | 없음 |
| obra/superpowers, buildermethods/agent-os, aihero.dev, geoffreylitt.com | 각 레포·사이트 | v7.0.0 `bb92a77`; `e892e61`; 2026-10-05; 2026-07-02 | 변경 없음 | 없음 |
