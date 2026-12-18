-- Write your PostgreSQL query statement below

with ProductPurchasesAndProductInfo as (
    select
        pp.user_id,
        pp.product_id,
        pi.category
    from ProductPurchases pp inner join ProductInfo pi on pp.product_id = pi.product_id
)

select
    pppi1.category as category1,
    pppi2.category as category2,
    count(distinct pppi1.user_id) as customer_count
from ProductPurchasesAndProductInfo as pppi1 inner join ProductPurchasesAndProductInfo pppi2
    on pppi1.user_id = pppi2.user_id and pppi1.product_id != pppi2.product_id and pppi1.category < pppi2.category
group by pppi1.category, pppi2.category
having count(distinct pppi1.user_id) >= 3
order by customer_count desc, category1, category2;