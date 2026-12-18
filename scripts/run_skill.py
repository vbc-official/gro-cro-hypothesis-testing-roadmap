#!/usr/bin/env python3
"""Python runner and input validator for gro-cro-hypothesis-testing-roadmap."""

import argparse
import json
import sys
from pathlib import Path
from typing import Any, Dict, List

SKILL_SPEC: Dict[str, Any] = json.loads(r"""{
  "id": "334",
  "slug": "gro-cro-hypothesis-testing-roadmap",
  "title": "Building a Data-Backed Conversion Rate Optimization (CRO) Roadmap",
  "description": "Constructs a prioritized Conversion Rate Optimization (CRO) roadmap using quantitative funnel drop-offs, qualitative user research, ICE/PIE scoring, and sample-size rigor.",
  "category": "Growth, Paid Ads & CRO",
  "language": "en",
  "nd30Compliant": false,
  "inputsRequired": [
    {
      "field": "Page-Level Funnel Analytics",
      "detail": "Monthly unique visitors, bounce rate, and step-by-step conversion rates for key landing, product, pricing, and checkout pages."
    },
    {
      "field": "Qualitative Friction Evidence",
      "detail": "Session recordings, heatmaps, exit-intent surveys, support tickets, or user-testing transcripts."
    },
    {
      "field": "Experimentation Tooling & Constraints",
      "detail": "A/B testing platform, dev capacity per sprint, and maximum acceptable test duration."
    },
    {
      "field": "Revenue & Guardrail Baseline",
      "detail": "Current AOV, Revenue Per Visitor (RPV), refund rate, and core web vitals."
    }
  ],
  "workflowSteps": [
    {
      "stepTitle": "Identify High-Leverage Pages",
      "actions": [
        "Rank pages by Traffic Volume x Conversion Drop-Off x Revenue Proximity (Checkout, Pricing, Product, Top Landing Pages).",
        "Exclude low-traffic pages where reaching statistical significance would take > 6-8 weeks."
      ]
    },
    {
      "stepTitle": "Synthesize Quantitative and Qualitative Insights",
      "actions": [
        "Review 20-30 session recordings and scroll/click heatmaps on the top 2 target pages.",
        "Catalog recurring friction themes: confusion over pricing, missing shipping/return info, form errors, or slow mobile UI."
      ]
    },
    {
      "stepTitle": "Write Formal Test Hypotheses",
      "actions": [
        "Draft each test using the strict format: 'Because we observed [evidence], changing [element] for [segment] will cause [primary metric] to improve by [MDE].'",
        "Define one Primary Success Metric and 1-2 Guardrail Metrics (e.g., RPV, Refund Rate, Page Load Time)."
      ]
    },
    {
      "stepTitle": "Calculate Sample Size and Score Priority",
      "actions": [
        "Compute required sample size per variant (80% power, 95% confidence, realistic 10-20% MDE) and estimated weeks to run.",
        "Score each hypothesis using ICE (Impact, Confidence, Ease) or PXL (research-weighted scoring) to rank the quarterly queue."
      ]
    },
    {
      "stepTitle": "Execute, QA, and Document Learnings",
      "actions": [
        "QA variants across mobile/desktop browsers and verify analytics event firing before 100% launch.",
        "Lock test runtime until pre-calculated sample size is reached; archive results in a searchable experiment log."
      ]
    }
  ],
  "rules": [
    "Hypothesis Format: Because [Data/Research], If we [Change], Then [Metric] will [Direction/Magnitude], Measured by [KPI].",
    "No-Peeking Rule: Do not stop a test early just because p < 0.05 on Day 3; run at least 1-2 full business weeks AND hit target sample size.",
    "Minimum Traffic Gate: Avoid standard frequentist A/B tests on pages with < 1,000 conversions/month unless testing bold redesigns (MDE >= 25%)."
  ],
  "pitfalls": [
    "Peeking at daily p-values and calling false-positive winners prematurely.",
    "Testing micro-changes on low-traffic pages that can never reach statistical significance.",
    "Optimizing micro-conversions (e.g., Add-to-Cart clicks) while ignoring downstream Revenue Per Visitor (RPV)."
  ],
  "checklist": [
    "Research synthesis deck combining analytics drop-offs with qualitative UX findings.",
    "Prioritized 12-week CRO roadmap with ICE/PXL scores and sample-size runtime estimates.",
    "Formal hypothesis brief and QA checklist for the top 3 upcoming experiments.",
    "Standardized experiment results template for post-test archival."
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
