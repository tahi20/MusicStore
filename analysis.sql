1. Какие жанры приносят больше всего выручки?("Rock"	826.65	835)
select
    g.name as genre,
    round(sum(il.unit_price * il.quantity), 2) as revenue,
    sum(il.quantity) as units_sold
from genre g
join track t
    on g.genre_id = t.genre_id
join invoice_line il
    on t.track_id = il.track_id
group by g.genre_id, g.name
order by revenue desc;

2. Какие страны приносят больше всего выручки?(USA занимает первое место по количеству заказов и общей выручке)
select
    billing_country as country,
    count(*) as orders,
    round(sum(total), 2) as revenue,
    round(avg(total), 2) as average_order_value
from invoice
group by billing_country
order by revenue desc;

3. Какие клиенты приносят больше всего выручки?(Helena, Richard)
select
    c.customer_id,
    c.first_name,
    c.last_name,
    count(distinct i.invoice_id) as orders,
    round(sum(i.total), 2) as total_revenue
from customer c
join invoice i
    on c.customer_id = i.customer_id
group by c.customer_id, c.first_name, c.last_name
order by total_revenue desc
limit 10;

4. Какие исполнители приносят больше всего выручки?("Iron Maiden","U2")
select
    ar.name as artist,
    round(sum(il.unit_price * il.quantity), 2) as revenue,
    sum(il.quantity) as units_sold
from artist ar
join album al
    on ar.artist_id = al.artist_id
join track t
    on al.album_id = t.album_id
join invoice_line il
    on t.track_id = il.track_id
group by ar.artist_id, ar.name
order by revenue desc
limit 10;

5. В каких странах самый высокий средний чек?("Chile"	7	6.66	46.62, "Hungary"	7	6.52	45.62)
select
    billing_country as country,
    count(*) as orders,
    round(avg(total), 2) as average_order_value,
    round(sum(total), 2) as total_revenue
from invoice
group by billing_country
having count(*) >= 5
order by average_order_value desc;

6. Какие сотрудники связаны с наибольшей выручкой от клиентов?(3	"Jane"	"Peacock"	21	146	833.04)
select
    e.employee_id,
    e.first_name,
    e.last_name,
    count(distinct c.customer_id) as customers,
    count(distinct i.invoice_id) as orders,
    round(sum(i.total), 2) as revenue
from employee e
join customer c
    on e.employee_id = c.support_rep_id
join invoice i
    on c.customer_id = i.customer_id
group by e.employee_id, e.first_name, e.last_name
order by revenue desc;

7. Какие клиенты давно не совершали покупки?(59	"Puja"	"Srivastava"	"2024-05-30 00:00:00"	6)
with customer_activity as (
    select
        c.customer_id,
        c.first_name,
        c.last_name,
        max(i.invoice_date) as last_purchase_date,
        count(i.invoice_id) as total_orders
    from customer c
    left join invoice i
        on c.customer_id = i.customer_id
    group by c.customer_id, c.first_name, c.last_name
)
select
    customer_id,
    first_name,
    last_name,
    last_purchase_date,
    total_orders
from customer_activity
order by last_purchase_date asc nulls first;

8. Какие жанры продаются в больших количествах, но приносят меньше выручки на одну проданную единицу?("Rock"	835	826.65	0.99, "Latin"	386	382.14	0.99)
select
    g.name as genre,
    sum(il.quantity) as units_sold,
    round(sum(il.unit_price * il.quantity), 2) as revenue,
    round(
        sum(il.unit_price * il.quantity) / nullif(sum(il.quantity), 0),
        2
    ) as revenue_per_unit
from genre g
join track t
    on g.genre_id = t.genre_id
join invoice_line il
    on t.track_id = il.track_id
group by g.genre_id, g.name
having sum(il.quantity) >= 20
order by revenue_per_unit asc, units_sold desc;

KPI 2328.60	412	5.65(Total Revenue, Total Orders, Average Order Value)
select
    round(sum(total), 2) as total_revenue,
    count(*) as total_orders,
    round(avg(total), 2) as average_order_value
from invoice;
