 Nykaa Sales & Customer Analytics Dashboard (Power BI)

A three-page Power BI dashboard analysing Nykaa beauty and personal-care orders. It covers sales after discount, customer retention and repeat rate, customer acquisition cost (CAC) by channel, and performance by category, brand, city, age group, and product.

![Overview Dashboard](images/overview_dashboard.png)

---

## Table of Contents

- [Project Overview](#project-overview)
- [Key Metrics](#key-metrics)
- [Dashboard Pages](#dashboard-pages)
- [Key Insights](#key-insights)
- [Data Sources](#data-sources)
- [Data Model](#data-model)
- [Dashboard Filters](#dashboard-filters)
- [Setup Instructions](#setup-instructions)
- [Limitations and Assumptions](#limitations-and-assumptions)
- [Future Improvements](#future-improvements)
- [Author](#author)

---

## Project Overview

The dataset covers 3,028 orders from 2,000 customers across 10 cities, 3 city tiers, 6 categories, and 5 brands. The dashboard answers the questions a beauty e-commerce business typically asks:

- How much revenue is generated after discounting?
- How many customers buy again, and which channels, welcome offers, and age groups drive repeat purchases?
- How much does it cost to acquire a customer through each channel?
- Which categories, brands, products, and cities perform best?

---

## Key Metrics

| Metric | Value |
|---|---|
| Total Sales (after discount) | ₹ 2.18M |
| Total Orders | 3,028 |
| Total Customers | 2,000 |
| Repeated Customers | 603 |
| Repeat Rate | 30.15% |
| CAC (blended) | ₹ 298.73 |
| Average Discount | 19.31% |

---

## Dashboard Pages

### 1. Overview Dashboard
- KPI cards: total sales, total customers, total orders, repeated customers, repeat rate, CAC, average discount
- Repeat customer % by acquisition channel and by welcome offer
- Sales by order type (first order vs repeat order)
- CAC by acquisition channel
- Repeated customers by week number and welcome offer
- Total orders by category and order type
- Sales by category and by brand
- Total and repeated customers by city
- Age group summary table

### 2. Demographics Dashboard
- Sales by city tier and age group (Metro, Tier 2, Tier 3)
- Sales by week number and age group
- Sales by brand and age group
- Sales by order type and age group
- Age group summary table

### 3. Product Dashboard
- Product summary table: total orders, repeated customers, repeat rate, total sales, and average discount per product

---

## Key Insights

**Retention**
- 30.15% of customers placed more than one order (603 of 2,000).
- Referral customers have the highest repeat rate (39.93%), followed by Organic (34.96%), Instagram Influencer (30.65%), and Google Ads (21.03%).
- Repeat rate falls as the welcome discount grows: 45.62% with no offer, 33.57% with a 20% offer, and 15.48% with a 40% offer.
- Repeat rate by age group is 34.87% for 45+, 31.58% for 18-24, 30.14% for 35-44, and 28.04% for 25-34.

**Acquisition cost**
- CAC is ₹ 73.35 for Organic, ₹ 150.00 for Referral, ₹ 382.76 for Google Ads, and ₹ 423.73 for Instagram Influencer.
- Organic and Referral acquire customers cheaply and also have the strongest repeat rates. Paid channels cost more, and Google Ads has the lowest repeat rate.

**Sales mix**
- First orders account for 65.03% of sales and repeat orders for 34.97%.
- Skincare (34.5%) and Makeup (31.05%) lead category sales.
- Dot & Key (₹ 301.18K) is the top brand, followed by Kay Beauty (₹ 236.74K) and L'Oreal Paris (₹ 197.15K).

**Demographics and geography**
- The 25-34 age group generates the most sales (₹ 864.50K) and has the most customers (799).
- Metro cities generate the highest sales in every age group.

**Products**
- Vitamin C Glow Serum and Watermelon Cooling Sunscreen SPF 50 have the most orders.
- Average discount ranges from 14.44% (Super Serum Face Wash) to 23.99% (Eau de Parfum Oud).

---

## Data Sources

The model uses four tables imported from CSV into MySQL and connected to Power BI:

| Table | Description | Key Columns |
|---|---|---|
| `orders` | Order-level transactions | order_id, order_date, customer_id, product_id, quantity, discount_percent, order_type |
| `customers` | Customer master data | customer_id, welcome_offer, first_order_date, city_tier, city, age_group, acquisition_channel |
| `products` | Product catalogue | product_id, product_name, brand, category, mrp |
| `channel` | Marketing spend by channel | acquisition_channel, channel_type, spend_jun_aug |

Column names are in snake_case. Files saved from Excel may carry a hidden byte-order mark (`ï»¿`) on the first column, which should be removed before renaming.

---

## Data Model

```
orders ──(product_id)──── products
  │
  └──(customer_id)──── customers ──(acquisition_channel)── channel
```

- `orders.customer_id` → `customers.customer_id` (many-to-one)
- `orders.product_id` → `products.product_id` (many-to-one)
- `customers.acquisition_channel` → `channel.acquisition_channel` (many-to-one)

---

## Dashboard Filters

- **Brand:** All, Dot & Key, Kay Beauty, L'Oreal Paris, Cetaphil, Maybelline New York, and others
- **City Tier:** All, Metro, Tier 2, Tier 3
- **WeekDay:** All, or a specific day
- **Month:** Select month

---

## Setup Instructions

1. **Load the data** into MySQL (database `nykaa_data`) using MySQL Workbench's Table Data Import Wizard, then rename the columns to snake_case.
2. **Open the report.** Open `nykaa_dashboard.pbix` in Power BI Desktop.
3. **Update the data source.** Go to Transform data → Data source settings, point the MySQL connection to your server and database, and refresh.
4. **Check the relationships** in the Model view match the data model above.
5. **Explore the pages** using the slicers on the left of each page.

---

## Limitations and Assumptions

- **Sales:** Calculated as `MRP × quantity × (1 − discount)`. If MRP already includes the discount in the source data, sales will be overstated.
- **CAC scope:** Blended CAC divides total Jun-Aug spend by all distinct customers. If the customers table includes customers acquired outside June to August, CAC will be understated.
- **Discount format:** `discount_percent` is assumed to hold whole numbers (for example, 10 for 10%).
- **Order type chart:** On the Demographics page, the "Sales by Order Type" visual shows identical bar heights for first and repeat orders in each age group. Check the measure binding before using these figures.
- **Time coverage:** The report has no full date-range slicer, so year-over-year comparison is not available.

---

## Future Improvements

- Add a date-range slicer covering the full order period
- Add cohort analysis by first-order month
- Add customer lifetime value (LTV) and LTV-to-CAC ratio
- Fix the order type visual binding on the Demographics page

---

## Author

**Bipin Chandra**
