---
name: gro-cro-hypothesis-testing-roadmap
description: >-
  Use when: Teams run random A/B tests (button colors, minor copy tweaks) that yield flat or inconclusive results. Constructs a prioritized Conversion Rate Optimization (CRO) roadmap using quantitative funnel drop-offs, qualitative user research, ICE/PIE scoring, and sample-size rigor. Produces: Research synthesis deck combining analytics drop-offs with qualitative UX findings. | Kích hoạt khi cần: Xây dựng lộ trình tối ưu tỷ lệ chuyển đổi (CRO) dựa trên dữ liệu - Thiết lập lộ trình thử nghiệm CRO có thứ tự ưu tiên từ điểm rớt phễu định lượng, nghiên cứu người dùng định tính, chấm điểm ICE/PIE và tính toán cỡ mẫu thống kê chuẩn xác..
---

# Building a Data-Backed Conversion Rate Optimization (CRO) Roadmap (Xây dựng lộ trình tối ưu tỷ lệ chuyển đổi (CRO) dựa trên dữ liệu)

> **Language Rule / Quy tắc ngôn ngữ:** Respond in the user's language (English or Vietnamese) or bilingually when requested.
> **Category / Danh mục:** Growth, Paid Ads & CRO | **Repository:** `vbc-official/gro-cro-hypothesis-testing-roadmap`
> **VI Summary:** Thiết lập lộ trình thử nghiệm CRO có thứ tự ưu tiên từ điểm rớt phễu định lượng, nghiên cứu người dùng định tính, chấm điểm ICE/PIE và tính toán cỡ mẫu thống kê chuẩn xác.

## 1. When to Use / Khi nào kích hoạt
- Teams run random A/B tests (button colors, minor copy tweaks) that yield flat or inconclusive results.
- Traffic is high enough for experimentation, but there is no structured backlog linking research to tests.
- Stakeholders need realistic timelines and statistical power estimates before committing engineering sprints.

## 2. Core Principles & Standards / Nguyên tắc & Tiêu chuẩn
- Every A/B test must stem from observed user friction, never subjective executive preference.
- Never launch an A/B test without pre-calculating Minimum Detectable Effect (MDE) and required runtime.
- Focus on high-impact levers: value proposition clarity, offer/pricing framing, friction removal, and trust proof.

## 3. Required Inputs / Dữ liệu đầu vào
| Input Field | Requirement & Format |
| :--- | :--- |
| **Page-Level Funnel Analytics** | Monthly unique visitors, bounce rate, and step-by-step conversion rates for key landing, product, pricing, and checkout pages. |
| **Qualitative Friction Evidence** | Session recordings, heatmaps, exit-intent surveys, support tickets, or user-testing transcripts. |
| **Experimentation Tooling & Constraints** | A/B testing platform, dev capacity per sprint, and maximum acceptable test duration. |
| **Revenue & Guardrail Baseline** | Current AOV, Revenue Per Visitor (RPV), refund rate, and core web vitals. |

## 4. Step-by-Step Workflow / Quy trình thực hiện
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

## 5. Rules, Formulas & Guardrails / Quy tắc kiểm soát
- Hypothesis Format: Because [Data/Research], If we [Change], Then [Metric] will [Direction/Magnitude], Measured by [KPI].
- No-Peeking Rule: Do not stop a test early just because p < 0.05 on Day 3; run at least 1-2 full business weeks AND hit target sample size.
- Minimum Traffic Gate: Avoid standard frequentist A/B tests on pages with < 1,000 conversions/month unless testing bold redesigns (MDE >= 25%).

## 6. Common Pitfalls & Verification Checklist / Lỗi thường gặp & Checklist nghiệm thu
### Common Pitfalls to Avoid
- [!] Peeking at daily p-values and calling false-positive winners prematurely.
- [!] Testing micro-changes on low-traffic pages that can never reach statistical significance.
- [!] Optimizing micro-conversions (e.g., Add-to-Cart clicks) while ignoring downstream Revenue Per Visitor (RPV).

### Verification Checklist
- [ ] Research synthesis deck combining analytics drop-offs with qualitative UX findings.
- [ ] Prioritized 12-week CRO roadmap with ICE/PXL scores and sample-size runtime estimates.
- [ ] Formal hypothesis brief and QA checklist for the top 3 upcoming experiments.
- [ ] Standardized experiment results template for post-test archival.
