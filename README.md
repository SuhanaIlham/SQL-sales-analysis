
# Olist E-commerce Sales Analysis (SQL)

Late deliveries are linked to much lower ratings (2.27 vs 4.29 stars),
and RJ is the first state to investigate.

<img src="images/late_vs_ontime.png" alt="Late vs on-time review scores" width="500">

## Key findings
- Late orders average 2.27 stars, on-time orders 4.29.
- RJ has a 12.1% late rate on 12,350 orders, compared with 4.5% in SP.
- Monthly revenue grew from about R$112K (Jan 2017) to R$988K (Nov 2017),
  then stayed roughly flat in Jan to Aug 2018.
- health_beauty earns the most (about R$1.23M), while bed_bath_table sells the most items.

## Recommendations
- Review carriers, sellers and delivery estimates in RJ.
- Prepare stock and delivery capacity for Black Friday.

## Data
Brazilian E-Commerce Public Dataset by Olist (Kaggle). Not included here.

## Tools
Python (pandas), SQLite, SQL (joins, CTEs, window functions).

## How to run
1. Download the dataset and put the CSV files in `data/`.
2. Run `pip install pandas`, then `python src/load_data.py`.
3. Open `olist.db` and run the queries in `sql/`.

## Limitations
The data is from 2016 to 2018. The delivery results show a link, not proof of cause.
