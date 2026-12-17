-- Write your PostgreSQL query statement below

with net_price_cte as(
    select
        s.stock_name,
        s.operation,
        sum(s.price) as net_operation_price
    from stocks s
    group by s.stock_name, s.operation
)

select
    np.stock_name,
    sum(
        case
            when np.operation = 'Buy' then -1* np.net_operation_price
            when np.operation = 'Sell' then np.net_operation_price
        end    
    ) as capital_gain_loss
from net_price_cte as np
group by np.stock_name;
