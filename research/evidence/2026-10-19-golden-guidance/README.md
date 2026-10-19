# 2026-10-19 golden guidance evidence — 공식 문서 원문 스냅샷

Anthropic·OpenAI 공식 prompting·agent guidance와 Claude Code 문서의 **2026-10-19 snapshot**이다. [조사 synthesis](../../2026-10-19-upstream-and-golden-guidance-review.md)의 결론을 다른 관점에서 재검토할 수 있도록 기본 읽기 경로 밖에 보존한다. 현재 제품 정보로 간주하거나 상시 agent context에 넣지 않는다. 2026-07-24 snapshot([model-prompting-guide](../model-prompting-guide/))은 덮어쓰지 않고 별도 시점의 evidence로 함께 둔다.

규칙은 [model-prompting-guide/README.md](../model-prompting-guide/README.md)와 같다. 각 파일 상단 frontmatter(`source` / `fetched` / `note`)를 유지하고 본문을 편집·요약·번역하지 않는다. 모든 페이지는 문서 사이트가 제공하는 `.md` raw endpoint에서 받았고, 어느 페이지에도 last-updated 날짜 표기는 없다. 라이선스나 공개 범위가 달라지면 전체 본문 대신 허용된 최소 인용과 원문 locator·확인일·무결성 식별자만 유지한다.

수집 범위에서 제외한 것: OpenAI의 hooks·rules·agent-approvals-security 페이지(하네스 메커니즘만 다룸), 변경 로그와 블로그 인덱스(참조 원문 목록의 URL로 충분), GitHub 릴리스 본문.

| 파일 | 대상 | sha256 앞 12자 |
| --- | --- | --- |
| `anthropic/prompt-engineering-overview.md` | Prompt engineering overview — best practices로 가는 라우터 | `7ce045c8cedf` |
| `anthropic/claude-prompting-best-practices.md` | Claude prompting best practices — 모델 공통 living reference | `20b1fd3b64a5` |
| `anthropic/prompting-claude-fable-5-1.md` | Prompting Claude Fable 5.1 | `08f6fb4bba14` |
| `anthropic/prompting-claude-opus-5-5.md` | Prompting Claude Opus 5.5 | `6d898cd01aa0` |
| `anthropic/prompting-claude-sonnet-5-5.md` | Prompting Claude Sonnet 5.5 | `f2461869dd99` |
| `anthropic/prompting-claude-haiku-5-5.md` | Prompting Claude Haiku 5.5 | `bfb1dc92aaa2` |
| `anthropic/effort.md` | Effort 파라미터 가이드 | `a91a031b6d32` |
| `anthropic/agent-skills-best-practices.md` | Agent Skills best practices | `fd5986e0d7f2` |
| `anthropic/claude-code-best-practices.md` | Claude Code best practices | `134150bd2aaa` |
| `claude-code/claude-code-docs-best-practices.md` | Claude Code best practices(code.claude.com 경로, 위와 같은 문서의 별도 fetch) | `574cc60fec8f` |
| `claude-code/claude-code-docs-memory.md` | Claude Code memory — CLAUDE.md·rules·auto memory | `ce9ba772e9a6` |
| `claude-code/claude-code-docs-skills.md` | Claude Code skills — 위치·frontmatter·lifecycle | `537f35965e2a` |
| `claude-code/claude-code-docs-sub-agents.md` | Claude Code subagents | `ed1dbf80b4a8` |
| `openai/gpt-6-astra-prompting-guide.md` | Using GPT-6 — Astra·Sol·Luna 프롬프팅 가이드(`latest-model`과 동일 본문) | `8a433ac6b0d3` |
| `openai/reasoning.md` | Reasoning models — effort·configuration_update·prompting advice | `88ee6861c8b5` |
| `openai/reasoning-best-practices.md` | Reasoning best practices(o-series 시대 문서, GPT-6 미반영) | `160c576c2236` |
| `openai/prompt-engineering.md` | Prompt engineering 일반 가이드 | `1e17245884dd` |
| `openai/codex-prompting.md` | Codex prompting — Goal/Context/Output/Boundaries | `9c8eb9cd6f76` |
| `openai/codex-agents-md.md` | Codex AGENTS.md — 탐색 순서·용량·Code Review Rules | `38674ca6e25f` |
| `openai/codex-build-skills.md` | Codex build skills — 2% 컨텍스트 예산, 설명 축약 | `b6b8b1722b76` |
| `openai/codex-skills-and-plugins.md` | Codex skills and plugins — 로드 경로·symlink | `5767f544bae1` |
| `openai/codex-subagents.md` | Codex subagents — 위임 조건·custom agents | `6e690ba57d09` |
| `openai/codex-long-running-work.md` | Codex goal mode — Outcome·Constraints·Verification | `9a9258418fd7` |
| `openai/codex-permission-modes.md` | Codex permission modes | `bacdd77b2dc8` |
| `openai/codex-auto-review.md` | Codex auto-review reviewer agent | `48edb258fe5a` |
| `openai/codex-memories.md` | Codex memories — AGENTS.md와의 역할 분리 | `0e5a36b2d74e` |
| `openai/blog-maintaining-software-with-the-gpt-6-family.md` | OpenAI blog 2026-10-14 — /goal 프롬프트, AGENTS.md 오지시 탐지 | `f24142363619` |
