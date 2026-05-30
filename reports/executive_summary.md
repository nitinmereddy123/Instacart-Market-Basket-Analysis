# Instacart Market Basket Analysis  
## Executive Summary and Business Insights Report

## 1. Project Overview

This project analyzes the Instacart Market Basket dataset to understand customer shopping behavior, product performance, reorder patterns, and frequently purchased product combinations. The main goal of this project is to build a professional Data Analyst portfolio project that shows practical skills in Python, SQL, Power BI, data cleaning, exploratory data analysis, market basket analysis, customer segmentation, and business storytelling.

Instacart is an online grocery ordering and delivery platform. Customers place grocery orders through the platform, and the dataset gives information about customer orders, products, aisles, departments, reorder behavior, and product-level purchases. This type of dataset is useful for business analysis because grocery shopping has strong repeat behavior. Many customers buy the same products again and again, and many products are commonly purchased together.

This project was designed to answer important business questions:

- What are the most popular products?
- Which departments generate the highest order volume?
- When do customers usually place their orders?
- What is the average basket size?
- Which products are frequently reordered?
- Which products are commonly purchased together?
- What types of customer groups exist based on ordering behavior?
- How can Instacart use these insights for recommendations, promotions, inventory planning, and customer retention?

The project follows a clean and professional analytics workflow. The raw data was first understood and cleaned using Python. SQL was then used to answer business questions. After that, market basket analysis was performed to find product combinations. Customer segmentation was also completed to understand different types of customers. Finally, a Power BI dashboard was created to present the findings visually.

---

## 2. Dataset Overview

The dataset contains large-scale grocery order data from Instacart. It includes order-level data, product-level data, aisle information, department information, and reorder indicators.

The main datasets used in this project were:

| Dataset | Description |
|---|---|
| orders | Contains order-level information such as customer ID, order number, order day, order hour, and days since prior order |
| order_products_prior | Contains product-level details from customers' previous orders |
| order_products_train | Contains product-level details from selected latest orders |
| products | Contains product names and product hierarchy IDs |
| aisles | Contains aisle names |
| departments | Contains department names |

After loading the data, the dataset size was:

| Table | Rows | Columns |
|---|---:|---:|
| aisles | 134 | 2 |
| departments | 21 | 2 |
| orders | 3,421,083 | 7 |
| order_products_prior | 32,434,489 | 4 |
| order_products_train | 1,384,617 | 4 |
| products | 49,688 | 4 |

The combined order-items table had 33,819,106 rows. This is a very large dataset and is suitable for a professional Data Analyst project because it gives experience working with millions of rows, real business questions, and dashboard-ready outputs.

---

## 3. Tools and Technologies Used

This project used a combination of common Data Analyst tools.

| Tool | Purpose |
|---|---|
| Python | Data cleaning, data preparation, EDA, market basket analysis, customer segmentation |
| Pandas | Data manipulation and aggregation |
| Matplotlib / Seaborn | Data visualization during analysis |
| SQL / SQLite | Business query analysis |
| Power BI | Dashboard creation and business reporting |
| VS Code | Project development environment |
| GitHub | Portfolio and project presentation |

The project was built in a clean folder structure so that it looks professional and easy to understand.

---

## 4. Project Workflow

The project followed these main steps:

1. Data understanding  
2. Data cleaning and preparation  
3. Exploratory data analysis  
4. SQL business analysis  
5. Market basket analysis  
6. Customer segmentation  
7. Power BI dashboard preparation  
8. Dashboard development  
9. Business insights and recommendations  

This workflow is similar to how a real Data Analyst would approach a business analytics project.

---

## 5. Data Cleaning and Preparation

The raw dataset was first inspected to understand the number of rows, columns, missing values, duplicates, and table relationships.

The main cleaning steps were:

- Loaded all raw CSV files.
- Checked missing values.
- Checked duplicate rows.
- Merged product, aisle, and department tables.
- Created a clean product hierarchy table.
- Filled missing `days_since_prior_order` values with 0.
- Combined prior and train order-product tables.
- Created a full transaction-level table.
- Saved cleaned datasets for EDA, SQL, and dashboard use.

