# Delivery-Performance-Analysis-How-Often-Do-Orders-Arrive-Late

## Project Overview
This project presents an interactive delivery performance dashboard built with Power BI, using BigQuery SQL for data cleaning and analysis. It analyzes 65,752 supply chain orders from January 2015 to January 2018 to show how often orders arrive late, and how this differs by shipping mode, region, market, and month. The goal is to show how often orders arrive late and where late deliveries are most common.

## Dataset Description
The dataset contains 180,519 rows from January 2015 to January 2018. Each row is one order item. The rows belong to 65,752 orders from 20,652 customers. After cleaning, the table has 34 columns.
* Order and customer : Order_Id, Order_Item_Id, Customer_Id, Customer_Segment, Type, Order_Status, Date_Order
* Location : Market, Order_Region, Order_Country, Order_State, Order_City, Customer_Country, Customer_State, Customer_City
* Product : Product_Id, Product_Name, Category_Id, Category_Name, Department_Name
* Sales metrics : Quantity, Product_Price, Sales, Discount, Discount_Rate, Total, Profit, Profit_Rate
* Shipping : Shipping_Mode, Date_Shipping, Days_Scheduled, Days_Real, Delivery_Status, Late_Risk

## Project Objectives
1. Measure the share of late, advance, and on-time orders
2. Find which shipping mode is late most often
3. Compare late delivery rate across regions and markets
4. Track the delivery trend by month

## Visualizations Included
* KPI Summary : Shipped orders, late delivery rate, and average shipping days
* Pie Chart : Delivery status distribution (late, advance, on time)
* Line Chart : Monthly delivery trend by status
* Bar Chart : Delivery status by market, late delivery rate by region, and late delivery rate by shipping mode
* Interactive Filter : Filter by date

Metric notes:
* Shipped orders : orders that are not "Shipping canceled", counted once per order
* Late delivery rate : late orders divided by shipped orders
* Late, advance, on time : real shipping days are higher than, lower than, or equal to the scheduled days
* Average shipping days : average of Days_Real per order (shipping date minus order date)

## Tools Used
* Google BigQuery : Data cleaning and SQL analysis
* Power BI : Interactive dashboard
* GitHub : Documentation

## Key Insights
* 57.31% of shipped orders were late. Another 24.05% arrived in advance and 18.64% were on time.
* Late rate differs a lot by shipping mode. First Class is late for 100% of orders (all by 1 day), Second Class 79.99%, Same Day 48.37%, and Standard Class 39.85%.
* Standard Class has the lowest late rate, but the most late orders, because about 60% of shipped orders use this mode.
* Second Class is late by 2.5 days on average, the longest of all modes.
* Late rate is close across regions, from about 52.6% (Canada) to 60.0% (Central Africa). Late delivery is also the largest status in every market.
* Orders take 3.5 days to ship on average (median 3 days, range 0 to 6 days).

## Recommendations
* Review whether the 1-day target for First Class is realistic. Every First Class order took 2 days.
* Track late rate by shipping mode, because each mode has a different target.
