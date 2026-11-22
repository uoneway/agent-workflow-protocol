# Agent Workflow Protocol

AI agent와 함께 개발할 때 사람이 방향과 경계를 결정하고, agent가 그 합의 안에서 실행을 완결하도록 돕는 워크플로우 프로토콜입니다. 코드와 git 같은 원천에서 복원할 수 없는 공유 진실만 문서로 남기고, 현재 상태에 대한 설명은 필요할 때 만들어 냅니다.

## 구성

| 무엇 | 어디 | 누가 읽나 |
| --- | --- | --- |
| 원칙과 워크플로우 | [AGENT_WORKFLOW_PROTOCOL.md](./AGENT_WORKFLOW_PROTOCOL.md) | 프로토콜을 이해하거나 고치려는 사람 |
| 결정, 이유, 기각한 대안 | [docs/decisions.md](./docs/decisions.md) | 같은 논의를 다시 하기 전에 확인하려는 사람 |
| 배포 스킬 다섯 개 | [skills/](./skills/) | 작업 중인 agent |
| 레포에 설치되는 블록 | [skills/setup-workflow/templates/agents-block.md](./skills/setup-workflow/templates/agents-block.md) | 이 프로토콜을 채택한 레포의 agent |
| 운영 중 마찰 기록 | [protocol-friction-log.md](./protocol-friction-log.md) | 리뷰를 여는 사람 |
| 외부 사례와 흡수 판단 | [upstream-sources.md](./upstream-sources.md) | 업스트림을 검토하는 사람과 `upstream-scout` |
| 결정의 근거가 된 조사 | [research/](./research/) | 근거를 다시 보려는 사람. `evidence/`는 필요할 때만 엽니다 |

검증, 보고, 문서 저장 위치처럼 모든 작업에 공통인 규칙은 이 프로토콜이 아니라 머신의 전역 지침이 맡습니다.

## 워크플로우 한눈에 보기

`Orient → Align → Act → Reorient`

이 이름은 지금 무엇을 하는지 말하기 위한 어휘이고, 매 요청마다 밟는 단계가 아닙니다. 실행을 맡긴 요청은 필요한 검증까지 이어가고, 상담·리뷰 요청은 근거 있는 답변으로 마칩니다.

| 단계 | 하는 일 |
| --- | --- |
| Orient(상황 파악) | 코드·git·worktree·PR·issue 같은 현재 원천에서 목표와 상태를 파악하고 다음 행동을 제안합니다. |
| Align | 결과와 그 이유, 성공의 증거, 경계, 위임 범위, 다시 논의할 조건을 사람과 agent가 맞춥니다. |
| Act | agent가 합의 안에서 탐색·구현·검증·정리를 이어서 끝냅니다. |
| Reorient | 사람이 다음 판단을 내릴 수 있게 결과를 설명합니다. |

작업 중에는 세 가지를 지킵니다.

- **park**: 새로 나온 가지는 바로 쫓지 않고, 가치가 분명하면 한 줄로 남깁니다.
- **mark**: 다른 곳에서 복원되지 않을 결정·증거·제약만 이유와 함께 남깁니다. 코드에 묶인 한계와 이유는 그 코드 옆 주석에 적습니다.
- **explain**: 사람의 판단이 필요할 때 현재 원천으로 설명하고, 그 설명을 기준 문서로 쌓지 않습니다.

## 스킬

| 스킬 | 언제 | 호출 |
| --- | --- | --- |
| `orient` | 중단한 작업으로 돌아오거나 다음에 할 일을 고를 때 | 모델이 스스로 또는 직접 |
| `align` | 결과·범위·접근 가운데 열린 선택을 정할 때 | 모델이 스스로 또는 직접 |
| `workflow-research` | 프로젝트의 결정이 레포 밖 사실에 달려 있을 때 | 모델이 스스로 또는 직접 |
| `cold-read` | 인계 문서만으로 다른 실행자가 시작할 수 있는지 감사할 때 | 직접 호출할 때만 |
| `setup-workflow` | 레포에 프로토콜 블록을 설치하거나 갱신할 때 | 모델이 스스로 또는 직접 |

`upstream-scout`는 이 레포를 유지보수할 때만 쓰는 스킬이라 배포하지 않습니다. `.agents/skills/`에 있고 Claude Code는 `.claude/skills/` 링크로 읽습니다.

## 쓰는 법

### 레포에 적용하기

대상 레포에서 `setup-workflow`를 부릅니다. 스킬은 `AGENTS.md`에 관리 블록 하나를 설치합니다. 블록 밖의 내용은 건드리지 않고, 누군가 블록을 고쳤으면 덮어쓰지 않고 묻습니다. 스크립트로 직접 할 수도 있습니다.

```bash
bash skills/setup-workflow/scripts/managed-block.sh status <레포>
bash skills/setup-workflow/scripts/managed-block.sh apply <레포>
```

### 스킬 배포하기

```bash
scripts/link-skills.sh
```

스킬을 검사한 뒤 `~/dotfiles/config/ai/skills`에 사본을 냅니다. Claude Code와 Codex에 연결하는 일은 `dotfiles apply`가 합니다. 사본은 직접 고치지 않습니다. 이 레포가 낸 스킬 이름은 `.agent-workflow-protocol-managed`에 기록되어, 여기서 지우거나 이름을 바꾼 스킬은 다음 실행 때 사본도 정리됩니다. 같은 이름의 다른 스킬이 이미 있으면 덮어쓰지 않고 멈춥니다.

### 프로토콜 고치기

1. 쓰다가 어색하거나 빠진 점을 발견하면 `마찰: …`로 남깁니다. agent는 [protocol-friction-log.md](./protocol-friction-log.md)에 한 줄만 적고 그 자리에서 고치지 않습니다.
2. 리뷰에서 항목마다 결정합니다. 변경 제안은 먼저 Anthropic·OpenAI 공식 지침과 대조합니다. 다른 업스트림에서는 문구가 아니라 발상만 가져옵니다.
3. 확정한 변경을 본문과 스킬에 반영하고, 결정·이유·기각한 대안을 [docs/decisions.md](./docs/decisions.md)에 남깁니다.
4. `bash tests/setup-workflow.sh`를 돌리고 배포합니다.

agent가 따르는 이 레포의 작업 규칙은 [AGENTS.md](./AGENTS.md)에 있습니다.