The only important missing values were found in the `days_since_prior_order` column.

| Column | Missing Count | Missing Percentage |
|---|---:|---:|
| days_since_prior_order | 206,209 | 6.03% |

This missing value is expected because a customer's first order does not have a previous order. For analysis, these missing values were filled with 0 to represent first-time orders.

There were no duplicate rows in the main datasets, which means the data quality was good.

---

## 6. Key Performance Indicators

A KPI summary was created to give a quick business overview of the dataset.

| KPI | Value |
|---|---:|
| Total Orders | 3.42M |
| Total Customers | 206.21K |
| Total Products | 49.69K |
| Average Basket Size | 10.11 |
| Average Days Between Orders | 10.44 |
| Overall Reorder Rate | 59.01% |

These KPIs show that Instacart has strong repeat customer behavior. The average basket size of 10.11 items means customers usually buy multiple products in each order. The reorder rate of 59.01% is also very important because it shows that many products purchased by customers are repeated purchases.

This is a strong sign of customer loyalty and habitual grocery shopping behavior.

---

## 7. Customer Ordering Behavior

One of the first areas analyzed was customer ordering behavior by day and hour.

The analysis showed that customer orders are not evenly distributed throughout the day. Orders are more concentrated during daytime hours, especially around late morning and afternoon.

This makes sense because grocery ordering is usually planned during the active part of the day. Customers may place orders during free time, before lunch, after morning routines, or during the afternoon when they plan household needs.

### Business Meaning

This insight can help Instacart in multiple ways:

- Plan delivery partner availability during peak hours.
- Improve inventory readiness during high-demand periods.
- Schedule customer promotions during active shopping windows.
- Optimize app notifications at times when customers are more likely to order.

For example, if most customers place orders between late morning and afternoon, Instacart can send personalized product recommendations or reorder reminders during these times.

---

## 8. Product Performance Analysis

The product analysis showed that fresh produce products dominate customer orders.

Some of the most ordered products included:

- Banana
- Bag of Organic Bananas
- Organic Strawberries
- Organic Baby Spinach
- Organic Hass Avocado
- Organic Avocado
- Large Lemon

This clearly shows that customers use Instacart heavily for fresh grocery essentials. Products like bananas, strawberries, spinach, and avocados are common household grocery items and are purchased frequently.

### Business Meaning

Fresh produce is a major driver of order volume. This means Instacart should give special attention to:

- Produce inventory availability
- Product freshness
- Delivery quality
- Recommendations around fresh grocery items
- Bundling produce products together

Because produce products are bought frequently, poor availability or poor product quality in this category can directly affect customer satisfaction.

---

## 9. Department Performance Analysis

The department-level analysis showed that the produce department had the highest order volume. Other strong departments included dairy eggs, snacks, beverages, and frozen products.

This shows that customers mainly use Instacart for everyday groceries rather than only occasional or luxury purchases.

### Business Meaning

Departments with high order volume should be treated as business-critical categories.

For Instacart, high-volume departments are important for:

- Inventory planning
- Search ranking
- Homepage recommendations
- Promotion planning
- Supplier coordination

Produce being the top department also supports the product-level finding that fruits and vegetables dominate customer purchases.

---

## 10. Reorder Behavior Analysis

The overall reorder rate was approximately 59.01%. This means more than half of all product purchases were repeated purchases.

This is a very important insight because grocery shopping is naturally repetitive. Customers often buy the same products again and again, such as milk, fruits, vegetables, eggs, snacks, and household essentials.

Products with high reorder rates are valuable because they represent strong customer habits.

### Business Meaning

High reorder products can be used for:

- Buy Again recommendations
- Auto-reorder reminders
- Subscription-style offers
- Personalized product suggestions
- Loyalty campaigns

For example, if a customer regularly buys milk, bananas, and spinach, the app can remind the customer to reorder these products after a certain number of days. This type of personalization can improve customer retention and increase repeat purchases.

---

## 11. Basket Size Analysis

