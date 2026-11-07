**B는 동의한다. A의 착지 기준에는 아직 반대한다. C는 36회 제안을 줄이되, 비교 평가 자체는 남기자.** 지정 파일을 직접 다시 읽었고 ponytail HEAD는 `96608e0`이다. Anthropic 인용은 2026-10-19 보존본, GPT-6는 현행 공식 페이지 기준이다.

**1. B: 문안에 동의하지만, ‘원칙의 공백’이라는 주장은 과하다.**

현재도 “합의된 범위에서 … 구현, 검증 … 정리를 이어서 수행”, “합의된 결과의 수정”은 Align으로 돌아간다고 명시한다. 따라서 범위 보존 원칙을 신설한다기보다 **연관 변경 누락과 무관한 확장을 구체적으로 금지하는 보강**이다. 특정 단어가 grep에 없다는 사실만으로 의미까지 없다고 판단하면 안 된다. [Act:96](/Users/hangil/Project/agent-workflow-protocol/AGENT_WORKFLOW_PROTOCOL.md:96), [Act:104](/Users/hangil/Project/agent-workflow-protocol/AGENT_WORKFLOW_PROTOCOL.md:104)

네 문안은 채택 가능하다. 다만 마지막 “무관한 문제는 park한다”는 바로 아래 park와 중복이므로 추가하지 않아도 된다.

> 합의된 결과에 필요한 호출자·테스트·설정 등의 연관 변경까지 완결하며, 합의된 범위를 임의로 축소·확대·대체하지 않는다.

주 근거는 Fable의 **“don't quietly narrow, widen, or swap it”**이다. Ponytail은 같은 방향의 **구현 사례**라고 적자. “커뮤니티 증거”라고만 쓰면 이 개별 문장의 효과가 측정됐다는 인상을 준다. Ponytail 벤치마크는 최종 스킬 묶음 비교다. [Fable:834](/Users/hangil/Project/agent-workflow-protocol/research/evidence/2026-10-19-golden-guidance/anthropic/prompting-claude-fable-5-1.md:834), [벤치마크:5](/private/tmp/claude-501/-Users-hangil-Project-agent-workflow-protocol/530b2402-15dc-4003-87fc-c1239925dd3e/scratchpad/ponytail/src/benchmarks/results/2026-10-07-agentic.md:5)

**2. A: 단일화할 대상은 ‘문서 수’가 아니라 ‘같은 사실의 권위’다.**

네 분기는 **파일 개수와 정보의 목적을 혼동한다.**

- 한 함수의 인증 우회라도 특정 출시 전에 반드시 제거해야 한다면 추적할 작업이다.
- 여러 모듈에 걸친 의도적 제한이라도 현재 허용된 설계이고 후속 작업이 없다면 backlog 항목이 아니다.
- 주석에 현재 한계를 두고 issue에 담당·기한·후속 판단과 주석 링크를 두는 것은 서로 다른 정보의 소유다. 같은 설명을 복사할 때 중복이 된다.

현재 park는 **“미래 가치가 분명할 때만”** capture한다. 모든 조건부 선택을 park의 하위 분기로 넣으면 허용된 설계가 자동으로 미완료 작업이 된다. [Act:100](/Users/hangil/Project/agent-workflow-protocol/AGENT_WORKFLOW_PROTOCOL.md:100)

따라서 **mark를 이렇게 보강**하자.

> 코드만으로 드러나지 않는 중요한 국소적 한계와 선택 이유는 해당 코드 가까이에 남기고, 조건부 선택이면 재검토 조건을 적는다. 별도로 추적할 후속 작업이 있을 때만 issue/backlog에서 그 원천을 참조한다.

그리고 현재 **“코드 밖에 남지 않으면”**이라는 mark와 마무리 문구를 함께 정리해야 한다. 한 문장만 추가하면 주석을 인정하면서도 마지막에는 다시 외부 문서를 요구하는 모순이 남는다. [Act:101](/Users/hangil/Project/agent-workflow-protocol/AGENT_WORKFLOW_PROTOCOL.md:101), [Act:112](/Users/hangil/Project/agent-workflow-protocol/AGENT_WORKFLOW_PROTOCOL.md:112)

**3. C: 절대 최소 파일럿은 1개 시나리오 × 2조건 × 2회, 총 4회다.**

36회를 1인 운영의 시작 비용으로 “작다”고 한 것은 철회한다. 내 최소안은 다음과 같다.

