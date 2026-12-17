-- Write your PostgreSQL query statement below

select
    s.stock_name,
    sum(
        case
            when s.operation = 'Buy' then -1* s.price
            when s.operation = 'Sell' then s.price
        end
    ) as capital_gain_loss
from stocks s
group by s.stock_name;