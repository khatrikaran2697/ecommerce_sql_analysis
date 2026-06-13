# E-Commerce Analytics — SQL Case Study

SQL analysis of an e-commerce company's relational data to answer **9 business questions** spanning customer insights, product performance, sales trends, and customer acquisition — each tied to a concrete business decision.

---

## Business Problem

As a data analyst at a growing e-commerce company, the goal was to mine four operational tables and convert them into decisions for the marketing, product, sales, and inventory teams — turning raw data into action.

---

## Dataset

| Table | Key columns |
|---|---|
| `customers` | customer_id, name, location |
| `products` | product_id, name, category, price |
| `orders` | order_id, order_date, customer_id, total_amount |
| `orderdetails` | order_id, product_id, quantity, price_per_unit |

---

## Analyses

1. **Market Segmentation** — top 3 cities by customer count.
2. **Engagement Depth** — distribution of customers by number of orders placed.
3. **High-Value Products** — products with avg quantity of 2 per order but high total revenue.
4. **Category Reach** — unique customers purchasing from each category.
5. **Sales Trend** — month-on-month percentage change in total sales.
6. **Average Order Value** — month-on-month change in AOV.
7. **Inventory Refresh Rate** — top 5 fastest-selling products.
8. **Low-Engagement Products** — products purchased by less than 40% of the customer base.
9. **Customer Acquisition** — new customers acquired per month.

---

## Key Findings

- **Concentrated base:** Delhi, Chennai, and Jaipur held the most customers — marketing and logistics should focus there first.
- **One-time buyers dominate:** most customers placed only one or two orders; retention is the biggest growth lever.
- **Premium revenue:** a small set of premium products (avg qty 2) carried outsized revenue.
- **Electronics leads reach** across the customer base, ahead of Wearable Tech and Photography.
- **Acquisition declining:** new-customer acquisition fell steadily over the year, signaling that marketing effectiveness was fading.

---

## Recommendations

Prioritize **retention** (second-purchase offers, loyalty program) and **re-energized acquisition** (new channels, referrals), focus spend on the **core cities** and the **Electronics** category, give **low-visibility high-revenue products** targeted marketing, and align inventory to demand peaks.

---

## Repository Structure

```
ecommerce-sql-analysis/
├── README.md
├── sql/
│   └── ecommerce_analysis.sql       # all 9 queries, commented by problem
├── docs/
│   └── project_guide.docx           # project build guide & notes
└── presentation/
    └── ecommerce_analytics_presentation.pptx   # findings & recommendations deck
```

---

## Skills Demonstrated

`SQL` · `Joins` · `CTEs` · `Window Functions (LAG)` · `Aggregation & Grouping` · `Subqueries` · `Business Analysis` · `Data Storytelling`
