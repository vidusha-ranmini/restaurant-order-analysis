# Restaurant Order Analysis – Business Insights Report

## 1. Executive Summary
This project analyses restaurant order and menu data for the period **1 January 2023 to 31 March 2023**. The objective is to understand menu-item popularity, category performance, order values, order sizes, and ordering patterns.

The database contains **5,370 distinct orders**, **12,234 order-detail records**, and **32 menu items** across four categories. Revenue calculated from order lines successfully matched to menu items totals **$159,217.90**.

Italian dishes generated the highest category revenue, while Asian dishes recorded the highest number of purchases. March was the strongest month by calculated revenue.

## 2. Dataset and Method
The analysis uses two tables:
- `order_details`: order ID, date, time, and item ID.
- `menu_items`: menu item ID, item name, category, and price.

The tables are joined using:
```sql
SELECT
    od.order_id,
    od.order_date,
    od.order_time,
    mi.item_name,
    mi.category,
    mi.price
FROM order_details AS od
LEFT JOIN menu_items AS mi
    ON od.item_id = mi.menu_item_id;
```

### Data quality note
There are **137 records with a NULL `item_id`**. These records cannot be matched to a menu item or price. The revenue calculations below therefore use matched menu-item records only. No unmatched non-NULL item IDs were found in the supplied data.

## 3. Key Performance Indicators

| KPI | Result |
|---|---:|
| Date range | 1 Jan 2023 – 31 Mar 2023 |
| Unique orders | 5,370 |
| Order-detail records | 12,234 |
| Menu items | 32 |
| Menu categories | 4 |
| Matched-item revenue | $159,217.90 |
| Average revenue per order | $29.65 |
| Average matched item price | $13.16 |
| Records with missing item ID | 137 |

## 4. Menu Item Performance

### Most frequently purchased items

| Menu item | Category | Purchases |
|---|---|---:|
| Hamburger | American | 622 |
| Edamame | Asian | 620 |
| Korean Beef Bowl | Asian | 588 |
| Cheeseburger | American | 583 |
| French Fries | American | 571 |

**Insight:** Hamburger was the most frequently purchased item, closely followed by Edamame. Several of the top five items belong to the American and Asian categories. These popular items may deserve attention in menu placement, stock planning, and promotional activities.

### Least frequently purchased items

| Menu item | Category | Purchases |
|---|---|---:|
| Chicken Tacos | Mexican | 123 |
| Potstickers | Asian | 205 |
| Cheese Lasagna | Italian | 207 |
| Steak Tacos | Mexican | 214 |
| Cheese Quesadillas | Mexican | 233 |

**Insight:** Chicken Tacos had substantially fewer purchases than the leading items. The restaurant could investigate customer feedback, menu descriptions, pricing, and product placement before deciding whether to change or promote low-demand dishes.

## 5. Category Performance

| Category | Items purchased | Revenue | Average item price |
|---|---:|---:|---:|
| Italian | 2,948 | $49,462.70 | $16.78 |
| Asian | 3,470 | $46,720.65 | $13.46 |
| Mexican | 2,945 | $34,796.80 | $11.82 |
| American | 2,734 | $28,237.75 | $10.33 |

### Insights
- **Italian** generated the highest revenue ($49,462.70), despite having fewer purchases than Asian dishes. Its higher average item price contributes to its revenue performance.
- **Asian** recorded the highest purchase volume (3,470), indicating strong demand by quantity.
- **Mexican** generated $34,796.80 from 2,945 purchases.
- **American** had the lowest category revenue ($28,237.75) and the lowest average item price ($10.33).

### Business recommendations
- Maintain quality and availability of popular Italian dishes.
- Review the strong demand for Asian dishes and ensure adequate ingredient inventory.
- Investigate whether selected American dishes can be bundled or promoted to increase order value.
- Evaluate low-purchase items before changing the menu; sales volume alone does not explain customer satisfaction or profitability.

## 6. Monthly Revenue Trend

| Month | Orders | Order-detail records | Revenue |
|---|---:|---:|---:|
| January 2023 | 1,845 | 4,156 | $53,816.95 |
| February 2023 | 1,685 | 3,892 | $50,790.35 |
| March 2023 | 1,840 | 4,186 | $54,610.60 |

**Insights:**
- March recorded the highest revenue at $54,610.60.
- February had the lowest revenue at $50,790.35.
- Revenue increased by approximately 7.52% from February to March.
- January and March had similar order volumes, but March generated higher revenue.

**Recommendation:** Compare the menu mix, average order value, promotions, and daily sales patterns between months to understand why March performed better.

## 7. Order Size and High-Value Orders

- The largest orders contained 14 items.
- There were 20 orders with more than 12 items.
- Order 440 was the highest-spending order at $192.15, containing 14 items.
- The next four highest-spending orders were 2075 ($191.05), 1957 ($190.10), 330 ($189.70), and 2675 ($185.10).

**Insight:** The highest-spending orders also contained many items. This suggests that order size is an important factor in total order value in this dataset. It does not, by itself, establish why customers placed larger orders.

**Recommendation:** Consider testing group-order bundles or add-on suggestions, then measure whether average order value improves.

## 8. Ordering Time Patterns

The busiest hours by number of distinct orders were:

| Hour | Number of orders |
|---|---:|
| 12 PM | 647 |
| 5 PM | 623 |
| 6 PM | 596 |
| 1 PM | 595 |
| 7 PM | 498 |

**Insight:** Ordering activity was concentrated around lunchtime and early evening. The restaurant may use these periods to plan staffing, food preparation, and inventory levels.

## 9. Data Quality and Limitations
1. 137 order-detail records have a missing `item_id`; these cannot be assigned to a menu item or included in matched-item revenue.
2. The analysis uses menu prices as recorded in the menu table. It does not include discounts, taxes, refunds, delivery fees, or changes in price over time.
3. Revenue is therefore an analytical estimate based on matched item prices, not verified net sales or profit.
4. The dataset covers only three months, so longer-term seasonal conclusions cannot be drawn.
5. The data does not contain customer IDs, costs, or profit margins; customer retention and profitability cannot be evaluated.

## 10. Overall Recommendations
- Prioritise availability of high-demand dishes such as Hamburger and Edamame.
- Protect the revenue contribution of Italian dishes.
- Review low-demand dishes, especially Chicken Tacos, using customer feedback and product-level context.
- Plan staffing and preparation around the noon and early-evening peaks.
- Investigate missing item IDs to improve data completeness.
- Build a Power BI dashboard to monitor revenue, order volume, category performance, and ordering times.

## 11. Conclusion
The analysis shows different strengths across restaurant categories: Italian dishes lead in revenue, while Asian dishes lead in purchase volume. March was the strongest month in the period, and ordering activity was highest around lunchtime and early evening. Addressing missing item IDs and extending the analysis with cost, discount, and customer information would support more complete business decisions.

---
**Prepared as a SQL portfolio project.** All numerical findings are calculated from the supplied restaurant database. Currency symbol `$` is used as represented by the dataset's price values.
