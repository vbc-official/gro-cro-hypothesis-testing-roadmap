#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="334"
SKILL_SLUG="gro-cro-hypothesis-testing-roadmap"
REPO_URL="https://github.com/vbc-official/gro-cro-hypothesis-testing-roadmap.git"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

show_help() {
  cat <<EOF
Usage: bash scripts/quickstart.sh [--info | --inputs | --checklist | --template FILE | --validate FILE | --install DIR]
Skill: [${SKILL_ID}] ${SKILL_SLUG}
EOF
}

show_info() {
  printf 'Skill ID: %s\n' "${SKILL_ID}"
  printf 'Slug:     %s\n' "${SKILL_SLUG}"
  printf 'Repo:     %s\n' "${REPO_URL}"
}

show_inputs() {
  printf 'Required inputs for %s:\n' "${SKILL_SLUG}"
  printf '  - %s: %s\n' "Page-Level Funnel Analytics" "Monthly unique visitors, bounce rate, and step-by-step conversion rates for key landing, product, pricing, and checkout pages."
  printf '  - %s: %s\n' "Qualitative Friction Evidence" "Session recordings, heatmaps, exit-intent surveys, support tickets, or user-testing transcripts."
  printf '  - %s: %s\n' "Experimentation Tooling & Constraints" "A/B testing platform, dev capacity per sprint, and maximum acceptable test duration."
  printf '  - %s: %s\n' "Revenue & Guardrail Baseline" "Current AOV, Revenue Per Visitor (RPV), refund rate, and core web vitals."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Research synthesis deck combining analytics drop-offs with qualitative UX findings."
  printf '%s\n' "2. [ ] Prioritized 12-week CRO roadmap with ICE/PXL scores and sample-size runtime estimates."
  printf '%s\n' "3. [ ] Formal hypothesis brief and QA checklist for the top 3 upcoming experiments."
  printf '%s\n' "4. [ ] Standardized experiment results template for post-test archival."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Identify High-Leverage Pages"
  printf '   - %s\n' "Rank pages by Traffic Volume x Conversion Drop-Off x Revenue Proximity (Checkout, Pricing, Product, Top Landing Pages)."
  printf '   - %s\n' "Exclude low-traffic pages where reaching statistical significance would take > 6-8 weeks."
  printf '%s\n' "2. Synthesize Quantitative and Qualitative Insights"
  printf '   - %s\n' "Review 20-30 session recordings and scroll/click heatmaps on the top 2 target pages."
  printf '   - %s\n' "Catalog recurring friction themes: confusion over pricing, missing shipping/return info, form errors, or slow mobile UI."
  printf '%s\n' "3. Write Formal Test Hypotheses"
  printf '   - %s\n' "Draft each test using the strict format: 'Because we observed [evidence], changing [element] for [segment] will cause [primary metric] to improve by [MDE].'"
  printf '   - %s\n' "Define one Primary Success Metric and 1-2 Guardrail Metrics (e.g., RPV, Refund Rate, Page Load Time)."
  printf '%s\n' "4. Calculate Sample Size and Score Priority"
  printf '   - %s\n' "Compute required sample size per variant (80% power, 95% confidence, realistic 10-20% MDE) and estimated weeks to run."
  printf '   - %s\n' "Score each hypothesis using ICE (Impact, Confidence, Ease) or PXL (research-weighted scoring) to rank the quarterly queue."
  printf '%s\n' "5. Execute, QA, and Document Learnings"
  printf '   - %s\n' "QA variants across mobile/desktop browsers and verify analytics event firing before 100% launch."
  printf '   - %s\n' "Lock test runtime until pre-calculated sample size is reached; archive results in a searchable experiment log."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Hypothesis Format: Because [Data/Research], If we [Change], Then [Metric] will [Direction/Magnitude], Measured by [KPI]."
  printf '  * %s\n' "No-Peeking Rule: Do not stop a test early just because p < 0.05 on Day 3; run at least 1-2 full business weeks AND hit target sample size."
  printf '  * %s\n' "Minimum Traffic Gate: Avoid standard frequentist A/B tests on pages with < 1,000 conversions/month unless testing bold redesigns (MDE >= 25%)."
    ;;
  --template)
    OUT_FILE="${2:-input-template.json}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --template "${OUT_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --template "${OUT_FILE}"; fi
    ;;
  --validate)
    IN_FILE="${2:?Missing input JSON file path}"
    if command -v python >/dev/null 2>&1; then python "${SCRIPT_DIR}/run_skill.py" --validate "${IN_FILE}"; else node "${SCRIPT_DIR}/validate_skill.js" --validate "${IN_FILE}"; fi
    ;;
  --install)
    TARGET_DIR="${2:-.agents/skills/${SKILL_SLUG}}"
    git clone "${REPO_URL}" "${TARGET_DIR}"
    ;;
  *)
    show_help
    exit 1
    ;;
esac
