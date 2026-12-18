# Building a Data-Backed Conversion Rate Optimization (CRO) Roadmap (Xây dựng lộ trình tối ưu tỷ lệ chuyển đổi (CRO) dựa trên dữ liệu)

> **Category / Danh mục:** Growth, Paid Ads & CRO | **Repository:** `vbc-official/gro-cro-hypothesis-testing-roadmap` | **License:** MIT

- **EN:** Constructs a prioritized Conversion Rate Optimization (CRO) roadmap using quantitative funnel drop-offs, qualitative user research, ICE/PIE scoring, and sample-size rigor.
- **VI:** **Xây dựng lộ trình tối ưu tỷ lệ chuyển đổi (CRO) dựa trên dữ liệu** - Thiết lập lộ trình thử nghiệm CRO có thứ tự ưu tiên từ điểm rớt phễu định lượng, nghiên cứu người dùng định tính, chấm điểm ICE/PIE và tính toán cỡ mẫu thống kê chuẩn xác.

---

## 1. Overview & Core Capabilities / Tổng quan & Chức năng

This bilingual SEO skill equips AI agents and practitioners with a complete, repeatable execution workflow for **Building a Data-Backed Conversion Rate Optimization (CRO) Roadmap** (**Xây dựng lộ trình tối ưu tỷ lệ chuyển đổi (CRO) dựa trên dữ liệu**):
1. **Input Schema Enforcement / Kiểm tra đầu vào:** Validates 4 required input fields before execution begins.
2. **Structured 5-Step Workflow / Quy trình 5 bước chuẩn:** Guides execution from discovery and standards checks through final deliverable generation.
3. **Guardrails & Quality Gate / Kiểm soát chất lượng:** Enforces domain rules, highlights common failure modes, and provides a 4-item verification checklist.

## 2. When to Use & Sample Prompts / Khi nào sử dụng & Câu lệnh mẫu

- Teams run random A/B tests (button colors, minor copy tweaks) that yield flat or inconclusive results.
- Traffic is high enough for experimentation, but there is no structured backlog linking research to tests.
- Stakeholders need realistic timelines and statistical power estimates before committing engineering sprints.

**Sample Prompts (EN / VI):**
- *"Use `gro-cro-hypothesis-testing-roadmap` to execute Building a Data-Backed Conversion Rate Optimization (CRO) Roadmap for my current project."*
- *"Áp dụng skill `gro-cro-hypothesis-testing-roadmap` (Xây dựng lộ trình tối ưu tỷ lệ chuyển đổi (CRO) dựa trên dữ liệu) cho dự án hiện tại và xuất checklist nghiệm thu."*
- *"Generate the required input template and verification checklist for Building a Data-Backed Conversion Rate Optimization (CRO) Roadmap."*

## 3. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn

- Every A/B test must stem from observed user friction, never subjective executive preference.
- Never launch an A/B test without pre-calculating Minimum Detectable Effect (MDE) and required runtime.
- Focus on high-impact levers: value proposition clarity, offer/pricing framing, friction removal, and trust proof.

## 4. Required Inputs / Dữ liệu đầu vào

| Input Field | Requirement & Format |
| :--- | :--- |
| **Page-Level Funnel Analytics** | Monthly unique visitors, bounce rate, and step-by-step conversion rates for key landing, product, pricing, and checkout pages. |
| **Qualitative Friction Evidence** | Session recordings, heatmaps, exit-intent surveys, support tickets, or user-testing transcripts. |
| **Experimentation Tooling & Constraints** | A/B testing platform, dev capacity per sprint, and maximum acceptable test duration. |
| **Revenue & Guardrail Baseline** | Current AOV, Revenue Per Visitor (RPV), refund rate, and core web vitals. |

**Sample JSON Payload (`input.json`):**
```json
{
  "Page-Level Funnel Analytics": "<Monthly unique visitors, bounce rate, and step-b>",
  "Qualitative Friction Evidence": "<Session recordings, heatmaps, exit-intent survey>",
  "Experimentation Tooling & Constraints": "<A/B testing platform, dev capacity per sprint, a>",
  "Revenue & Guardrail Baseline": "<Current AOV, Revenue Per Visitor (RPV), refund r>"
}
```

