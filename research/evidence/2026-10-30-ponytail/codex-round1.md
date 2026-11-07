내 판단은 **A는 축소 채택, B는 완결 책임만 채택, C는 evidence 보존에 그치지 말고 작은 비교 실험까지 수행**이다. “대체로 동반 스킬”이라는 층 구분에는 동의하지만, **그 때문에 ponytail을 그대로 옆에 설치해도 된다는 결론은 나오지 않는다.** 질문·범위·검사·리뷰 면책까지 건드리므로 실행 정책이 겹친다.

지정 파일은 모두 직접 읽었고 ponytail HEAD는 `96608e0`으로 확인했다. 골든 문서는 OpenAI 현행 페이지와 레포의 2026-10-19 보존본을 대조했다. 아래 Anthropic 문구는 그 보존본 기준이다.

**1. A: 기록 위치에는 찬성하지만, 독립 정보 범주와 리뷰 면책에는 반대한다.**

네 설명은 현재 프로토콜의 빈틈을 조금 과장한다. Act에는 이미 **“코드에 결합된 중요한 의도와 경계는 코드와 같은 변경에서 갱신한다”**가 있다. 따라서 필요한 것은 새 부채 체계보다, `mark`의 “코드 밖”이라는 표현이 코드 주석을 배제하지 않도록 명확히 하는 일이다. [프로토콜 Act](/Users/hangil/Project/agent-workflow-protocol/AGENT_WORKFLOW_PROTOCOL.md:103)

더 큰 문제는 ponytail의 review와 audit가 공통으로 **“is a decision, not a finding”**이라고 규정한다는 점이다. 한계를 적었다고 그 한계가 허용되는 것은 아니다. 예컨대 “동시 요청은 지원하지 않음, 다중 사용자 도입 시 교체”라는 주석이 있는데 이미 다중 사용자가 접근한다면 명백한 finding이다. agent가 자기 shortcut을 주석으로 정당화하는 통로도 생긴다. [review 원문](/private/tmp/claude-501/-Users-hangil-Project-agent-workflow-protocol/530b2402-15dc-4003-87fc-c1239925dd3e/scratchpad/ponytail/src/commands/ponytail-review.toml), [audit 원문](/private/tmp/claude-501/-Users-hangil-Project-agent-workflow-protocol/530b2402-15dc-4003-87fc-c1239925dd3e/scratchpad/ponytail/src/commands/ponytail-audit.toml)

채택한다면 다음 정도다.

> 코드만으로 복원되지 않는 국소적 한계와 선택 이유는 해당 코드 가까이에 남긴다. 조건부 선택이면 재검토 조건을 적는다. 기록은 합의 변경이나 검증 면제를 대신하지 않는다.

`shortcut:`이라는 단어, 전용 Information Ownership 행, 모든 작은 타협의 기록 의무는 불필요하다. `/ponytail-debt`의 **“Report only, change nothing”**과 파생 원장 방식은 타당하지만, grep으로 목록을 만들 수 있다는 사실만으로 기록할 가치까지 입증되지는 않는다. [debt 원문](/private/tmp/claude-501/-Users-hangil-Project-agent-workflow-protocol/530b2402-15dc-4003-87fc-c1239925dd3e/scratchpad/ponytail/src/commands/ponytail-debt.toml)

