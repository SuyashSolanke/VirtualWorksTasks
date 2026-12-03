# Where Are Digital Payments Growing and Stalling Across India?
### PhonePe Pulse: District-Level Digital Payments Growth Dashboard (Power BI)

| | |
|---|---|
| **Dataset** | [PhonePe Pulse open data (GitHub)](https://github.com/PhonePe/pulse), using the `data/map/transaction/hover` folder |
| **Live report** | [Power BI Service report](https://app.powerbi.com/groups/me/reports/ba19a192-266f-4b72-ad58-c589055318eb/02b5edfb290061a4a217?experience=power-bi) *(private: opens only for users with access to my workspace; see the screenshots below)* |

![Home page](images/01-home.png)

---

## 1. Executive Summary

This project is an interactive Power BI dashboard that shows where digital payment adoption is growing fastest and where it is lagging across Indian states and districts. It uses open data from PhonePe Pulse (2018 to [2026-Q3]) and covers about **477.8 billion transactions worth ₹632.4 trillion**, with an average ticket size of about **₹1.3K**.

The dashboard has 5 pages: Home, Overview, Growth, District Detail and District Profile. A decision-maker can start at the national trend, find the fastest- and slowest-growing districts, and then drill into any single district.

**Key takeaway:** Year-over-year growth is very uneven. The fastest growth is in small districts in the North-East and Jammu & Kashmir (for example Shi Yomi at 73.2% and Dibang Valley at 67.2%). Large urban districts such as Chennai and Central (Delhi) grow more slowly, at about 30.6%, which is below the national rate of 38.4%.

---

## 2. Business Problem

A fintech or payments product team has limited budget for merchant onboarding, marketing and partnerships. It needs to know:

> **Where is digital payment adoption growing, where is it stalling, and where should we focus next?**

State-level averages hide a lot of variation. This project answers the question at **district level**, so the team can see which districts grow faster than the national average, which fall behind, and how each district's trend looks over time.

---

## 3. Methodology

**Data source:** [PhonePe Pulse](https://github.com/PhonePe/pulse) open data (`data/map/transaction/hover`), which has transaction count and amount by state, district, year and quarter.

**Steps**
1. **Extract:** loaded the folder of JSON files into Power BI with *Get Data → Folder*.
2. **Transform (Power Query):** parsed each file with `Json.Document`, expanded the nested lists and records, and took state, year and quarter from the folder and file names. Cleaned state names and set data types.
3. **Model:** built a Date table from the quarter start date, marked it as a date table, and connected it to the fact table with a one-to-many relationship. Added `YearQuarter` and a numeric sort column for a correct chronological axis.
4. **Measures (DAX):**
   - Total Amount, Total Transactions, Avg Ticket Size (`DIVIDE`)
   - Amount LY and YoY % (`CALCULATE` + `SAMEPERIODLASTYEAR`)
   - National YoY (`REMOVEFILTERS`)
   - Growth Status: a district is "Growing" if its YoY % is above the national YoY %, otherwise "Stalling"
5. **Visualize:** KPI cards, a trend line, a filled map, Top 10 / Bottom 10 ranked bars with conditional colours, a detail table, slicers, navigation buttons and a drill-through page.
6. **Publish:** published to Power BI Service.

**Sample DAX measures**

The fact table is named `state` (columns `amount`, `count`, `district`, `quarterstart`) and `date` is the Date table.

```dax
-- Base measures
Total Amount = SUM(state[amount])
Total Transactions = SUM(state[count])
Avg Ticket Size = DIVIDE([Total Amount], [Total Transactions])

-- Year-over-year growth
Amount LY = CALCULATE([Total Amount], SAMEPERIODLASTYEAR('date'[Date]))
YoY % = DIVIDE([Total Amount] - [Amount LY], [Amount LY])

-- National benchmark: ignore the state/district filters
National YoY = CALCULATE([YoY %], REMOVEFILTERS(state))

-- Classify each district against the national benchmark
Growth Status = IF([YoY %] > [National YoY], "Growing", "Stalling")

-- Drives the green/red bar colours
Status Color = IF([Growth Status] = "Growing", "#2E7D32", "#C62828")
```

```dax
-- Date table and helper columns
date = CALENDAR(MIN(state[quarterstart]), MAX(state[quarterstart]))
Year = YEAR('date'[Date])
YearQuarter = YEAR('date'[Date]) & "-Q" & QUARTER('date'[Date])
YearQuarterSort = YEAR('date'[Date]) * 10 + QUARTER('date'[Date])
```

**Pages**

| Page | Purpose |
|---|---|
| Home | Navigation and the business question |
| Overview | KPIs, quarterly trend and state map |
| Growth | Top 10 and Bottom 10 districts by YoY growth, with state and year slicers |
| District Detail | Sortable table of all districts with Growth Status |
| District Profile | Drill-through page with one district's trend and KPIs |

![Overview](images/02-overview.png)
![Growth](images/03-growth.png)
![District Detail](images/04-district-detail.png)
![District Profile](images/05-district-profile.png)

**Limitations**
- The data covers **PhonePe transactions only**, not all UPI or all digital payments.
- YoY growth for very small districts is calculated from a small base, so it can look large.
- "Stalling" means *growing slower than the national rate*, not declining.
- The first year (2018) has no YoY value, and the latest year may be incomplete.

---

## 4. Skills Demonstrated

- **Power BI Desktop and Service:** report design, publishing
- **Power Query:** combining files from a folder, parsing nested JSON, data cleaning
- **Data modelling:** date table, relationships, sort-by-column
- **DAX:** time intelligence, `CALCULATE`, `DIVIDE`, `REMOVEFILTERS`, conditional-format measures
- **Dashboard design:** KPI cards, slicers, drill-through, page navigation, conditional colours
- **Business framing:** turning an open dataset into a decision-focused question
- **Documentation and version control:** GitHub, README

---

## 5. Results and Business Recommendations

**What the dashboard shows** ([confirm the selected year for the Growth page and add it here])
- Total transactions were about **477.8 billion**, worth about **₹632.4 trillion**, and the national YoY growth is **38.4%**.
- Transaction value rises steadily from 2018 onwards, with no sign of a plateau at national level.
- **Fastest growing districts:** Shi Yomi (73.2%), Dibang Valley (67.2%), West Jaintia Hills and Shopian (64.8%), Bichom (64.6%), Kulgam (62.4%).
- **Slowest in the Bottom 10:** Mirpur (20.5%), Khawzawl (24.2%), Shahdara (26.5%). Large urban districts such as Chennai and Central are at about 30.6%.
- Many districts in the table are labelled "Stalling" while still growing 33 to 37%, which means they are only slightly below the national rate.

**Recommendations** (these are hypotheses; the data shows *where*, not *why*)
1. **Test onboarding campaigns in the fast-growing North-East and J&K districts.** Check transaction volume first, so effort goes where the base is large enough to matter.
2. **In mature urban districts (Chennai, Central Delhi), focus on engagement rather than new users.** Look at higher-value use cases and average ticket size.
3. **Investigate the slowest districts before spending.** Check connectivity, merchant density and competing apps to find out if the cause is infrastructure or competition.
4. **Track Growth Status every quarter** and set an alert for districts that fall below the national rate for two quarters in a row.

---

## 6. Next Steps

- Add the **aggregated data** to break growth down by transaction type (peer-to-peer, merchant payments and so on).
- Add **user and app-open data** to compare transactions per user.
- **Normalise by population** (Census data) to compare districts fairly.
- Refine the Growth Status rule with a **minimum transaction threshold** and a rolling 4-quarter growth rate.
- Replace the map visual with Azure Maps or a Shape map, because Power BI is retiring the current one.
- Automate data refresh.

---

## Repository Structure

```
phonepe-pulse-powerbi-dashboard/
├── README.md
├── dashboard/
│   └── PhonePe_Pulse_Dashboard.pbix
└── images/
    ├── 01-home.png
    ├── 02-overview.png
    ├── 03-growth.png
    ├── 04-district-detail.png
    └── 05-district-profile.png
```

*Raw data is not included. Download it from the [PhonePe Pulse repository](https://github.com/PhonePe/pulse) and follow its license terms.*