The average basket size was 10.11 items per order. This means customers typically purchase around 10 products in one order.

This is a useful business metric because basket size directly affects revenue per order.

Some customers place smaller orders, while others place large grocery orders. This variation shows that not all customers use Instacart in the same way.

### Business Meaning

Basket size can help create different business strategies:

- Small-basket customers can be encouraged to add more items.
- Large-basket customers can be targeted with loyalty rewards.
- Free-delivery thresholds can be used to increase basket size.
- Product bundles can be recommended before checkout.

For example, if a customer has only a few items in the cart, Instacart can suggest frequently bought-together products or offer free delivery after reaching a certain order value.

---

## 12. Market Basket Analysis

Market basket analysis was one of the most important parts of this project. The purpose was to identify products that are commonly purchased together.

Instead of analyzing all 49,688 products directly, the analysis focused on the top 100 most frequently purchased products. This was done to keep the analysis scalable, professional, and meaningful.

The analysis calculated:

- Pair count
- Support
- Confidence
- Lift

### Most Frequent Product Pairs

Some of the most frequent product pairs were:

| Product 1 | Product 2 | Pair Count | Lift |
|---|---|---:|---:|
| Bag of Organic Bananas | Organic Hass Avocado | 64,761 | 2.48 |
| Bag of Organic Bananas | Organic Strawberries | 64,702 | 1.99 |
| Organic Strawberries | Banana | 58,330 | 1.44 |
| Banana | Organic Avocado | 55,611 | 2.06 |
| Organic Baby Spinach | Banana | 53,395 | 1.44 |
| Bag of Organic Bananas | Organic Baby Spinach | 52,608 | 1.77 |
| Strawberries | Banana | 43,180 | 1.97 |
| Banana | Large Lemon | 43,038 | 1.82 |
| Organic Strawberries | Organic Hass Avocado | 42,333 | 2.33 |
| Bag of Organic Bananas | Organic Raspberries | 42,283 | 2.51 |

These results show that fresh produce items are not only ordered frequently but also commonly purchased together.

### Business Meaning

The frequent product pairs are useful for product recommendations.

For example:

- If a customer adds organic bananas to the cart, Instacart can recommend organic strawberries or organic avocados.
- If a customer buys spinach, Instacart can suggest bananas, avocados, or strawberries.
- If a customer buys lemons, related produce items can be suggested.

These recommendations can increase basket size and improve the customer shopping experience.

---

## 13. Strong Product Associations

Apart from frequent product pairs, the project also looked at strong associations using lift.

Lift shows whether two products are bought together more often than expected by random chance. A lift greater than 1 means there is a positive association. A higher lift means a stronger relationship.

Some of the strongest associations were:

| Product 1 | Product 2 | Pair Count | Lift |
|---|---|---:|---:|
| Sparkling Lemon Water | Lime Sparkling Water | 8,874 | 17.89 |
| Lime Sparkling Water | Sparkling Water Grapefruit | 13,789 | 12.00 |
| Sparkling Lemon Water | Sparkling Water Grapefruit | 9,553 | 11.79 |
| Jalapeno Peppers | Bunched Cilantro | 6,034 | 9.57 |
| Orange Bell Pepper | Red Peppers | 5,529 | 7.75 |
| Green Bell Pepper | Red Peppers | 7,225 | 7.16 |
| Bunched Cilantro | Red Onion | 4,394 | 6.97 |
| Organic Red Bell Pepper | Green Bell Pepper | 7,086 | 6.83 |
| Organic Carrot Bunch | Organic Small Bunch Celery | 5,094 | 6.42 |
| Jalapeno Peppers | Organic Cilantro | 6,158 | 6.34 |

These results are interesting because they show clear product relationships.

For example, sparkling water flavors are strongly associated with each other. This means customers who buy one flavor are much more likely to buy another flavor.

Vegetable and herb combinations are also strongly associated. Products like jalapeno peppers, cilantro, red onion, and limes are commonly used together in cooking. This reflects real customer meal preparation behavior.

### Business Meaning

