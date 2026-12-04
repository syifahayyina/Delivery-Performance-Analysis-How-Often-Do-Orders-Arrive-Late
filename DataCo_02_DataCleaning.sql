create or replace table `DataCo.clean-data` as
select
    Type,
    Customer_Id,
    Order_Id,
    Order_Item_Id,
    Customer_Segment,
    Customer_Country,
    Customer_City,
    Customer_State,
    Market,
    Order_Region,
    Order_Country,
    Order_City,
    Order_State,
    trim(Product_Name) as Product_Name,
    Product_Card_Id as Product_Id,
    trim(Category_Name) as Category_Name,
    Category_Id,
    trim(Department_Name) as Department_Name,
    Order_Item_Quantity as Quantity,
    Product_Price,
    Sales,
    Order_Item_Discount as Discount,
    Order_Item_Discount_Rate as Discount_Rate,
    Order_Item_Total as Total,
    Order_Profit_Per_Order as Profit,
    Order_Item_Profit_Ratio as Profit_Rate,
    order_date__DateOrders_ as Date_Order,
    shipping_date__DateOrders_ as Date_Shipping,
    Shipping_Mode,
    Days_for_shipment__scheduled_ as Days_Scheduled,
    Days_for_shipping__real_ as Days_Real,
    Delivery_Status,
    Late_delivery_risk as Late_Risk,
    Order_Status
from `DataCo.raw-data`;

select
    column_name, data_type, table_name
from syifa-portofolio.DataCo.INFORMATION_SCHEMA.COLUMNS;