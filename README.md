# Blinkit Power BI 

## 1. Load & clean (Power Query)
1. Get Data > Excel > `BlinkIT_Grocery_Data.xlsx`. Rename column `Sales` to `Total Sales` if you want it to match the SQL doc.
2. Select `Item Fat Content` > Replace Values: `LF`→`Low Fat`, `low fat`→`Low Fat`, `reg`→`Regular` (5 labels become 2).
3. Types: `Item Weight`, `Item Visibility`, `Total Sales`, `Rating` = Decimal; `Outlet Establishment Year` = Whole number (or Text for the axis).
4. Item Weight has 1,463 blanks: leave as is (not used by any KPI).

## 2. DAX measures
```DAX
Total Sales   = SUM(Blinkit[Total Sales])
Total Sales (M) = DIVIDE([Total Sales], 1000000)
Avg Sales     = AVERAGE(Blinkit[Total Sales])
No of Items   = COUNTROWS(Blinkit)
Avg Rating    = AVERAGE(Blinkit[Rating])
% of Sales    = DIVIDE([Total Sales], CALCULATE([Total Sales], ALL(Blinkit)))
```

## 3. Page layout (16:9, Page background = background_kpi.png, Fit to page)
- Top row: 4 KPI cards (Total Sales, Avg Sales, No of Items, Avg Rating); put the icons from the Images folder beside each, card fill = transparent.
- Slicers: Outlet Location Type, Outlet Type, Item Fat Content.
- Donut: Total Sales by Item Fat Content (tooltip: Avg Sales, No of Items, Avg Rating).
- Bar: Total Sales by Item Type (sorted descending, add the same tooltip fields).
- Stacked column: Outlet Location Type x Item Fat Content, value = Total Sales.
- Line: Total Sales by Outlet Establishment Year.
- Donut/pie: % of Sales by Outlet Size.
- Filled map or funnel: Sales by Outlet Location Type.
- Matrix: Outlet Type with Total Sales, Avg Sales, No of Items, Avg Rating.

## 4. Data-quality notes
- Each outlet appears with several `Outlet Size` values (e.g. OUT010 is High, Medium and Small), so size looks assigned per row, not per outlet. Treat the size chart as indicative and flag this in your write-up.
- Outlet Establishment Year 2011 has 1 outlet only, so its lower sales are expected.


---

## Business Problem

The questions this analysis answers:

- How do outlet, revenue and category performance compare?
- Which items and categories drive the biggest gaps between outlets?
- How does demand move across the day and the week?

## Dataset

Blinkit order records (order id, date, outlet, category, item, quantity, price and fulfilment status).

| Column | Type |
| --- | --- |
| order_id | |
| order_date | |
| outlet | |
| category | |
| item | |
| quantity | |
| price | |
| fulfilment_status | |

The original dataset is not redistributable, so it is not committed here. Put your own copy in `data/`.

## Method

The work is done with Power BI, DAX, Power Query, Excel. The analysis script and the queries are in `src/` and `sql/`, and the documentation for each is in `docs/`.

## Key Insights

The analysis measures these KPIs:

| KPI | Value |
| --- | --- |
| Revenue | |
| Orders | |
| Units | |
| Average basket size | |

The values are produced by the run and are not hard-coded in this repository.

## How to Run

```bash
pip install -r requirements.txt
# put the dataset in data/
python src/analysis.py
```

The SQL version of the analysis is in `sql/queries.sql`.

## Requirements

- Python 3.9+
- Power BI, DAX, Power Query, Excel
- The package list is in `requirements.txt`.

## License

MIT - see `LICENSE`.

## Screenshots

**power bi dashboard for blinkit  sales insights and (2)**

![power bi dashboard for blinkit  sales insights and (2)](power_bi_dashboard_for_blinkit__sales_insights_and (2).jpg)