Strong associations are useful for:

- Cross-selling
- Bundle creation
- Recipe-based recommendations
- Cart suggestions
- Personalized promotions

For example, if a customer buys jalapeno peppers, the platform can recommend cilantro, limes, or red onion. This is not just a random recommendation. It is based on actual customer purchase behavior.

---

## 14. Customer Segmentation

Customer segmentation was performed to understand different customer groups based on ordering behavior.

The analysis created customer-level features such as:

- Total orders
- Average basket size
- Total items ordered
- Customer reorder ratio
- Average days between orders
- Preferred order hour
- Preferred order day
- Favorite department

Customers were then grouped into five segments using simple and explainable business rules.

### Customer Segment Distribution

| Segment | Customer Count |
|---|---:|
| Regular Customer | 75,161 |
| Occasional Customer | 73,591 |
| High-Value Loyal Customer | 22,624 |
| Frequent Small-Basket Customer | 21,256 |
| Low-Reorder Customer | 13,577 |

The two largest groups were Regular Customers and Occasional Customers. High-Value Loyal Customers were smaller in number, but they are very important because they show stronger engagement and buying behavior.

---

## 15. Segment KPI Summary

The segment-level KPI summary showed clear differences between customer groups.

| Segment | Customers | Avg Orders | Avg Basket Size | Reorder Ratio | Avg Days Between Orders | Avg Items Ordered |
|---|---:|---:|---:|---:|---:|---:|
| Frequent Small-Basket Customer | 21,256 | 38.66 | 5.36 | 62.85% | 8.71 | 209.72 |
| High-Value Loyal Customer | 22,624 | 42.53 | 14.03 | 72.39% | 8.43 | 581.33 |
| Low-Reorder Customer | 13,577 | 10.66 | 7.84 | 22.15% | 14.89 | 82.88 |
| Occasional Customer | 73,591 | 5.27 | 9.02 | 28.53% | 15.58 | 47.79 |
| Regular Customer | 75,161 | 14.70 | 10.31 | 50.41% | 13.90 | 153.90 |

### High-Value Loyal Customers

High-Value Loyal Customers are the most valuable segment. They have the highest average order count, large basket size, high reorder ratio, and high total item purchases.

They placed an average of 42.53 orders and had an average basket size of 14.03 items. Their reorder ratio was 72.39%, which shows strong repeat purchase behavior.

This group is very important for Instacart because they are active, loyal, and likely generate high revenue.

### Frequent Small-Basket Customers

Frequent Small-Basket Customers order often but have smaller baskets. Their average number of orders is high at 38.66, but their average basket size is only 5.36 items.

This means they use Instacart often, but they do not buy many items per order.

This group can be targeted with basket-building strategies such as:

- Free delivery above a minimum cart value
- Product bundle offers
- Add one more item suggestions
- Personalized cart recommendations

### Occasional Customers

Occasional Customers are a large group with 73,591 customers. They order less frequently, with an average of 5.27 orders. Their reorder ratio is also low at 28.53%.

This group represents a major reactivation opportunity.

Instacart can target this group with:

- Reminder campaigns
- First reorder discounts
- Personalized recommendations
- Seasonal offers
- Email or app notifications

### Low-Reorder Customers

Low-Reorder Customers have a low reorder ratio of 22.15%. This means they do not repeat the same product purchases often.

This group may include customers who are still exploring products, customers with changing preferences, or customers who are not fully loyal to the platform.

Instacart can improve engagement with better personalization and product discovery.

### Regular Customers

Regular Customers are the largest segment with 75,161 customers. They have moderate order frequency, average basket size, and reorder behavior.

This group is stable and important. With the right campaigns, some Regular Customers may be converted into High-Value Loyal Customers.

---

## 16. Power BI Dashboard Summary

A three-page Power BI dashboard was created to present the results.

### Page 1: Executive Overview

This page shows high-level business KPIs and order trends.

It includes:

- Total orders
- Total customers
- Total products
- Average basket size
- Average days between orders
- Reorder rate
- Orders by day
- Orders by hour
- Top departments
- Orders by time period

