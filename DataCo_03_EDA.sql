# Shipped Orders
select
    count(distinct Order_id)
from `DataCo.clean-data`
where Delivery_Status != 'Shipping canceled';

# Jumlah order dan persentase per status pengiriman
select
    Delivery_Status,
    count(distinct Order_Id) as jumlah_order,
    round(count(distinct Order_Id) * 100 / sum(count(distinct Order_Id)) over(),2) as persentase
from `DataCo.clean-data`
where Delivery_Status != 'Shipping canceled'
group by Delivery_Status
order by jumlah_order desc;

# Rata2 Shipping Days
select
    countif(n_daysreal > 1)
from (
select
    Order_Id,
    count(distinct Days_Real) as n_daysreal
from `DataCo.clean-data`
group by Order_Id
);

select
    min(Days_Real) as min_days,
    max(Days_Real) as max_days,
    round(avg(Days_Real), 1) as rata2_daysreal,
    approx_quantiles(Days_Real,2)[offset(1)] as median
from (
    select
        Order_Id,
        Days_Real
    from `DataCo.clean-data`
    where Delivery_Status != 'Shipping canceled'
    group by 1, 2
);

# Monthly Delivery Trend
select
    extract(year from Date_Order) as year,
    extract(month from Date_Order) as month,
    count(distinct Order_Id) as jumlah_order,
    Delivery_Status
from `DataCo.clean-data`
where Delivery_Status != 'Shipping canceled'
group by 1, 2, 4
order by 1, 2 asc;

# Delivery Performance by Region
select
    Order_Region,
    count(distinct Order_Id) as total_order,
    count(distinct if(Delivery_Status = 'Late delivery', Order_Id, null)) as late_order,
    count(distinct if(Delivery_Status = 'Advance shipping', Order_Id, null)) as advance_order,
    count(distinct if(Delivery_Status = 'Shipping on time', Order_Id, null)) as ontime_order,
    round(100 * count(distinct if(Delivery_Status = 'Late delivery', Order_Id, null)) / count(distinct Order_Id), 2) as late_rate
from `DataCo.clean-data`
where Delivery_Status != 'Shipping canceled'
group by 1
order by Order_Region;

# Delivery Status by Market
select
    Market,
    count(distinct Order_Id) as total_order,
    count(distinct if(Delivery_Status = 'Late delivery', Order_Id, null)) as late_order,
    count(distinct if(Delivery_Status = 'Advance shipping', Order_Id, null)) as advance_order,
    count(distinct if(Delivery_Status = 'Shipping on time', Order_Id, null)) as ontime_order,
    round(100 * count(distinct if(Delivery_Status = 'Late delivery', Order_Id, null)) / count(distinct Order_Id), 2) as late_rate
from `DataCo.clean-data`
where Delivery_Status != 'Shipping canceled'
group by 1
order by Market;

# Shipping Mode Performance
select
    Shipping_Mode,
    count(distinct Order_Id) as total_order,
    round(100 * count(distinct if(Delivery_Status = 'Late delivery', Order_Id, null)) / count(distinct Order_Id), 2) as late_rate,
    round(100 * count(distinct if(Delivery_Status = 'Advance shipping', Order_Id, null)) / count(distinct Order_Id), 2) as advance_rate,
    round(100 * count(distinct if(Delivery_Status = 'Shipping on time', Order_Id, null)) / count(distinct Order_Id), 2) as ontime_rate
from `DataCo.clean-data`
where Delivery_Status != 'Shipping canceled'
group by 1;

select
    Shipping_Mode,
    Days_Real,
    count(distinct Order_Id) as total_order,
    min(Days_Real - Days_Scheduled)
from `DataCo.clean-data`
where Delivery_Status != 'Shipping canceled'
group  by 1, 2
order by 1, 2 asc;

select
    Shipping_Mode,
    round(avg(n_telat), 2) as avg_telat
from(
select
    Order_Id,
    Shipping_Mode,
    (Days_Real - Days_Scheduled) as n_telat
from `DataCo.clean-data`
where Delivery_Status = 'Late delivery'
group by Order_Id, Shipping_Mode, n_telat
)
group by Shipping_Mode;