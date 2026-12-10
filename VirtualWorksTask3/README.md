# Web Traffic & Conversion Funnel Analytics (October 2026)

## Executive Summary
[View Interactive Power BI Dashboard](https://app.powerbi.com/groups/me/reports/2153d9a8-0d96-4dc1-b0dc-7dda74f9da38/8fe7e8d46ae1c7620175?experience=power-bi)

Analyzed **12,480 web sessions** across **6,439 users** and **32,789 page views** (1–31 October 2026) in Power BI to evaluate traffic quality, conversion funnel drop-offs, and device performance. While overall engagement is strong at **76.8%**, overall session conversion sits at **5.2% (651 orders, ₹5,62,632 revenue)** due to two major bottlenecks: a **58.6% drop-off** from Product Page to Cart and a **53.3% drop-off** on Mobile between Payment and Order Confirmation.

---

## Business Problem
The store attracts steady multi-channel traffic—led by **Organic Search (4,692 sessions)** and **Mobile (8,046 sessions)**—but struggles to turn engaged browsing into completed orders. Leadership needed clarity on:
1. Where visitors exit across the 5-step purchase funnel (`Product page → Cart → Checkout → Payment → Order confirmed`).
2. Why mobile traffic generates more than double desktop's sessions yet trails desktop in conversion efficiency (**4.2% vs. 7.6%**).

---

## Methodology
1. **Data Modeling:** Connected `web_sessions.csv` (1-side) to `page_views.csv` (many-side) on `session_id` and created a disconnected `Funnel Steps` sort table to preserve sequential funnel order.
2. **DAX & KPI Engineering:** Built reusable measures for **Users**, **Sessions**, **Page Views**, **Engagement Rate**, **Bounce Rate**, **Purchases**, **Conversion Rate**, **Revenue**, and step-over-step **Funnel Continuation %**.
3. **Diagnostic Segmentation:** Sliced funnel progression and conversion metrics by `device` (`Mobile` vs. `Desktop` vs. `Tablet`), `channel`, and `page_path`.

---

## Dashboard Preview
![Home Page](screenshots/dashboard_homepage.png)
![Executive Overview](screenshots/dashboard_overview.png)
![Mobile vs Desktop Breakdown & Visitor's Journey Drop-off Analysis](screenshots/dashboard_visitors_journey.png)

---

## Data Model Diagram
![Power BI Data Model View](screenshots/data_model.png)

---

## Data Dictionary
| Table | Column | Description |
| :--- | :--- | :--- |
| `web_sessions` | `session_id` | Unique session identifier (Primary Key) |
| `web_sessions` | `user_id` | Unique visitor identifier |
| `web_sessions` | `date` / `start_time` | Session date (1–31 Oct 2026) and start timestamp |
| `web_sessions` | `device` / `browser` | Device category (`mobile`, `desktop`, `tablet`) and browser |
| `web_sessions` | `channel` / `medium` | Acquisition channel (`Organic Search`, `Direct`, `Social`, etc.) and medium |
| `web_sessions` | `landing_page` | First page path visited in the session |
| `web_sessions` | `pages_viewed` | Total pages viewed during the session |
| `web_sessions` | `engagement_time_sec` | Total active time spent in seconds |
| `web_sessions` | `engaged_session` | `Yes` if session lasted ≥10s, viewed 2+ pages, or had a purchase |
| `web_sessions` | `purchased` | `Yes` if the session resulted in a completed order |
| `web_sessions` | `revenue_inr` | Order revenue in INR (`0` if no purchase) |
| `page_views` | `hit_number` | Sequential page view order within a session |
| `page_views` | `page_path` | URL path visited (e.g., `/`, `/cart`, `/checkout`, `/checkout/payment`) |
| `page_views` | `page_type` | Page group (`home`, `product`, `category`, `cart`, `checkout`, `confirmation`, etc.) |
| `page_views` | `seconds_on_page` | Time spent on that individual page view |

---

## Skills & Tools
* **Power BI Desktop:** Star/relational data modeling, custom DAX measures (`CALCULATE`, `DISTINCTCOUNT`, `DIVIDE`, `SWITCH`), Top N filtering, and interactive report design.
* **Web & Funnel Analytics:** GA4-style engagement/bounce definitions, multi-step conversion funnel analysis, and device/channel segmentation.
* **Reporting & Documentation:** Executive report writing (`TrafficAnalyticsReport.pdf`).

---

## Data Storytelling: Results & Business Recommendations

### Key Findings (1–31 October 2026)
* **Traffic & Engagement:** **6,439 users** generated **12,480 sessions** and **32,789 page views**, averaging **103s** per session with a **76.8% engagement rate** (**23.2% bounce rate**).
* **Top Channels & Pages:** **Organic Search (4,692)**, **Direct (2,793)**, and **Social (2,049)** drive 76.4% of all sessions; `/` (home), `/cart`, and `/offers` lead page traffic.
* **Funnel Progression:** **Product page (7,291) → Cart (3,018 | 41.4%) → Checkout (1,696 | 56.2%) → Payment (1,164 | 68.6%) → Order confirmed (651 | 55.9%)**.
* **Mobile vs. Desktop Gap:** Mobile drives **64.5% of traffic (8,046 sessions)** and **₹2,87,299** in revenue, but only **46.7%** of mobile payment sessions (**339 of 726**) complete an order compared to **79.1% on desktop (291 of 368)**.

### Business Recommendations
| Recommendation | The Number Behind It | Expected Effect |
| :--- | :--- | :--- |
| 1. Fix mobile payment drop-off by simplifying payment options and checkout steps. | Only **46.7%** of mobile payment sessions (**339 of 726**) finish an order, vs. **79.1%** on desktop. | More completed mobile orders and higher mobile conversion rate. |
| 2. Improve product pages with clearer pricing, stock info, and a stronger Add to Cart button. | Only **41.4%** of product-page sessions (**3,018 of 7,291**) reach the cart (**4,273** drop off). | More visitors move to cart and checkout, increasing total sales. |
| 3. Add product links and CTAs on the home page, offers page, and blog posts. | **23.2%** of sessions (**2,893 of 12,480**) bounce without engaging, led by `/` (**839**) and Organic Search (**1,180**). | Lower bounce rate and more sessions reaching product pages. |

---

## Repository Structure
```text
├── WebAnalytics.pbix              # Interactive Power BI report & DAX model
├── TrafficAnalyticsReport.pdf     # Written business summary & recommendations
├── web_sessions.csv               # Session-level traffic, device & revenue data
├── page_views.csv                 # Hit-level page navigation data
└── README.md                      # Project documentation
```

---

## Next Steps
1. **Sequential Funnel Validation:** Enforce strict `hit_number` ordering in DAX/Power Query to separate linear journeys from non-linear browsing.
2. **Landing Page & Campaign Drill-Down:** Break down conversion and bounce rates by specific `/product/*` and `/blog/*` URLs to prioritize high-traffic page redesigns.
3. **Dashboard Screenshots:** Add exported Power BI report visuals to this README for quick preview on GitHub.
