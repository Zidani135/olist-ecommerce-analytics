select
    o.order_id,
    c.customer_state as uf,
    o.order_purchase_timestamp,
    case
        when o.order_delivered_customer_date > o.order_estimated_delivery_date
        then 'atrasado' else 'no_prazo'
    end as entrega,
    r.review_score
from {{ ref('stg_orders') }} o
join {{ ref('stg_customers') }} c
  on c.customer_id = o.customer_id
left join {{ ref('stg_order_reviews') }} r
  on r.order_id = o.order_id
where o.order_status = 'delivered'
  and o.order_delivered_customer_date is not null