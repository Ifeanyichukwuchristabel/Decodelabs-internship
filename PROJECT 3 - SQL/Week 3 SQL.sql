select  Orderid as "Order Id", Date, Quantity, customerid "Customer Id",Product,paymentmethod "Payment method", orderstatus "Order status",isnull(couponcode, 'N/A') AS "Coupon code", cast (Totalprice as decimal (18, 2))"Total price"
from "Dataset for Data Analytics 2"
where (totalprice)  >= 1000
order by "order status"

select orderstatus, count(*) as totalorders 
from "Dataset for Data Analytics 2"
where (totalprice)  >= 1000
group by "orderstatus"

select product, sum(quantity) as "total product"
from "Dataset for Data Analytics 2"
where (UnitPrice) not between 1000 and 0
group by "Product"

select *
from "Dataset for Data Analytics 2"
where (Quantity) <= 10
order by "ReferralSource"