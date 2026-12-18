# Honest, High-Converting Comparison and Alternatives Pages (Viết trang so sánh và giải pháp thay thế SaaS trung thực, chuyển đổi cao)

> **Category / Danh mục:** SEO, Content & Copywriting | **Repository:** `vbc-official/seo-saas-comparison-alternatives-copy` | **License:** MIT

- **EN:** Builds credible '[Brand] vs [Competitor]' and '[Competitor] Alternatives' pages that win bottom-of-funnel organic search and convert evaluators through fair, verifiable trade-off analysis.
- **VI:** **Viết trang so sánh và giải pháp thay thế SaaS trung thực, chuyển đổi cao** - Xây dựng các trang '[Thương hiệu] vs [Đối thủ]' và 'Giải pháp thay thế [Đối thủ]' đáng tin cậy để thắng tìm kiếm cuối phễu và thuyết phục người đánh giá qua phân tích đánh đổi minh bạch.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Honest, High-Converting Comparison and Alternatives Pages** (**Viết trang so sánh và giải pháp thay thế SaaS trung thực, chuyển đổi cao**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Targeting high-intent bottom-of-funnel queries such as '[Competitor] alternative' or '[Product A] vs [Product B]'.
- Replacing biased, chest-thumping comparison tables that buyers immediately distrust.
- Capturing comparison traffic in both Google SERPs and LLM buying recommendations.
- Equipping sales teams with shareable, accurate competitive battlecard pages.

**Sample Prompts (EN / VI):**
- *"Use `seo-saas-comparison-alternatives-copy` to execute Honest, High-Converting Comparison and Alternatives Pages for my current project."*
- *"Áp dụng skill `seo-saas-comparison-alternatives-copy` (Viết trang so sánh và giải pháp thay thế SaaS trung thực, chuyển đổi cao) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Honest, High-Converting Comparison and Alternatives Pages."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Credibility converts skeptics: explicitly state where the competitor is a better fit (for example, enterprise legacy needs or ultra-cheap hobbyist tiers).
- Compare concrete, verifiable facts (pricing models, integration depth, setup time, support SLAs) rather than subjective checkmark grids.
- Structure the page for fast skimming: TL;DR verdict first, then comparison table, then deep-dive workflow differences and switching proof.
- Keep competitor pricing, screenshots, and feature claims dated and re-verified quarterly.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Competitor Profile & Positioning** | Target competitor's pricing tiers, core strengths, known user complaints (from G2/Capterra/Reddit), and ideal customer. |
| **Your Product Differentiators** | Exact workflows, pricing advantages, UX differences, and customer segments where your product clearly wins. |
| **Migration & Switching Proof** | Importer tools, onboarding timeline, and quotes from customers who switched from that competitor. |
| **Target Query & Page Type** | Whether the URL is a 1-v-1 comparison (`A vs B`) or a multi-option roundup (`Top B Alternatives`). |

**Sample JSON Payload (`input.json`):**
```json
{
  "Competitor Profile & Positioning": "<Target competitor's pricing tiers, core strength>",
  "Your Product Differentiators": "<Exact workflows, pricing advantages, UX differen>",
  "Migration & Switching Proof": "<Importer tools, onboarding timeline, and quotes >",
  "Target Query & Page Type": "<Whether the URL is a 1-v-1 comparison (`A vs B`)>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Lead with an Honest TL;DR Verdict
  - Summarize in 3-4 sentences who should choose your product versus who should stick with the competitor.
  - Place a direct primary CTA ('Try Free' or 'Book Migration Demo') alongside a low-friction proof point.

### Step 2: Build a Fact-Checked Comparison Table
  - Include 6-10 decision-critical criteria (pricing model, free tier, key integrations, onboarding time, support SLA, security compliance).
  - Use specific values and text notes instead of all-green-checkmarks vs. all-red-Xs.

### Step 3: Break Down Workflow and TCO Differences
  - Compare the 3-4 day-to-day workflows buyers care about most, showing concrete UI or architectural differences.
  - Include a transparent Total Cost of Ownership (TCO) breakdown exposing hidden add-on fees or seat minimums.

### Step 4: Show Switcher Proof and Migration Path
  - Feature 1-2 named customer quotes or mini-stories explaining why they switched and what changed.
  - Detail the exact step-by-step migration process (CSV import, API sync, white-glove support) and time to value.

### Step 5: Add Verification Date and Compliance Check
  - Add a 'Last verified: [Month Year]' note and confirm zero unsubstantiated disparagement or trademark misuse.
  - Include an FAQ block answering common switcher objections.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Credibility Rule: Explicitly name at least 2 scenarios where the competitor is genuinely the better choice.
- No Fake Checkmarks: Replace subjective boolean grids with factual cells (for example, '$29/seat/mo' vs. '$49/seat/mo, 5-seat min').
- Freshness SLA: Re-verify competitor pricing and feature claims every 90 days.

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Publishing a table where your product has 15 green checks and the competitor has 15 red Xs, destroying buyer trust.
- [!] Using outdated competitor pricing from two years ago, which prompts angry comments and lost credibility.
- [!] Writing generic fluff instead of addressing the real reasons buyers look for an alternative.

### Verification Checklist
- [ ] Complete comparison or alternatives page copy deck with TL;DR verdict, factual table, workflow breakdowns, and FAQ.
- [ ] Verified competitor fact sheet with source URLs and verification date.
- [ ] Switcher customer proof and migration-timeline section.
- [ ] Honesty, trademark-compliance, and dated-claim QA sign-off.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/seo-saas-comparison-alternatives-copy.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\seo-saas-comparison-alternatives-copy` (Windows) or `~/.gemini/config/plugins/seo-saas-comparison-alternatives-copy` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/seo-saas-comparison-alternatives-copy/` into `.agents/skills/seo-saas-comparison-alternatives-copy` or `.claude/skills/seo-saas-comparison-alternatives-copy`.

### Repository Layout / Cấu trúc tệp
```text
seo-saas-comparison-alternatives-copy/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/seo-saas-comparison-alternatives-copy/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
