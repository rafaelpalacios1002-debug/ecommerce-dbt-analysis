with orders as (
    select * from {{ ref('fct_orders') }}
),

monthly as (
    select
        date_trunc('month', order_date) as month,
        count(distinct order_id) as total_orders,
        count(distinct case when status = 'completed' then order_id end) as completed_orders,
        sum(case when status = 'completed' then order_total else 0 end) as revenue
    from orders
    group by 1
)

select
    month,
    total_orders,
    completed_orders,
    revenue,
    sum(revenue) over (order by month) as cumulative_revenue
from monthly
order by month