This page gives a quick overview of the business.

### Page 2: Product and Market Basket Analysis

This page focuses on product performance and product relationships.

It includes:

- Top products by order volume
- Top products by reorder rate
- Most frequent product pairs
- Strongest product associations by lift

This page helps understand what customers buy and what products are commonly purchased together.

### Page 3: Customer Segmentation

This page focuses on customer behavior.

It includes:

- Customer segment distribution
- Segment KPI summary
- Average basket size by segment
- Reorder ratio by segment
- Favorite department by customer segment

This page helps understand different customer groups and how they can be targeted.

---

## 17. Business Recommendations

Based on the analysis, the following business recommendations can be made.

### Recommendation 1: Use Product Pair Recommendations

Instacart should recommend frequently bought-together products during the shopping journey.

For example, if a customer adds organic bananas to the cart, the app can suggest organic strawberries, avocados, or spinach.

This can improve basket size and make shopping easier for customers.

### Recommendation 2: Build Cross-Selling Offers

Strong associations such as sparkling water flavor combinations and vegetable-herb combinations can be used for cross-selling.

Examples include:

- Sparkling water variety bundles
- Taco or salsa ingredient bundles
- Smoothie ingredient bundles
- Salad ingredient bundles

This can increase revenue per order.

### Recommendation 3: Focus on High-Reorder Products

Products with high reorder rates should be used for reorder reminders and personalized recommendations.

For example, if a customer regularly buys the same milk or produce items, Instacart can remind them when it is time to buy again.

This can improve customer retention.

### Recommendation 4: Improve Produce Inventory Planning

Produce is the strongest department by order volume. Instacart should make sure that produce items are well-stocked and fresh.

This is important because produce products are both high-volume and commonly purchased together.

### Recommendation 5: Target Occasional Customers

Occasional Customers are a large group but have low order frequency.

Instacart can target them with:

- Personalized discounts
- Reorder reminders
- Seasonal campaigns
- App notifications
- First-repeat-order offers

This can help convert occasional users into regular customers.

### Recommendation 6: Increase Basket Size for Frequent Small-Basket Customers

Frequent Small-Basket Customers order often but buy fewer items per order.

Instacart can increase basket size by using:

- Free-delivery thresholds
- Bundle offers
- Cart completion suggestions
- Frequently bought-together recommendations

This group is already active, so increasing their basket size can be a strong revenue opportunity.

### Recommendation 7: Convert Regular Customers into Loyal Customers

Regular Customers are the largest segment. They already have moderate engagement.

With better recommendations, loyalty offers, and personalized campaigns, some of these customers can become High-Value Loyal Customers.

---

## 18. Project Impact

This project shows how raw transaction data can be converted into useful business insights.

The project can support:

- Customer retention strategy
- Product recommendation systems
- Cross-selling and bundling
- Inventory planning
- Marketing campaigns
- Dashboard reporting
- Customer segmentation

It also demonstrates important Data Analyst skills such as:

- Working with large datasets
- Data cleaning
- Exploratory data analysis
- SQL analysis
- Market basket analysis
- Customer segmentation
- Power BI dashboard creation
- Business insight communication

---

## 19. Conclusion

The Instacart Market Basket Analysis project found meaningful patterns in customer grocery shopping behavior. The analysis showed that fresh produce is the strongest product category, customers show strong reorder behavior, and certain product combinations are purchased together very frequently.

The market basket analysis revealed useful product relationships, especially among fresh produce, sparkling water flavors, and vegetable-herb combinations. These insights can be used to improve product recommendations, bundle promotions, and cross-selling strategies.

The customer segmentation analysis also showed that not all customers behave the same way. High-Value Loyal Customers are highly engaged and should be retained with loyalty programs and personalized recommendations. Occasional Customers represent a large growth opportunity, while Frequent Small-Basket Customers can be encouraged to increase basket size.

Overall, this project demonstrates how Python, SQL, and Power BI can be used together to turn large-scale grocery transaction data into clear business insights and practical recommendations.