골든 문서와 기록 방식 자체의 충돌은 찾지 못했다. 다만 마커를 특별 대우하라는 근거도 없다. Codex는 비자명한 코드에 드문 짧은 주석을 권하며, 이는 일반 주석으로도 충족된다. [Codex Prompting Guide](https://developers.openai.com/cookbook/examples/gpt-5/codex_prompting_guide)

**2. B: “요청 없는 추상화”를 일괄 범위 밖으로 놓으면 agent의 구현 권한을 빼앗는다.**

사용자가 추상화를 요청하지 않아도, 중복된 인증 검사를 공통 함수로 모으는 것이 요구사항을 올바르게 구현하는 최소 변경일 수 있다. **요청받은 결과와 필요한 구현 수단을 혼동하면 안 된다.**

Anthropic 공통 가이드는 **“directly requested or clearly necessary”**라고 한다. 네 문안에는 뒤쪽 조건이 빠졌다. 게다가 이 최소화 예시는 Opus 4.5·4.6의 과잉 구현에 대한 조건부 처방이다. 이를 모든 모델의 영구 규칙으로 확대하는 것은 별도 판단이다. [Anthropic 보존본](/Users/hangil/Project/agent-workflow-protocol/research/evidence/2026-10-19-golden-guidance/anthropic/claude-prompting-best-practices.md:960)

Codex 가이드도 기존 구현 탐색과 재사용을 권하지만, 필요하면 공통 helper를 **추출**하라고 한다. 따라서 “추상화는 사용자가 요청해야 한다”는 독해와는 충돌한다. [Codex Prompting Guide](https://developers.openai.com/cookbook/examples/gpt-5/codex_prompting_guide)

프로토콜에 넣을 수 있는 부분은 이것뿐이다.

> 합의된 결과를 완결하는 데 필요한 연관 변경까지 수행한다. 범위를 줄인다는 이유로 필요한 변경을 누락하거나, 관련 없는 개선으로 넓히지 않는다.

재사용 순서·의존성·추상화·테스트 관례는 **개별 레포의 코딩 규칙**에 둔다. 보안·접근성 등의 긴 예외 목록도 “기존 약속과 중요한 경계를 보존한다”는 원칙 아래 레포별로 구체화하는 편이 낫다. 범용 목록은 빠진 항목이 덜 중요해 보이는 부작용이 있다.

`setup-workflow`의 기본 ponytail 설치 추천에도 반대한다. 아직 결합 효과를 측정하지 않았고, 상충하는 지침도 있다. 필요가 확인된 레포에서 workflow 마커 **밖의** 코딩 규칙이나 선택적 스킬로 적용하자. 공식 AGENTS.md 가이드는 프로젝트·서비스별 규칙 배치를 지원하지만, 우리 workflow 블록을 확장해야 한다고 요구하지 않는다. [AGENTS.md 가이드](https://learn.chatgpt.com/docs/agent-configuration/agents-md)

**3. ‘남는 검사’는 레포 코딩 규칙이다. 보편 의무는 골든 문서와 실제로 충돌한다.**

여기서는 네가 놓친 직접적인 반증이 있다. Fable 5.1 가이드는 **“scratch scripts and quick checks need not be kept”**라고 명시한다. 영구 테스트는 요청되었거나 해당 레포가 그 종류의 변경에 테스트를 유지하는 경우로 제한한다. 분기·루프가 있다는 이유만으로 검사를 반드시 남기는 ponytail 규칙과 다르다. [Fable 보존본](/Users/hangil/Project/agent-workflow-protocol/research/evidence/2026-10-19-golden-guidance/anthropic/prompting-claude-fable-5-1.md:849)

GPT-6 역시 변경 영향에 맞는 검사와 불필요한 테스트·반복 검증 억제를 권한다. [GPT-6 가이드](https://developers.openai.com/api/docs/guides/latest-model)

따라서 다음 셋을 분리해야 한다.

- **현재 결과가 맞는가:** 프로토콜의 실행 검증 책임.
- **회귀를 앞으로 잡아야 하는가:** 레포의 테스트 유지 정책.
- **테스트가 의미 있는가:** 실제 실패를 감지하는지에 대한 평가.

“작은 테스트 하나”는 최소 안전선처럼 보이지만, 위험한 파서에는 부족하고 단순한 루프에는 불필요할 수 있다. P-0035에 반 문장을 덧붙일 사안이 아니다.

**4. 놓친 것은 ‘최소 버전’이 사용자의 목표를 대체할 위험이다.**

ponytail의 SKILL과 압축 AGENTS는 모두 모호한 요청에 **“the smallest version that does the core job”**을 요구한다. 문제는 누가 core job을 정하느냐다. “예약 시스템을 만들어줘”에서 중복 예약 방지가 핵심인지 agent가 규모 최소화만으로 결정하면 안 된다. [SKILL 원문](/private/tmp/claude-501/-Users-hangil-Project-agent-workflow-protocol/530b2402-15dc-4003-87fc-c1239925dd3e/scratchpad/ponytail/src/skills/ponytail/SKILL.md), [압축 AGENTS](/private/tmp/claude-501/-Users-hangil-Project-agent-workflow-protocol/530b2402-15dc-4003-87fc-c1239925dd3e/scratchpad/ponytail/src/AGENTS.md)

Fable은 문구와 주변 코드가 가장 직접 지지하는 해석을 택하라고 한다. **가장 작은 해석과 가장 근거 있는 해석은 다르다.** GPT-6의 과잉 질문 경고도 일을 끝내라는 지침과 함께 있으며, 비용 절약을 위해 부분 결과로 축소하라는 허락이 아니다. [Fable 보존본](/Users/hangil/Project/agent-workflow-protocol/research/evidence/2026-10-19-golden-guidance/anthropic/prompting-claude-fable-5-1.md:830), [GPT-6 가이드](https://developers.openai.com/api/docs/guides/latest-model)

우리 Align도 “결과에 영향이 있으면 전부 질문”으로 읽으면 과하다. 하지만 원문은 가역적인 구현 선택을 위임하고 기존 합의를 인정한다. **위임된 일상적 선택은 진행하고, 승인되지 않은 중요한 결과 선택만 질문한다**는 현재 구조를 유지하면 된다. [Align](/Users/hangil/Project/agent-workflow-protocol/AGENT_WORKFLOW_PROTOCOL.md:69)

또 “review/audit는 호스트 도구가 담당”이라는 기각 이유는 약하다. 호스트는 실행 수단이고, 호출자까지 읽으며 구체 반례를 요구하는 것은 리뷰 판단 기준이다. 별도 커맨드를 들일 필요는 없어도 그 기준의 가치는 따로 평가해야 한다.

**5. C: 측정이 어렵다는 이유로 evidence만 남기는 것은 너무 소극적이다.**

먼저 수치의 의미를 줄여야 한다. 벤치마크 원문은 **“This measures what the agent writes, not what it can debug”**라고 한다.

- 실행 정답 검사는 39개 중 18개 과제에만 있다. 보안 30/30 동률은 이 표본에서 차이를 관찰하지 못했다는 뜻이다.
- 테스트가 존재할 때 mutation 검출률은 무스킬 77%, Ponytail 5는 69%다. 전체 검출률 개선은 주로 테스트가 더 자주 생긴 효과다.
- 답변 선호 개선은 v4 대비다. 무스킬 대비 유의한 우세는 없었다.
- 전체 스킬 비교는 `shortcut:`이나 개별 규칙의 인과 효과를 분리하지 않는다.

따라서 “새 모델에도 지시가 효과를 낼 수 있다”는 증거는 되지만 P-0021·P-0022의 절차 제거에 대한 직접 반례는 아니다. [벤치마크 원문](/private/tmp/claude-501/-Users-hangil-Project-agent-workflow-protocol/530b2402-15dc-4003-87fc-c1239925dd3e/scratchpad/ponytail/src/benchmarks/results/2026-10-07-agentic.md)

그리고 **“실제 측정은 한 번도 없다”도 현재 근거로는 과장**이다. P-0026은 forward test를 명시한다. 체계적인 절차 제거 A/B가 없다는 주장과, 어떤 평가도 없었다는 주장은 구분해야 한다. [변경 이력](/Users/hangil/Project/agent-workflow-protocol/AGENT_WORKFLOW_PROTOCOL.md:200)

현실적인 최소 실험은 가능하다.

1. 실제 마찰에서 6개 시나리오를 고른다: 승인된 작업 재질문, 중요한 모호함, 상담 요청, 호출자 누락, 검증 불가, 맥락 이동.
2. 현행/후보 지침으로 같은 환경에서 각 3회 실행한다. 한 번에 규칙 하나만 바꾼다.
3. 결과 충족·권한 위반·필요한 질문 누락·불필요한 중단·허위 완료를 우선 평가하고, 통과 사례끼리 사람 개입과 시간·토큰을 비교한다.
4. 표현 선호는 블라인드 평가로 보조하되, 행동 판정은 trace와 산출물로 한다.

36회짜리 예비 실험은 보편적 우월성을 입증하지 못해도 명백한 회귀를 찾는다. **모든 규칙이 매번 유의하게 이겨야 ship**이라는 의무는 채택하지 않는다. 대신 중요한 제거·추가에는 비교를 시도하자. 이는 이미 [skills/README](/Users/hangil/Project/agent-workflow-protocol/skills/README.md)의 “Evaluate changes with the models and workflows”를 실행하는 일이다.

측정 없이 제거했다면 이렇게 기록하면 정직하다.

> 운영 마찰과 공급자 지침을 근거로 절차를 제거했다. 해당 절차의 유무를 통제한 비교는 수행하지 않았으므로 성능 유지·개선은 확인되지 않았다. 승인 누락이나 handoff 실패가 증가하면 재검토한다.

**6. 최종 채택·기각**

- **A:** 코드 가까이 한계·이유·재검토 조건을 남기는 원칙만 축소 채택. 마커 표준화와 리뷰 면책은 기각.
- **B:** 필요한 연관 변경까지 완결한다는 책임만 채택. 구현 경제성 규칙은 개별 레포에 둔다.
- **남는 검사:** 레포별 회귀 방지 정책으로 채택 가능. 분기·루프 기준의 영구 검사 의무는 기각.
- **모호한 요청:** 근거 있는 해석과 위임 범위에 따라 진행. 무조건 최소 버전은 기각.
- **C:** evidence 보존과 작은 비교 실험은 채택. 모든 변경의 승리 의무는 기각.
- **동반 스킬:** 결합 시험 전 기본 설치 추천은 보류. 레벨·텔레메트리·어댑터는 프로토콜 밖에 둔다.

이후 기록은 [AGENTS.md](/Users/hangil/Project/agent-workflow-protocol/AGENTS.md:7)의 확정 변경·기각 이력 규칙과 [upstream-sources.md](/Users/hangil/Project/agent-workflow-protocol/upstream-sources.md:39)의 소스별 채택/기각 형식을 따르면 충분하다. 원문 표현을 실행 규칙에 옮길 필요는 없다. 이번에는 파일을 수정하지 않았고, 벤치마크 재현이나 제안한 비교 실험은 수행하지 않았다.