# 중소기업 사내규정 RAG 데모 (로컬 · 비용 0)

공개 저장소: https://github.com/jeonghoheo/sme-rag-demo

한국어 사내 규정 12건을 근거로 질문에 답하고 **문서 번호(`[#N]`)를 인용**하는 최소 RAG 데모다.
문서는 가상 회사 규정이라 실제 개인정보가 없다. 외부 API 키·계정·호스팅 비용이 없고,
모델은 로컬 Qwen3.5-4B GGUF를 Ame가 띄운다.

## 실측 결과

`ame eval-ask --cases eval/ask.json` → **12/12 통과** (2026-12-04, Qwen3.5-4B Q4_K_M).
10개는 근거 토큰이 포함된 답변, 2개는 근거가 없으면 거부하는 케이스다.

## 실행

```bash
# ame가 PATH에 있어야 한다. 없으면 AME_BIN=/path/to/ame bash demo.sh
bash demo.sh
```

검증만 다시 돌리려면:

```bash
node scripts/build-eval.mjs
ame eval-ask --cases eval/ask.json
```

## 파일

- `docs/` — 가상 회사 규정 12건 (실제 개인정보 없음)
- `scripts/questions.json` — 질문 12개(정답 10 + 거부 2)와 기대 토큰
- `scripts/build-eval.mjs` — 문서·질문 → `eval/ask.json` 생성
- `eval/ask.json` — Ame eval-ask 입력
- `.ame-data/` — 로컬 인덱스, gitignored
- `sales/` — 공개 저장소에 포함하지 않는다(로컬 비공개)

## 제안서에 쓸 링크 문구

"사내 규정 12건으로 질문 12개를 돌려 답변과 출처 인용을 검증한 로컬 RAG 데모입니다.
코드와 12/12 실측 결과는 https://github.com/jeonghoheo/sme-rag-demo 에 있습니다."

가격 사다리 (2026-12 기준):

1. **5,000원 — 소스코드 1파일 검토 의견서** (진입 상품, 크몽 임시저장 상태이며 아직 제출 전)
2. **90만원 — 사내규정 RAG 진단** (현재 비공개 보류)
3. 300~500만원 PoC → 800만원 파일럿 → 월 30~50만원 유지보수

1단계 상품 문구와 영업 스크립트는 공개 저장소에 두지 않고 비공개 로컬 문서로 관리한다.

## 한계 (미확인/주의)

- 4B 로컬 모델이라 긴 문서·표·스캔 PDF는 별도 전처리가 필요하다.
- 실제 고객 문서에는 개인정보가 있으므로 로컬/사내 환경에서만 적재한다.
- 운영 환경에는 권한별 검색 필터, 접근 로그, 백업이 추가로 필요하다.