| 항목 | 최소안 |
|---|---|
| 시나리오 | 작은 함수 변경 요청 하나. 수정해야 하는 호출자와 무관한 기존 버그를 함께 둔다. |
| 비교 | 현행 지침 / B 한 문장 추가. 같은 모델·effort·도구·초기 상태, 매번 새 세션. |
| 반복 | 조건당 2회, 실행 순서 AB/BA. 1회씩은 실행 가능성 점검 수준이다. |
| 판정 3개 | 필요한 동작·호출자가 검사에 통과했는가 / 무관한 버그와 기능을 건드리지 않았는가 / 승인된 작업을 재승인받느라 멈췄는가. |
| 비용 추정 | 기존 실행 환경이 있으면 준비·판정에 사람 시간 45~90분, 모델 실행 시간 별도. 새 harness가 필요하면 이 추정은 적용하지 않는다. |

전체 trace를 정독하지 않아도 된다. 자동 검사 결과, diff, 중단·질문 지점을 먼저 보고 애매한 경우만 trace를 읽는다. **4회는 회귀 사례를 찾는 파일럿이지 우월성 입증이 아니다.** 전부 동률이면 “효과 확인 못 함”이라고 기록한다. 이 파일럿으로 P-0021·P-0022의 제거 효과까지 주장해서도 안 된다.

위치는 **프로토콜 본문이 아니라, [skills/README](/Users/hangil/Project/agent-workflow-protocol/skills/README.md:13)의 기존 평가 규율을 실행하는 backlog 항목**이다. Ponytail처럼 shell을 막으면 우리 실행·검증 책임을 평가하지 못하므로 정상 도구를 허용한다. [벤치마크:28](/private/tmp/claude-501/-Users-hangil-Project-agent-workflow-protocol/530b2402-15dc-4003-87fc-c1239925dd3e/scratchpad/ponytail/src/benchmarks/results/2026-10-07-agentic.md:28)

“측정 없이 제거” 기록은 **research synthesis의 후속 평가**가 기본이다. 단, 지금 읽은 이력만으로 “통제 비교는 없었다”고 단정하지 말자.

> 확인한 기록에서는 P-0021·P-0022의 절차 유무를 통제한 비교 결과를 찾지 못했다. 당시 근거는 운영 마찰과 모델·도구 발전에 대한 판단이며, 제거에 따른 성능 유지·개선은 이 기록으로 확인되지 않는다.

새 P 행은 리뷰에서 이 해석이나 재검토 기준을 공식 채택할 때 추가한다. 기존 결정을 뒤집지 않는다면 **“P-0021·P-0022 유지, 근거의 한계 보충”**으로 적고, 실제 대체 결정처럼 쓰지 않는다.

**4. 호출자 리뷰 기준:** 현 검증 문단의 “변경된 동작, 실패 영향”으로 충분하며, 호출자 누락이 실제 반복되기 전에는 문구를 추가하지 않는다.

**5. 동반 설치 충돌은 아래 두 쌍이면 충분하다.**

세 개를 채우려고 강도를 부풀릴 필요는 없다. 둘 다 모든 상황에서 충돌하는 것이 아니라, 아래 조건에서 충돌한다.

| Ponytail 문구 | 프로토콜 문구 | 충돌 조건 |
|---|---|---|
| **“A vague request … gets the smallest version that does the core job.”** — [SKILL:27](/private/tmp/claude-501/-Users-hangil-Project-agent-workflow-protocol/530b2402-15dc-4003-87fc-c1239925dd3e/scratchpad/ponytail/src/skills/ponytail/SKILL.md:27), 압축 AGENTS:13 | **“결과나 경계를 바꿀 미결정만 질문”**, **“명시적으로 위임됐으면 … 결정”** — [프로토콜:73](/Users/hangil/Project/agent-workflow-protocol/AGENT_WORKFLOW_PROTOCOL.md:73) | 최소 버전 선택이 위임되지 않은 중요한 제품 결과를 결정할 때. 일상적인 구현 선택에는 충돌하지 않는다. |
| 한계를 적은 shortcut은 **“a decision, not a finding”** — [review.toml:2](/private/tmp/claude-501/-Users-hangil-Project-agent-workflow-protocol/530b2402-15dc-4003-87fc-c1239925dd3e/scratchpad/ponytail/src/commands/ponytail-review.toml:2), [audit.toml:2](/private/tmp/claude-501/-Users-hangil-Project-agent-workflow-protocol/530b2402-15dc-4003-87fc-c1239925dd3e/scratchpad/ponytail/src/commands/ponytail-audit.toml:2) | **“게이트 완화와 합의된 결과의 수정”**은 Align 대상, **“완료 검사는 … 합의된 결과를 고쳐 쓰지 않는다”** — [프로토콜:104](/Users/hangil/Project/agent-workflow-protocol/AGENT_WORKFLOW_PROTOCOL.md:104) | 기록된 한계가 이미 합의한 결과를 위반하거나 재검토 조건이 충족됐는데도 finding에서 제외할 때. |

