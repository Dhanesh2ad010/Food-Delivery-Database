with previous_order as (
    select 
        customer_id,
        order_id,
        amount,
        order_date,
        lag(amount) over(partition by customer_id order by order_date asc) as previous_order_revenue,
        row_number() over(partition by customer_id order by order_date desc) as row_no
    from fd_orders
    where Ostatus != 'Cancelled'
)


select
c.customer_name,
ca.city,
count(o.order_id) as total_orders,
sum(o.amount) as total_spending,
case 
	when sum(o.amount)>1500 then 'Premium'
	when sum(o.amount)<1000  then 'Occasional'
	else 'Regular'
end as customer_segments,
dense_rank() over(order by sum(o.amount) desc) as customer_rank,
sum(o.amount)/count(o.order_id) as avg_order_value,
min(o.order_date) as first_order_date,
max(o.order_date) as latest_order_date,
po.previous_order_revenue,
po.amount - po.previous_order_revenue as spending_difference
from
fd_customers c
join fd_customer_addresses ca on c.customer_id = ca.customer_id and ca.is_default = 1
join fd_orders o on c.customer_id = o.customer_id
join previous_order po on c.customer_id = po.customer_id and po.row_no = 1
where o.Ostatus !='Cancelled'
group by c.customer_id,c.customer_name,ca.city,po.previous_order_revenue, po.amount



