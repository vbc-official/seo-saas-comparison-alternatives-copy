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
