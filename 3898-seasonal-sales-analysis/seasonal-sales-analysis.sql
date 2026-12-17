-- Write your PostgreSQL query statement below

with add_season_and_join_product_cte as (
    select
        s.product_id,
        case extract(month from s.sale_date)
            when 1  then 'Winter'
            when 2  then 'Winter'
            when 3  then 'Spring'
            when 4  then 'Spring'
            when 5  then 'Spring'
            when 6  then 'Summer'
            when 7  then 'Summer'
            when 8  then 'Summer'
            when 9  then 'Fall'
            when 10 then 'Fall'
            when 11 then 'Fall'
            when 12 then 'Winter'
        end as season,
        cast(s.quantity*s.price as decimal(10, 2)) as revenue,
        p.category,
        s.quantity
    from sales s inner join products p on s.product_id = p.product_id
),
group_season_table as (
    select
        t.season,
        t.category,
        sum(t.quantity) as total_quantity,
        sum(revenue) as total_revenue
    from add_season_and_join_product_cte as t
    group by t.season, t.category     
),
rank_seasons_table as (
    select
        *,
        row_number() over (partition by season order by total_quantity desc,total_revenue desc, category asc) as rank
    from group_season_table
)


select
    rst.season,
    rst.category,
    rst.total_quantity,
    rst.total_revenue
from rank_seasons_table as rst
where rank = 1;