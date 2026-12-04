# cek data type
select
  table_name,
  column_name,
  data_type
from `syifa-portofolio.DataCo.INFORMATION_SCHEMA.COLUMNS`
where table_name = 'raw-data'
order by table_name;

# cek kolom kembar
select
  count(Product_Card_Id),
  count(Order_Item_Cardprod_Id),
  countif(Product_Card_Id = Order_Item_Cardprod_Id),
  count(Product_Category_Id),
  count(Category_Id),
  countif(Product_Category_Id = Category_Id),
  count(Product_Price),
  count(Order_Item_Product_Price),
  countif(Product_Price = Order_Item_Product_Price),
  count(Customer_Id),
  count(Order_Customer_Id),
  countif(Customer_Id = Order_Customer_Id),
  count(Order_Item_Total),
  count(Sales_per_customer),
  countif(Order_Item_Total = Sales_per_customer),
  count(Order_Profit_Per_Order),
  count(Benefit_per_order),
  countif(Order_Profit_Per_Order = Benefit_per_order)
from `DataCo.raw-data`;

# Setiap baris mewakili apa
select
  count(*) as total_baris,
  count(distinct Order_Id) as distinc_transaksi,
  count(distinct Customer_Id) as distinct_cust,
  count(distinct Order_Item_Id) as distinct_item
from `DataCo.raw-data`;

select
    count(Order_Id) as jmlh_order,
    countif(n_customer > 1) as cust_lebih,
    countif(n_status > 1) as status_lebih,
    countif(n_daysreal > 1) as days_lebih,
    countif(n_mode > 1) as mode_lebih
from(
    select
      Order_Id,
      count(distinct Customer_Id) as n_customer,
      count(distinct Delivery_Status) as n_status,
      count(distinct Days_for_shipping__real_) as n_daysreal,
      count(distinct Shipping_Mode) as n_mode
    from `DataCo.raw-data`
    group by Order_Id
);

select
    count(Order_Id) as jumlah_order,
    countif(n_total > 1) as total_beda,
    countif(n_profit > 1) as profit_beda
from(
    select
        Order_Id,
        count(distinct Order_Item_Total) as n_total,
        count(distinct Order_Profit_Per_Order) as n_profit
    from `DataCo.raw-data`
    group by Order_Id
    having count(*) > 1
);

# Cek Duplicate
select
    count(*)
from(
    select
      distinct *
    from `DataCo.raw-data`
);

# Cek Null
declare query string;

set query = (
  SELECT STRING_AGG(
    format("select '%s', countif(`%s` is null) as null_count from `DataCo.raw-data`",
    column_name,
    column_name),
    " union all ")
    from `syifa-portofolio.DataCo.INFORMATION_SCHEMA.COLUMNS`
    where table_name = 'raw-data'
);

execute immediate query;

# Rentang order date
select
    min(order_date__DateOrders_) as awal,
    max(order_date__DateOrders_) as akhir
from `DataCo.raw-data`;

# Kolom type
select
    Type,
    count (*) as jumlah
from `DataCo.raw-data`
group by Type;

# Kolom Customer Segment
select
    Customer_Segment,
    count (*) as jumlah
from `DataCo.raw-data`
group by Customer_Segment;

# Kolom product name
select
    Product_Name,
    count (*) as jumlah
from `DataCo.raw-data`
group by Product_Name;

# Kolom category name
select
    Category_Name,
    count (*) as jumlah
from `DataCo.raw-data`
group by Category_Name
order by Category_Name desc;

# Departmen ID, Department Name, Product, Category
select
    Product_Name as product,
    Category_Name as category,
    Department_Name as department,
    cast(Department_ID as string) as ID,
    count(*) as jumlah
from `DataCo.raw-data`
group by product, category, department, ID
order by category desc;

# Product Status
select
    Product_Status
from `DataCo.raw-data`
group by Product_Status;

# Quantity
select
    min(Order_Item_Quantity) as min_qty,
    max(Order_Item_Quantity) as max_qty,
    countif(Order_Item_Quantity <= 0)
from `DataCo.raw-data`;

# Apakah masing2 produk memiliki harga satuan yang sama
select
    count(*) as total_produk,
    countif(n_harga > 1) as  produk_hargabeda
from  (
    select
        Product_Card_Id,
        count(distinct Product_Price) as n_harga
    from `DataCo.raw-data`
    group by Product_Card_Id
);

# Sales, total, discount
select
    count(*) as total_baris,
    countif(abs(Sales - (Order_Item_Quantity * Product_Price)) < 0.01) as sales,
    countif(abs(Order_Item_Total - (Sales - Order_Item_Discount)) < 0.01) as total,
    countif(abs(Order_Item_Discount - (Order_Item_Discount_Rate * Sales)) < 0.01) as discount_rate,
    countif(abs(Order_Profit_Per_Order - (Order_Item_Profit_Ratio * Order_Item_Total)) < 0.01) as profit
from `DataCo.raw-data`;

