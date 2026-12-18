with reviews_por_pedido as (
    select
        order_id,
        avg(review_score) as review_score
    from {{ ref('stg_order_reviews') }}
    group by order_id
)

select
    o.order_id,
    c.customer_state as uf,
    o.order_purchase_timestamp,
    case
        when o.order_estimated_delivery_date is null then 'sem_estimativa'
        when cast(o.order_delivered_customer_date as date) > cast(o.order_estimated_delivery_date as date)
        then 'atrasado' else 'no_prazo'
    end as entrega,
    r.review_score
from {{ ref('stg_orders') }} o
join {{ ref('stg_customers') }} c
  on c.customer_id = o.customer_id
left join reviews_por_pedido r
  on r.order_id = o.order_id
where o.order_status = 'delivered'
  and o.order_delivered_customer_date is not null