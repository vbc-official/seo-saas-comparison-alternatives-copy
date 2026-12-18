#!/usr/bin/env python3
"""Python runner and input validator for seo-saas-comparison-alternatives-copy."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "314",
  "slug": "seo-saas-comparison-alternatives-copy",
  "title": "Honest, High-Converting Comparison and Alternatives Pages",
  "description": "Builds credible '[Brand] vs [Competitor]' and '[Competitor] Alternatives' pages that win bottom-of-funnel organic search and convert evaluators through fair, verifiable trade-off analysis.",
  "category": "SEO, Content & Copywriting",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Competitor Profile & Positioning",
      "detail": "Target competitor's pricing tiers, core strengths, known user complaints (from G2/Capterra/Reddit), and ideal customer."
    },
    {
      "field": "Your Product Differentiators",
      "detail": "Exact workflows, pricing advantages, UX differences, and customer segments where your product clearly wins."
    },
    {
      "field": "Migration & Switching Proof",
      "detail": "Importer tools, onboarding timeline, and quotes from customers who switched from that competitor."
    },
    {
      "field": "Target Query & Page Type",
      "detail": "Whether the URL is a 1-v-1 comparison (`A vs B`) or a multi-option roundup (`Top B Alternatives`)."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Lead with an Honest TL;DR Verdict",
      "actions": [
        "Summarize in 3-4 sentences who should choose your product versus who should stick with the competitor.",
        "Place a direct primary CTA ('Try Free' or 'Book Migration Demo') alongside a low-friction proof point."
      ]
    },
    {
      "stepTitle": "Build a Fact-Checked Comparison Table",
      "actions": [
        "Include 6-10 decision-critical criteria (pricing model, free tier, key integrations, onboarding time, support SLA, security compliance).",
        "Use specific values and text notes instead of all-green-checkmarks vs. all-red-Xs."
      ]
    },
    {
      "stepTitle": "Break Down Workflow and TCO Differences",
      "actions": [
        "Compare the 3-4 day-to-day workflows buyers care about most, showing concrete UI or architectural differences.",
        "Include a transparent Total Cost of Ownership (TCO) breakdown exposing hidden add-on fees or seat minimums."
      ]
    },
    {
      "stepTitle": "Show Switcher Proof and Migration Path",
      "actions": [
        "Feature 1-2 named customer quotes or mini-stories explaining why they switched and what changed.",
        "Detail the exact step-by-step migration process (CSV import, API sync, white-glove support) and time to value."
      ]
    },
    {
      "stepTitle": "Add Verification Date and Compliance Check",
      "actions": [
        "Add a 'Last verified: [Month Year]' note and confirm zero unsubstantiated disparagement or trademark misuse.",
        "Include an FAQ block answering common switcher objections."
      ]
    }
  ],
  "rules": [
    "Credibility Rule: Explicitly name at least 2 scenarios where the competitor is genuinely the better choice.",
    "No Fake Checkmarks: Replace subjective boolean grids with factual cells (for example, '$29/seat/mo' vs. '$49/seat/mo, 5-seat min').",
    "Freshness SLA: Re-verify competitor pricing and feature claims every 90 days."
  ],
  "pitfalls": [
    "Publishing a table where your product has 15 green checks and the competitor has 15 red Xs, destroying buyer trust.",
    "Using outdated competitor pricing from two years ago, which prompts angry comments and lost credibility.",
    "Writing generic fluff instead of addressing the real reasons buyers look for an alternative."
  ],
  "checklist": [
    "Complete comparison or alternatives page copy deck with TL;DR verdict, factual table, workflow breakdowns, and FAQ.",
    "Verified competitor fact sheet with source URLs and verification date.",
    "Switcher customer proof and migration-timeline section.",
    "Honesty, trademark-compliance, and dated-claim QA sign-off."
  ]
}""")


def build_template() -> Dict[str, str]:
    """Create starter JSON keyed by every required field."""
    return {item["field"]: "" for item in SKILL_SPEC["inputsRequired"]}


def validate_payload(payload: Dict[str, Any]) -> Dict[str, Any]:
    """Validate input JSON against required fields."""
    missing: List[str] = []
    present: List[str] = []
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        val = payload.get(field)
        if val is None or (isinstance(val, str) and not val.strip()):
            missing.append(field)
        else:
            present.append(field)
    total = len(SKILL_SPEC["inputsRequired"])
    score = round((len(present) / total) * 100, 1) if total else 100.0
    return {
        "skill": SKILL_SPEC["slug"],
        "ready": len(missing) == 0,
        "readinessPercent": score,
        "presentFields": present,
        "missingFields": missing,
    }


def render_runbook(payload: Dict[str, Any]) -> str:
    """Render structured Markdown runbook from supplied inputs."""
    lines = [
        f"# Runbook: [{SKILL_SPEC['id']}] {SKILL_SPEC['title']}",
        f"- Category: {SKILL_SPEC['category']}",
        "",
        "## Provided Inputs",
    ]
    for item in SKILL_SPEC["inputsRequired"]:
        field = item["field"]
        lines.append(f"- **{field}**: {payload.get(field, '<missing>')}")
    lines.append("")
    lines.append("## Workflow Steps")
    for idx, step in enumerate(SKILL_SPEC["workflowSteps"], start=1):
        lines.append(f"{idx}. **{step['stepTitle']}**")
        for act in step["actions"]:
            lines.append(f"   - {act}")
    lines.append("")
    lines.append("## Checklist")
    for chk in SKILL_SPEC["checklist"]:
        lines.append(f"- [ ] {chk}")
    return "\n".join(lines)


def main() -> int:
    parser = argparse.ArgumentParser(description=f"Runner for {SKILL_SPEC['slug']}")
    parser.add_argument("--info", action="store_true")
    parser.add_argument("--checklist", action="store_true")
    parser.add_argument("--template", metavar="FILE")
    parser.add_argument("--validate", metavar="FILE")
    parser.add_argument("--runbook", metavar="FILE")
    args = parser.parse_args()

    if args.template:
        out_path = Path(args.template)
        out_path.write_text(json.dumps(build_template(), indent=2, ensure_ascii=False) + "\n", encoding="utf-8")
        print(f"Wrote starter input template to {out_path}")
        return 0
    if args.validate:
        data = json.loads(Path(args.validate).read_text(encoding="utf-8"))
        report = validate_payload(data)
        print(json.dumps(report, indent=2, ensure_ascii=False))
        return 0 if report["ready"] else 2
    if args.runbook:
        data = json.loads(Path(args.runbook).read_text(encoding="utf-8"))
        print(render_runbook(data))
        return 0
    if args.checklist:
        for idx, chk in enumerate(SKILL_SPEC["checklist"], start=1):
            print(f"{idx}. [ ] {chk}")
        return 0

    print(json.dumps({
        "id": SKILL_SPEC["id"],
        "slug": SKILL_SPEC["slug"],
        "title": SKILL_SPEC["title"],
        "category": SKILL_SPEC["category"],
        "requiredInputCount": len(SKILL_SPEC["inputsRequired"]),
        "workflowStepCount": len(SKILL_SPEC["workflowSteps"]),
    }, indent=2, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