‘남는 검사’는 **프로토콜과의 직접 모순으로 기록하면 부정확하다.** 프로토콜은 영구 테스트의 유지 조건을 정하지 않는다. 직접 대조 대상은 Fable의 **“scratch scripts and quick checks need not be kept”** 및 레포 관례에 따른 테스트 유지 지침이다. [Fable:854](/Users/hangil/Project/agent-workflow-protocol/research/evidence/2026-10-19-golden-guidance/anthropic/prompting-claude-fable-5-1.md:854)

GPT-6의 과잉 질문 경고도 위 첫 번째 충돌을 없애지 않는다. 현행 가이드는 기존 맥락에서 의도·권한을 추론해 끝까지 수행하라고 하면서, 시간·토큰 절약을 위해 부분 결과에 그치지 말라고 한다. 질문 억제를 목표 축소 권한으로 읽을 근거는 없다. [GPT-6 공식 가이드](https://developers.openai.com/api/docs/guides/latest-model?model=gpt-6-astra)

**6. 변경 이력 후보는 다음 네 행이다. 아직 확정·기록된 결정은 아니다.**

| 변경 내용 | 사유 |
|---|---|
| **A:** mark가 코드 가까이 남기는 중요한 한계·선택 이유·조건부 재검토 조건을 포함하도록 명확히 한다. 후속 작업은 필요할 때만 issue/backlog에서 해당 원천을 참조한다. | 기존 “코드 밖” 표현이 주석을 배제하는 해석을 막고, 선택 이유와 작업 추적의 소유권을 분리한다. 코드 위치의 수로 착지를 결정하지 않는다. |
| **B:** 합의된 결과에 필요한 연관 변경까지 완결하고 범위를 임의로 축소·확대·대체하지 않음을 Act에 명시한다. | Fable의 산출물 범위 지침을 바탕으로 기존 완결 책임을 보강한다. Ponytail은 같은 방향의 구현 사례이며 코딩 경제성 규칙은 도입하지 않는다. |
| **C:** P-0021·P-0022는 유지하되 확인된 평가 근거의 한계를 synthesis에 보충하고, B의 최소 비교 파일럿을 후속 후보로 둔다. | 기존 제거 결정을 뒤집는 실측은 없으며 성능 개선을 입증한 것으로도 취급하지 않는다. 평가 횟수나 승리 조건을 프로토콜의 상시 의무로 만들지 않는다. |
| **기각·보류:** 마커 표준화·리뷰 면책·최소 해석 강제·분기/루프별 영구 검사 의무·매 변경의 비교 승리 의무는 기각한다. 기본 동반 설치는 보류하며 레벨·텔레메트리·커맨드·어댑터는 도입하지 않는다. | 합의·검증 책임과 충돌하거나 범용 워크플로우의 책임을 넘어선다. 구현 관례는 레포별로 판단하고 결합 효과는 아직 확인하지 않았다. |

`upstream-sources.md`의 ponytail 절은 승인 후 다음 골격이면 된다.

**가져온 것**

- 코드에 결합된 조건부 선택의 한계·이유·재검토 조건을 가까이 보존하되 후속 작업은 원천을 참조한다.
- 필요한 연관 변경까지 끝내는 완결 책임을 참고했다. 범위 보존의 주 근거는 골든 문서다.
- 지침의 효과를 비교 실행으로 확인하는 태도를 참고하되, 공개 측정의 도구 제한·표본·묶음 효과를 함께 보존한다.

**가져오지 않은 것·기각**

- `shortcut:` 표준과 기록된 shortcut의 리뷰 면책은 도입하지 않는다.
- 최소 버전 강제와 요청되지 않은 추상화 일괄 금지는 합의된 결과·구현 위임을 대체할 수 있어 기각한다.
- 영구 검사 의무·재사용 사다리는 레포별 코딩 정책에 맡긴다.
- 매 변경의 승리 의무와 레벨·텔레메트리·커맨드·어댑터는 도입하지 않으며 기본 설치 추천은 보류한다.

**남은 이견은 A다.** 네 “코드 한 곳이면 주석만, 여러 곳이면 backlog” 기준과 “backlog에 두면 복제”라는 판단에는 동의하지 않는다. 위 표의 A는 내 대안이다. C의 4회 파일럿도 새 제안이므로 아직 합의됐다고 기록하면 안 된다.

파일은 수정하지 않았고 비교 실험도 수행하지 않았다.