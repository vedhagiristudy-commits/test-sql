-- Question 3
-- Goal: find countries where the gap between biggest and smallest customer revenue is large.
-- hi_lo_cust_spread = biggest_cust_revenue - smallest_cust_revenue

-- Step 1: compute total revenue per customer per country
select c.customer_id,
       co.country_name,
       sum(oi.unit_price * oi.quantity) as total_revenue
from oe.orders o
join oe.order_items oi on o.order_id = oi.order_id
join oe.customers c on o.customer_id = c.customer_id
join hr.locations l on c.cust_address_id = l.location_id
join hr.countries co on l.country_id = co.country_id
group by c.customer_id, co.country_name;

-- Step 2: use the above to get min/max per country
-- I'll put Step 1 in a subquery for simplicity
select r.country_name as country,
       (max(r.total_revenue) - min(r.total_revenue)) as hi_lo_cust_spread,
       max(r.total_revenue) as biggest_cust_revenue,
       min(r.total_revenue) as smallest_cust_revenue
from (
    select c.customer_id,
           co.country_name,
           sum(oi.unit_price * oi.quantity) as total_revenue
    from oe.orders o
    join oe.order_items oi on o.order_id = oi.order_id
    join oe.customers c on o.customer_id = c.customer_id
    join hr.locations l on c.cust_address_id = l.location_id
    join hr.countries co on l.country_id = co.country_id
    group by c.customer_id, co.country_name
) r
group by r.country_name
order by hi_lo_cust_spread desc;

-- Step 3 (optional): if instructor wants IDs of biggest/smallest customers,
-- we could join back to the subquery with WHERE on those revenues.
-- Leaving that out for clarity; can add later if required.
