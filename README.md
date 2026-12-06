# Agent Workflow Protocol

AI agent와 함께 어떤 흐름과 원칙으로 개발해나가야 하는지를 기술한 레포입니다. 사람은 방향과 경계를 정하고, agent는 그 합의 안에서 구현과 검증까지 마칩니다. 문서에는 코드나 git 이력에서 알 수 없는 결정의 의도와 이유만 남기고, 사람에게 도움되는 정보는 문서로 만들기보다 그때그때 agent가 설명합니다. 스킬을 전역에 설치하고, 프로젝트마다 `AGENTS.md`에 지침을 추가해 적용합니다.

## 구성

| 내용 | 위치 |
| --- | --- |
| 원칙과 작업 흐름 설명 | [AGENT_WORKFLOW_PROTOCOL.md](./AGENT_WORKFLOW_PROTOCOL.md) |
| `AGENTS.md`에 추가하는 지침 문구 원본 | [skills/setup-workflow/templates/agents-block.md](./skills/setup-workflow/templates/agents-block.md) |
| 스킬 다섯 개 | [skills/](./skills/) |
| Orca 봇의 `SOUL.md` 원본 | [templates/orca-bot-SOUL.md](./templates/orca-bot-SOUL.md) |

## 설치

### 1. 스킬 설치

`skills/` 아래 스킬 폴더를 쓰는 도구의 개인 스킬 폴더에 복사하거나 링크합니다. Claude Code는 `~/.claude/skills/`를, Codex는 `~/.agents/skills/`를 읽습니다.

```bash
git clone https://github.com/uoneway/agent-workflow-protocol.git
cd agent-workflow-protocol
mkdir -p ~/.claude/skills ~/.agents/skills
for dir in skills/*/; do
  name="$(basename "$dir")"
  ln -s "$PWD/skills/$name" ~/.claude/skills/"$name"
  ln -s "$PWD/skills/$name" ~/.agents/skills/"$name"
done
```

### 2. 레포의 `AGENTS.md`에 지침 문구 추가

프로토콜을 적용할 레포에서 agent에게 `setup-workflow` 스킬을 쓰라고 하면, 그 레포의 `AGENTS.md`에 지침 문구를 추가합니다. `AGENTS.md`의 다른 내용은 건드리지 않습니다. 누군가 추가된 지침 문구를 직접 고쳐 두었다면 덮어쓰지 않고 어느 쪽을 남길지 묻습니다.

agent 없이 추가하려면 1단계에서 받은 이 레포 폴더에서 스크립트를 실행합니다.

```bash
bash skills/setup-workflow/scripts/managed-block.sh status <레포 경로>
bash skills/setup-workflow/scripts/managed-block.sh apply <레포 경로>
```

### 3. (선택) Orca 봇 만들기

[Orca](https://github.com/stablyai/orca)에서 프로젝트 하나를 맡는 봇을 만들고, 봇에게 말을 걸기 전에 [templates/orca-bot-SOUL.md](./templates/orca-bot-SOUL.md)를 `~/.orca/bots/<봇 이름>/SOUL.md`에 덮어써 `<…>` 자리를 채웁니다. 기본 SOUL.md가 남아 있는 채로 말을 걸면 봇이 SOUL.md를 스스로 새로 써서, 나중에 넣은 내용을 덮어쓸 수 있습니다. 템플릿을 고친 뒤에는 봇의 SOUL.md에 다시 복사해야 합니다(Orca는 링크된 SOUL.md를 읽지 않습니다). 맡길 레포에는 2단계의 지침 문구가 있어야 합니다. 봇 설정의 프로젝트 연결은 그 레포의 스킬을 봇에게 보여 주는 기능이라, 레포에 프로젝트 스킬이 없으면 하지 않아도 됩니다. 봇이 어떻게 일하는지는 본문의 "Orca 봇과 함께 일하기" 절에 있습니다.

## 스킬

agent는 상황에 맞는 스킬을 스스로 부르고, 사용자도 이름으로 부를 수 있습니다. `cold-read`는 사용자가 부를 때만 실행됩니다.

| 스킬 | 언제 쓰나 |
| --- | --- |
| `orient` | 중단한 작업으로 돌아오거나 다음에 할 일을 고를 때 |
| `align` | 결과, 범위, 접근 방식 가운데 아직 정하지 않은 것을 정할 때 |
| `workflow-research` | 프로젝트의 결정이 레포 밖의 사실에 달려 있을 때 |
| `cold-read` | 인계 문서만 받은 다른 실행자가 바로 일을 시작할 수 있는지 점검할 때 |
| `setup-workflow` | 레포의 `AGENTS.md`에 지침 문구를 추가하거나 갱신할 때 |

## 이 레포를 고칠 때

고칠 때 지킬 규칙과 참고할 문서(결정 기록, 참고한 외부 사례, 조사 자료)는 [AGENTS.md](./AGENTS.md)에 있습니다.
