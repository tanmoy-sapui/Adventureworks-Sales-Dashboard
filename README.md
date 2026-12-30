# Adventure Works Sales Dashboard (Power BI)

## Project Overview
An interactive sales analytics dashboard built to track **Adventure Works** performance from 2010 to 2014. It analyzes total revenue, profit margins, order volume, customer counts, production costs, and seasonal trends across global sales territories.

## Dashboard Preview
<img width="1592" height="852" alt="AdventureWork_ Dashboard" src="https://github.com/user-attachments/assets/c945d827-3ac8-4b5c-b6b6-f2814a09975b" />


## Key Metrics & Insights
* **Overall Performance:** **₹29.4M** in Total Sales across **60,398** Total Orders (**27,659** distinct orders) and **18,484** Total Customers, maintaining a **41.15%** Profit Margin.
* **Top-Performing Year:** **2013** drove the highest annual revenue at **₹16,351,550**, more than doubling 2011 (**₹7,075,526**) and 2012 (**₹5,842,485**).
* **Seasonality:** **Q4** generated the largest share of sales (**31.02%**), followed by **Q3 (26.02%)**, **Q2 (24.15%)**, and **Q1 (18.81%)**, with **December (~₹3.2M)** and **June (~₹2.9M)** as peak months.
* **Sales vs. Cost:** Production costs scale proportionally with monthly demand, ranging between **~₹1.0M** in February and **~₹1.9M** in December.

## Interactive Features
* **Measure Selection (`Select_Measure`):** Switch dynamically between key metrics.
* **Top-N Parameter:** Filter top `5`, `10`, `15`, `20`, or `ALL` records.
* **Country Slicer:** Segment sales across territories (Australia, Canada, France, Germany, etc.).
* **Year Filter (`Year_CF`):** Drill down into specific years (`2010`–`2014`).

## Tools & Skills Used
* **Power BI / Pivot Reporting:** Calculated columns (`Year_CF`, `Month_FullName_CF`), KPI cards, dynamic parameters, matrix pivot tables, and time-series visualizations.
* **Data Analytics:** Trend analysis, profitability tracking, and weekday/seasonal sales verification.

## How to View
1. Download the `.pbix` file from the `dashboard/` folder.
2. Open it in **Power BI Desktop** (free).
3. Use the slicers on the left panel to filter by territory, year, or Top-N parameter.