## 5. Step-by-Step Workflow / Quy trình thực hiện từng bước

### Step 1: Identify High-Leverage Pages
  - Rank pages by Traffic Volume x Conversion Drop-Off x Revenue Proximity (Checkout, Pricing, Product, Top Landing Pages).
  - Exclude low-traffic pages where reaching statistical significance would take > 6-8 weeks.

### Step 2: Synthesize Quantitative and Qualitative Insights
  - Review 20-30 session recordings and scroll/click heatmaps on the top 2 target pages.
  - Catalog recurring friction themes: confusion over pricing, missing shipping/return info, form errors, or slow mobile UI.

### Step 3: Write Formal Test Hypotheses
  - Draft each test using the strict format: 'Because we observed [evidence], changing [element] for [segment] will cause [primary metric] to improve by [MDE].'
  - Define one Primary Success Metric and 1-2 Guardrail Metrics (e.g., RPV, Refund Rate, Page Load Time).

### Step 4: Calculate Sample Size and Score Priority
  - Compute required sample size per variant (80% power, 95% confidence, realistic 10-20% MDE) and estimated weeks to run.
  - Score each hypothesis using ICE (Impact, Confidence, Ease) or PXL (research-weighted scoring) to rank the quarterly queue.

### Step 5: Execute, QA, and Document Learnings
  - QA variants across mobile/desktop browsers and verify analytics event firing before 100% launch.
  - Lock test runtime until pre-calculated sample size is reached; archive results in a searchable experiment log.

## 6. Rules, Formulas & Guardrails / Quy tắc & Định mức kiểm soát

- Hypothesis Format: Because [Data/Research], If we [Change], Then [Metric] will [Direction/Magnitude], Measured by [KPI].
- No-Peeking Rule: Do not stop a test early just because p < 0.05 on Day 3; run at least 1-2 full business weeks AND hit target sample size.
- Minimum Traffic Gate: Avoid standard frequentist A/B tests on pages with < 1,000 conversions/month unless testing bold redesigns (MDE >= 25%).

## 7. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu

### Common Pitfalls to Avoid
- [!] Peeking at daily p-values and calling false-positive winners prematurely.
- [!] Testing micro-changes on low-traffic pages that can never reach statistical significance.
- [!] Optimizing micro-conversions (e.g., Add-to-Cart clicks) while ignoring downstream Revenue Per Visitor (RPV).

### Verification Checklist
- [ ] Research synthesis deck combining analytics drop-offs with qualitative UX findings.
- [ ] Prioritized 12-week CRO roadmap with ICE/PXL scores and sample-size runtime estimates.
- [ ] Formal hypothesis brief and QA checklist for the top 3 upcoming experiments.
- [ ] Standardized experiment results template for post-test archival.

## 8. Installation & Repository Layout / Hướng dẫn Cài đặt & Cấu trúc Kho

### Quick Install / Cài đặt nhanh
```bash
git clone https://github.com/vbc-official/gro-cro-hypothesis-testing-roadmap.git
```

- **Antigravity Plugin:** Copy this repository into `%USERPROFILE%\.gemini\config\plugins\gro-cro-hypothesis-testing-roadmap` (Windows) or `~/.gemini/config/plugins/gro-cro-hypothesis-testing-roadmap` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** Copy `skills/gro-cro-hypothesis-testing-roadmap/` into `.agents/skills/gro-cro-hypothesis-testing-roadmap` or `.claude/skills/gro-cro-hypothesis-testing-roadmap`.

### Repository Layout / Cấu trúc tệp
```text
gro-cro-hypothesis-testing-roadmap/
├── SKILL.md                              # Bilingual EN/VI agent instruction specification
├── skills/gro-cro-hypothesis-testing-roadmap/SKILL.md         # Plugin-compatible skill path
├── plugin.json                           # Antigravity plugin manifest
├── README.md                             # Bilingual EN/VI user & SEO guide
└── assets/icon.svg
```

## License / Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