select
    Order_Item_Total,
    Order_Item_Profit_Ratio,
    safe_divide(Order_Profit_Per_Order, Order_Item_Total) as rate_profit,
    Order_Profit_Per_Order,
    Order_Profit_Per_Order - (Order_Item_Profit_Ratio * Order_Item_Total) as selisih
from `DataCo.raw-data`
where abs(Order_Profit_Per_Order - (Order_Item_Profit_Ratio * Order_Item_Total)) >= 0.01
order by abs(Order_Profit_Per_Order - (Order_Item_Profit_Ratio * Order_Item_Total)) desc
limit 10;

select
Order_Id,
Sales,
Order_Item_Discount_Rate,
safe_divide(Order_Item_Discount, Sales) as rate_diskon,
Order_Item_Discount,
Order_Item_Discount - (Order_Item_Discount_Rate * Sales) as selisih
from `DataCo.raw-data`
where abs(Order_Item_Discount - (Order_Item_Discount_Rate * Sales)) >= 0.01
order by abs(Order_Item_Discount - (Order_Item_Discount_Rate * Sales)) desc
limit 10;

select
Order_Id,
Sales,
Order_Item_Discount,
Order_Item_Total,
Order_Item_Total - (Sales - Order_Item_Discount)
from `DataCo.raw-data`
where abs(Order_Item_Total - (Sales - Order_Item_Discount)) >= 0.01
order by abs(Order_Item_Total - (Sales - Order_Item_Discount)) desc
limit 10;

# Shipping
select
countif(date_diff(date(shipping_date__DateOrders_), date(order_date__DateOrders_), day) != Days_for_shipping__real_) as tidak_sesuai_days_real
from `DataCo.raw-data`;

select
    Shipping_Mode as mode,
    Days_for_shipment__scheduled_ as schedule,
    count(*) as jumlah_baris
from `DataCo.raw-data`
group by mode, schedule;

select
    countif(Days_for_shipping__real_ = Days_for_shipment__scheduled_ and Delivery_Status != 'Shipping on time') as ontime,
    countif(Days_for_shipping__real_ < Days_for_shipment__scheduled_ and Delivery_Status != 'Advance shipping') as advance,
    countif(Days_for_shipping__real_ > Days_for_shipment__scheduled_ and Delivery_Status != 'Late delivery') as late,
from `DataCo.raw-data`;

select
    countif (real = schedule) as ontime_to_cancel,
    countif (real < schedule) as advance_to_cancel,
    countif (real > schedule) as late_to_cancel,
from (
select
    Days_for_shipping__real_ as real,
    Days_for_shipment__scheduled_ as schedule,
    Delivery_Status,
    Late_delivery_risk,
    Order_Status
from `DataCo.raw-data`
where (Days_for_shipping__real_ = Days_for_shipment__scheduled_ and Delivery_Status != 'Shipping on time') or (Days_for_shipping__real_ < Days_for_shipment__scheduled_ and Delivery_Status != 'Advance shipping') or (Days_for_shipping__real_ > Days_for_shipment__scheduled_ and Delivery_Status != 'Late delivery')
);

select
    Delivery_Status,
    Order_Status
from `DataCo.raw-data`
group by Delivery_Status, Order_Status
order by Delivery_Status;

select
    Delivery_Status,
    Late_delivery_risk,
    count(*) as jumlah_baris
from `DataCo.raw-data`
group by Delivery_Status, Late_delivery_risk
order by Late_delivery_risk desc;

# Cek angka
select
    min(Product_Price) as min_price,
    max(Product_Price) as max_price,
    countif(Product_Price <= 0) as negatifnol_price,
    min(Order_Item_Discount) as min_discount,
    max(Order_Item_Discount) as max_discount,
    countif(Order_Item_Discount < 0) as negatif_discount,
    min(Order_Item_Total) as min_total,
    max(Order_Item_Total) as max_total,
    countif(Order_Item_Total <= 0) as negatifnol_total,
    min(Order_Profit_Per_Order) as min_profit,
    max(Order_Profit_Per_Order) as max_profit,
    countif(Order_Profit_Per_Order <= 0) as negatifnol_profit,
from `DataCo.raw-data`;

# Bulan
select
    format_timestamp('%Y-%m', order_date__DateOrders_) as bulan,
    count(*) as jmlh_baris
from `DataCo.raw-data`
group by bulan
order by bulan;

# Wilayah
select
  count(distinct Order_Country) as negara,
  count(distinct trim(Order_Country)) as negara_trim,
  count(distinct Order_Region) as region,
  count(distinct trim(Order_Region)) as region_trim,
  count(distinct Order_State) as state,
  count(distinct trim(Order_State)) as state_trim,
  count(distinct Order_City) as kota,
  count(distinct trim(Order_City)) as kota_trim,
  countif(trim(Order_Country) = '' or trim(Order_Region) = '' or trim(Order_State) = '' or trim(Order_City) = '') as baris_kosong
from `DataCo.raw-data`;