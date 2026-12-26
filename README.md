# Restaurant Order Analysis (SQL)

## Project Overview
This project analyses restaurant order data to understand menu performance, customer purchasing behaviour, order values, and revenue trends. The analysis uses PostgreSQL-compatible SQL queries across two relational tables: `order_details` and `menu_items`.

## Business Objectives
- Identify the most and least frequently ordered menu items.
- Compare order volume and revenue across menu categories.
- Identify high-value orders and large orders.
- Understand monthly sales performance and busy ordering hours.
- Check data quality issues that may affect analysis.

## Dataset
The database contains two tables:

### `order_details`
| Column | Description |
|---|---|
| `order_details_id` | Unique order-line identifier |
| `order_id` | Identifier shared by items in the same order |
| `order_date` | Date the order was placed |
| `order_time` | Time the order was placed |
| `item_id` | Menu item identifier |

### `menu_items`
| Column | Description |
|---|---|
| `menu_item_id` | Unique menu item identifier |
| `item_name` | Name of the dish |
| `category` | Menu category |
| `price` | Menu price |

The supplied data covers **1 January 2023 to 31 March 2023**. It contains 12,234 order-detail records, 5,370 distinct orders, and 32 menu items across four categories.

## Tools & Technologies
- PostgreSQL
- pgAdmin
- SQL
- Git and GitHub
- Power BI (optional extension for dashboard development)

## Analysis Process
1. Create the restaurant database and tables.
2. Import the supplied SQL data.
3. Explore the menu and order tables.
4. Join order details to menu items using `order_details.item_id = menu_items.menu_item_id`.
5. Analyse item popularity, category performance, order sizes, high-value orders, monthly revenue, and order times.
6. Check missing item IDs and exclude unmatched items from menu-based revenue calculations.
7. Summarise findings and business recommendations in the insights report.

## Key Findings
- Total distinct orders: **5,370**.
- Total order-detail records: **12,234**.
- Matched-item revenue: **$159,217.90**.
- Average matched-item revenue per order: **$29.65**.
- Italian category revenue was highest at **$49,462.70**.
- Asian dishes had the highest purchase volume at **3,470** items.
- Hamburger was the most frequently purchased item with **622** purchases.
- March had the highest monthly revenue at **$54,610.60**.
- There were **137** order-detail records with a missing `item_id`.

> Revenue caveat: revenue is calculated by joining order details to menu items. Rows with a missing item ID cannot be matched to a menu price and are therefore excluded. The figures should be interpreted as revenue calculated from available matched menu records, not independently verified accounting revenue.

## Repository Structure
```text
restaurant-order-analysis/
├── README.md
├── Insights_Report.md
├── data/
│   └── create_restaurant_db.sql
└── sql/
    ├── menuItems.sql
    ├── orderDetails.sql
    └── menuOrder.sql
```

Adjust folder and file names to match the files you upload.

## How to Run
1. Install PostgreSQL and open pgAdmin.
2. Create a database, for example `restaurant_db`.
3. Open the Query Tool for that database.
4. Run the supplied database creation and data insertion script.
5. Run the analysis scripts in the `sql/` folder.
6. Review the result sets and compare them with `Insights_Report.md`.

**Note:** The supplied `create_restaurant_db.sql` script uses MySQL-style `USE` syntax. PostgreSQL does not support `USE`. Create/connect to the database in pgAdmin first, then remove the `DROP SCHEMA`, `CREATE SCHEMA`, and `USE` statements or adapt the script for PostgreSQL before running it. Also confirm that the schema and table names match your PostgreSQL setup.

## Future Improvements
- Build an interactive Power BI dashboard.
- Add weekday and weekend comparisons.
- Analyse peak ordering periods in more detail.
- Investigate missing item IDs and document a data-cleaning approach.
- Add product/category contribution percentages and month-over-month comparisons.
