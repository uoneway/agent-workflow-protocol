# 2026-10-30 ponytail evidence

[조사 synthesis](../../2026-10-30-ponytail-review.md)의 토론 과정과 인용 원문을 재검토하기 위한 보존본이다. 기본 읽기 경로나 상시 agent context에 넣지 않는다. 본문을 편집하지 않는다.

## 토론 기록

Claude(Fable 5.1, Claude Code)와 Codex(`codex exec -m gpt-6-astra -s read-only --ephemeral`, codex-cli 0.165.0)가 이 레포 git `78a0424`와 아래 ponytail 원문을 각자 읽고 2라운드로 주고받은 원문이다. Codex 2라운드 입력에는 1라운드 두 문서가 그대로 포함됐다.

| 파일 | 내용 | sha256 앞 12자 |
| --- | --- | --- |
| `claude-round1.md` | Claude의 ponytail 요약, 초기 입장 A·B·C, Codex에 던진 질문 6개 | `358c182f91cb` |
| `codex-round1.md` | Codex의 반론: A 축소, B 완결 책임만, 남는 검사는 레포 규칙, 최소 버전 위험, 벤치마크 수치 재해석, 36회 실험 제안 | `4b9d1f5a35eb` |
| `claude-round2.md` | Claude의 양보와 재반박: 골든 문서 재확인, B 문안, A 착지 위치, 실험 현실성, 충돌 쌍 요청 | `e17c2488b01f` |
| `codex-round2.md` | Codex의 수렴안: mark 보강 문안, Act 문안, 4회 파일럿, 충돌 쌍 2개, 변경 이력 후보 4행 | `6b4bab6d9000` |

## ponytail 원문 (`ponytail/`)

https://github.com/DietrichGebert/ponytail 의 commit `96608e078b2d5ea607c5c3b8b5a54d1c1fba6846`(2026-10-29)에서 2026-10-30에 얕은 클론으로 받은 파일이다. 라이선스는 MIT(`ponytail/LICENSE`, 저작권자 Dietrich Gebert)이며 원문 그대로 보존한다. 이 레포의 프로토콜·스킬에는 이 문구를 옮기지 않는다.

| 파일 | 원본 경로 | sha256 앞 12자 |
| --- | --- | --- |
| `ponytail/SKILL.md` | `skills/ponytail/SKILL.md` — 핵심 프롬프트 | `9badd22a32e1` |
| `ponytail/AGENTS.md` | `AGENTS.md` — 규칙 파일용 압축판 | `b98b15e1d683` |
| `ponytail/ponytail-review.toml` | `commands/ponytail-review.toml` | `a7f57fd8b951` |
| `ponytail/ponytail-audit.toml` | `commands/ponytail-audit.toml` | `eec7971e361d` |
| `ponytail/ponytail-debt.toml` | `commands/ponytail-debt.toml` | `a537eaafad70` |
| `ponytail/benchmark-2026-10-07-agentic.md` | `benchmarks/results/2026-10-07-agentic.md` — 측정 방법·결과·한계 | `a985555ce183` |
| `ponytail/LICENSE` | `LICENSE` | `fb1bc6909ac3` |

README·INSTALL·band/board 구현·다중 호스트 어댑터·examples는 보존하지 않았다. 결론에 쓰이지 않았고 원문 링크로 충분하다.
