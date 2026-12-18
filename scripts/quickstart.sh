#!/usr/bin/env bash
set -euo pipefail

SKILL_ID="314"
SKILL_SLUG="seo-saas-comparison-alternatives-copy"
REPO_URL="https://github.com/vbc-official/seo-saas-comparison-alternatives-copy.git"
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
  printf '  - %s: %s\n' "Competitor Profile & Positioning" "Target competitor's pricing tiers, core strengths, known user complaints (from G2/Capterra/Reddit), and ideal customer."
  printf '  - %s: %s\n' "Your Product Differentiators" "Exact workflows, pricing advantages, UX differences, and customer segments where your product clearly wins."
  printf '  - %s: %s\n' "Migration & Switching Proof" "Importer tools, onboarding timeline, and quotes from customers who switched from that competitor."
  printf '  - %s: %s\n' "Target Query & Page Type" "Whether the URL is a 1-v-1 comparison (`A vs B`) or a multi-option roundup (`Top B Alternatives`)."
}

show_checklist() {
  printf 'Verification checklist for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. [ ] Complete comparison or alternatives page copy deck with TL;DR verdict, factual table, workflow breakdowns, and FAQ."
  printf '%s\n' "2. [ ] Verified competitor fact sheet with source URLs and verification date."
  printf '%s\n' "3. [ ] Switcher customer proof and migration-timeline section."
  printf '%s\n' "4. [ ] Honesty, trademark-compliance, and dated-claim QA sign-off."
}

MODE="${1:---info}"
case "${MODE}" in
  --help|-h) show_help ;;
  --info) show_info ;;
  --inputs) show_inputs ;;
  --checklist) show_checklist ;;
  --playbook)
    printf 'Workflow Playbook for %s:\n' "${SKILL_SLUG}"
  printf '%s\n' "1. Lead with an Honest TL;DR Verdict"
  printf '   - %s\n' "Summarize in 3-4 sentences who should choose your product versus who should stick with the competitor."
  printf '   - %s\n' "Place a direct primary CTA ('Try Free' or 'Book Migration Demo') alongside a low-friction proof point."
  printf '%s\n' "2. Build a Fact-Checked Comparison Table"
  printf '   - %s\n' "Include 6-10 decision-critical criteria (pricing model, free tier, key integrations, onboarding time, support SLA, security compliance)."
  printf '   - %s\n' "Use specific values and text notes instead of all-green-checkmarks vs. all-red-Xs."
  printf '%s\n' "3. Break Down Workflow and TCO Differences"
  printf '   - %s\n' "Compare the 3-4 day-to-day workflows buyers care about most, showing concrete UI or architectural differences."
  printf '   - %s\n' "Include a transparent Total Cost of Ownership (TCO) breakdown exposing hidden add-on fees or seat minimums."
  printf '%s\n' "4. Show Switcher Proof and Migration Path"
  printf '   - %s\n' "Feature 1-2 named customer quotes or mini-stories explaining why they switched and what changed."
  printf '   - %s\n' "Detail the exact step-by-step migration process (CSV import, API sync, white-glove support) and time to value."
  printf '%s\n' "5. Add Verification Date and Compliance Check"
  printf '   - %s\n' "Add a 'Last verified: [Month Year]' note and confirm zero unsubstantiated disparagement or trademark misuse."
  printf '   - %s\n' "Include an FAQ block answering common switcher objections."
    printf '\nRules & Guardrails:\n'
  printf '  * %s\n' "Credibility Rule: Explicitly name at least 2 scenarios where the competitor is genuinely the better choice."
  printf '  * %s\n' "No Fake Checkmarks: Replace subjective boolean grids with factual cells (for example, '$29/seat/mo' vs. '$49/seat/mo, 5-seat min')."
  printf '  * %s\n' "Freshness SLA: Re-verify competitor pricing and feature claims every 90 days."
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
