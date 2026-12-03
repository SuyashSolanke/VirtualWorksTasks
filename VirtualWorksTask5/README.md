# Geospatial Analysis: Iowa Liquor Sales and Business Expansion

**Tools:** SQL Server (SSMS) | T-SQL | Power BI | DAX

**Links:**
- [Interactive Power BI report](https://app.powerbi.com/groups/me/reports/d5308f8e-cceb-444f-85b1-d25909067714/db3e9ac212388d9a1996?experience=power-bi)
- [Dataset: Iowa Liquor Sales (data.iowa.gov)](https://data.iowa.gov/catalog/dataset/1263)

![Dashboard preview](images/dashboard.png)

---

## 1. Executive Summary

This project analyses about **2 million** Iowa liquor sales records to find the counties and cities where a business could expand. Sales were mapped by location and compared with the number of active stores in each area.

**Key findings**
- Total sales are **$340.4M** across roughly **2,000 stores**, with **17.7M liters** sold.
- Sales are concentrated in a few counties. **Polk** (~$80M), **Linn** (~$30M), **Scott** (~$22M) and **Johnson** (~$20M) together account for about **45%** of total sales.
- Polk is the largest market by volume. **Linn, Scott and Johnson** combine high sales with strong sales per store, making them the strongest expansion candidates.
- Cedar Rapids (Linn), Davenport and Bettendorf (Scott), and Iowa City and Coralville (Johnson) are the cities to look at first.

---

## 2. Business Problem

A retail or distribution business wants to expand into new locations but has limited capital. The question is:

> **Which regions have high demand but relatively low store presence, and where should we expand first?**

The analysis answers three sub-questions:
1. Where are sales concentrated geographically?
2. How does demand compare with the number of stores in each county?
3. Which counties earn the most per store, which suggests room for another outlet?

---

## 3. Methodology

### Data
- **Source:** Iowa Liquor Sales, 2026 (data.iowa.gov), provided as four CSV files.
- **Size:** 2,029,764 rows and 22 columns, including invoice, date, store, city, county, product category, vendor, bottles sold, sales in dollars and liters.

### Data engineering (SQL Server)
1. Loaded the four CSV files into SSMS as separate tables.
2. Combined them into one table with `UNION ALL`, adding a `sourcesheet` column to trace each row to its source file.
3. Validated the data:
   - Confirmed every `sales_dollars` value converts to a decimal number.
   - Found **1,619 negative rows** (under 0.08% of records), treated as returns or adjustments, and removed them.
4. Created a combined view for Power BI to read from.

### Dashboard (Power BI)
- Loaded the data in Import mode so the map, scatter plot and slicers respond quickly.
- Built a custom theme and KPI cards: Total Sales, Total Stores, Total Volume Sold (liters), Total Orders.
- Added slicers for Quarter, Month, County Name and Store City.
- Wrote a DAX measure for efficiency per store:

```DAX
Sales per Store = DIVIDE(SUM(sales_dollars), DISTINCTCOUNT(store_no))
```

### Visuals
| Visual | Purpose |
|---|---|
| Total Sales by County | Rank counties by revenue |
| Total Sales by Store City | Rank cities by revenue |
| Total Sales and Unique Stores by County | Compare revenue with store count |
| Store Presence (X) vs Total Demand (Y) scatter | Spot counties that earn more than their store count suggests |
| Sales per Store by County | Measure revenue efficiency |
| Geographic map | Show where sales are located |

---

## 4. Skills Demonstrated

- **SQL / T-SQL:** `UNION ALL`, views, data validation, data type checks
- **Data cleaning:** Handling negative values and checking records for quality
- **Power BI:** Data modelling, interactive dashboards, custom themes, publishing to Power BI Service
- **DAX:** Measures such as Sales per Store and distinct counts
- **Geospatial visualisation:** Map visuals, location-based comparisons
- **Business analysis:** Turning data into expansion recommendations
- **Data storytelling:** Clear KPIs, filters and a structured report

---

## 5. Results and Business Recommendations

### Overview
| Metric | Value |
|---|---|
| Total Sales | $340.4M |
| Stores | ~2,000 |
| Volume Sold | 17.7M liters |
| Orders | 2.0M |

### Top counties
| County | Total Sales | Sales per Store |
|---|---|---|
| Polk | ~$80M | Not covered in this summary |
| Linn | $29.8M | $202,846 |
| Scott | $21.5M | $215,020 |
| Johnson | $20.3M | $209,485 |

### Recommendations

**1. Linn County (priority market)**
- $29.8M in sales across 147 stores.
- Cedar Rapids generates $22.4M (about 75% of the county) across 96 stores, or $233,724 per store.
- Marion and Mount Vernon (about $3M each) offer secondary growth.

**2. Scott County**
- $21.5M in sales with a lean store base (about 100 stores), earning $215,020 per store.
- Davenport (~$15M) and Bettendorf (~$5M) are the two main targets.

**3. Johnson County**
- $20.3M in sales at $209,485 per store.
- Iowa City (~$11M) and Coralville (~$7M) lead. Coralville earns about **$322,600 per store** across 21 stores, the strongest efficiency among the cities reviewed.

**4. Polk County (maintain and optimise)**
- Already the largest market with over 300 stores. Focus on defending share and improving store performance rather than adding many new outlets.

**5. Review the low-revenue tail**
- Counties and cities with low sales and few stores need extra review before any investment.

### Limitations
- The data records liquor **purchases by licensed stores**, so it approximates consumer demand rather than measuring it directly.
- Sales per store is an efficiency signal. It does not prove unmet demand.
- Population, competition, rent and income were not included.

---

## 6. Next Steps

1. **Fix the map:** lock the geographic categories to County and State = Iowa so points do not appear outside the state.
2. **Add population data** (US Census) to calculate sales per capita and detect underserved counties more reliably.
3. **Add store coordinates** for catchment-area or distance analysis.
4. **Trend analysis:** compare quarters to find growing counties.
5. **Product category analysis:** see which categories drive growth in priority counties.
6. **Build a scoring model** combining sales, sales per store, population and competition into one expansion score.

---

## Project Files

```
├── README.md
├── SQLQuery.sql        # Combines the four CSV tables
└── images/
    └── dashboard.png   # Dashboard screenshot
```
