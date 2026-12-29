# Customer Shopping Behavior Analysis

End-to-end analysis of **3,900 retail customers** using **Python**, **PostgreSQL** and **Power BI**: cleaning the data, answering 10 business questions in SQL, and turning the answers into recommendations.

📓 [Notebook](shopping_behavior_analysis.ipynb) &nbsp;|&nbsp; 🗄️ [SQL queries](sql/business_questions.sql) &nbsp;|&nbsp; 📄 [Report](report/Shopping_Behavior_Report.pdf)

---

## Business problem

A retail company wants to understand how its customers shop, so it can improve sales, customer loyalty and its marketing.
Which factors, such as discounts, subscriptions, shipping and age, relate to how much customers spend and how often they come back?

## Workflow

1. **Python (Pandas):** explored the data, filled 37 missing review ratings with the median rating of each category, renamed columns to snake_case, added `age_group` and `purchases_per_year`, and dropped `promo_code_used` (identical to `discount_applied`).
2. **PostgreSQL:** loaded the cleaned table with SQLAlchemy and answered 10 business questions using CTEs, subqueries, window functions (`ROW_NUMBER`) and `CASE`.
3. **Power BI:** built a dashboard of the main KPIs.
4. **Report:** summarised the findings and recommendations.

## Results

| # | Question | Answer |
|---|---|---|
| 1 | Revenue by gender | Men USD 157,890 (67.7%), women USD 75,191 |
| 2 | Discount users who spent above average | 839 of 1,677 |
| 3 | Top-rated products | Gloves 3.86, Sandals 3.84, Boots 3.82, Hat 3.80, Skirt 3.78 |
| 4 | Standard vs Express shipping | Average purchase USD 58.46 vs USD 60.48 |
| 5 | Subscribers vs non-subscribers | Average purchase USD 59.49 vs USD 59.87 |
| 6 | Most discount-dependent products | Hat 50.0%, Sneakers 49.7%, Coat 49.1%, Sweater 48.2%, Pants 47.4% |
| 7 | Customer segments | New 83, Returning 701, Loyal 3,116 |
| 8 | Top item per category | Jewelry, Blouse, Sandals, Jacket |
| 9 | Repeat buyers who subscribe | 958 subscribed vs **2,518 not subscribed (72.4%)** |
| 10 | Revenue by age group | 25–34 and 45–54 lead (about USD 45K each) |

## Recommendations

- **Turn repeat buyers into subscribers:** 2,518 repeat buyers aren't subscribed. Offer them subscriber-only benefits.
- **Reward loyalty** with a points programme, since most customers already buy often.
- **Review discounts** on hats, sneakers and coats to protect margins.
- **Promote** top-rated and best-selling products.
- **Target marketing** at ages 25–64 and at Express shipping users.

## Repository contents

```
├── shopping_behavior_analysis.ipynb    Data cleaning, loading into PostgreSQL, query results
├── sql/
│   └── business_questions.sql          The 10 business questions
├── data/
│   └── customer_shopping_behavior.csv  Raw data
├── output/
│   └── customers_clean.csv             Cleaned data
├── report/
│   └── Shopping_Behavior_Report.pdf    Project report
└── requirements.txt
```

## How to run

```bash
pip install -r requirements.txt
createdb shopping
export DATABASE_URL="postgresql+psycopg2://postgres:<password>@localhost:5432/shopping"
jupyter notebook shopping_behavior_analysis.ipynb
```

Without `DATABASE_URL`, the notebook uses a local SQLite file instead, so it also runs in Google Colab.

## Data source

Public *Customer Shopping Trends* dataset, from Amlan Mohanty's tutorial repository.
