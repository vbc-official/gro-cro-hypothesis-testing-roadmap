import fs from "node:fs";
import path from "node:path";

export interface SkillInputSpec {
  field: string;
  detail: string;
}

export interface WorkflowStepSpec {
  stepTitle: string;
  actions: string[];
}

export interface SkillSpecification {
  id: string;
  slug: string;
  title: string;
  description: string;
  category: string;
  language: string;
  inputsRequired: SkillInputSpec[];
  workflowSteps: WorkflowStepSpec[];
  rules: string[];
  pitfalls: string[];
  checklist: string[];
}

export interface ValidationSummary {
  slug: string;
  ready: boolean;
  readinessPercent: number;
  presentFields: string[];
  missingFields: string[];
}

export const SKILL_SPEC: SkillSpecification = {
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
};

export function createInputTemplate(): Record<string, string> {
  const template: Record<string, string> = {};
  for (const item of SKILL_SPEC.inputsRequired) {
    template[item.field] = "";
  }
  return template;
}

export function validateSkillInput(payload: Record<string, unknown>): ValidationSummary {
  const presentFields: string[] = [];
  const missingFields: string[] = [];
  for (const item of SKILL_SPEC.inputsRequired) {
    const raw = payload[item.field];
    const hasValue = raw !== undefined && raw !== null && String(raw).trim().length > 0;
    if (hasValue) presentFields.push(item.field);
    else missingFields.push(item.field);
  }
  const total = SKILL_SPEC.inputsRequired.length;
  const readinessPercent = total > 0 ? Math.round((presentFields.length / total) * 1000) / 10 : 100;
  return { slug: SKILL_SPEC.slug, ready: missingFields.length === 0, readinessPercent, presentFields, missingFields };
}

function runCli(): void {
  const args = process.argv.slice(2);
  if (args.includes("--checklist")) {
    console.log(SKILL_SPEC.checklist.map((item, idx) => `${idx + 1}. [ ] ${item}`).join("\n"));
    return;
  }
  const tplIdx = args.indexOf("--template");
  if (tplIdx !== -1 && args[tplIdx + 1]) {
    const outPath = path.resolve(args[tplIdx + 1]);
    fs.writeFileSync(outPath, JSON.stringify(createInputTemplate(), null, 2) + "\n", "utf8");
    console.log("Wrote template:", outPath);
    return;
  }
  const valIdx = args.indexOf("--validate");
  if (valIdx !== -1 && args[valIdx + 1]) {
    const parsed = JSON.parse(fs.readFileSync(path.resolve(args[valIdx + 1]), "utf8")) as Record<string, unknown>;
    const result = validateSkillInput(parsed);
    console.log(JSON.stringify(result, null, 2));
    if (!result.ready) process.exitCode = 2;
    return;
  }
  console.log(JSON.stringify({
    id: SKILL_SPEC.id,
    slug: SKILL_SPEC.slug,
    title: SKILL_SPEC.title,
    category: SKILL_SPEC.category,
    inputs: SKILL_SPEC.inputsRequired.map((x) => x.field),
  }, null, 2));
}

if (process.argv[1] && process.argv[1].endsWith("skill_runner.ts")) {
  runCli();
}
