-- Dia 2: responder aqui, uma consulta por pergunta
-- 1. Receita por mês :
SELECT
  DATE_TRUNC('month', o.order_purchase_timestamp) AS mes,
  COUNT(DISTINCT o.order_id) AS pedidos,
  ROUND(SUM(p.payment_value), 2) AS receita
FROM workspace.olist.orders o
JOIN workspace.olist.order_payments p
  ON p.order_id = o.order_id
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY 1;
-- 2. Receita por categoria
SELECT
  pr.product_category_name AS categoria,
  COUNT(DISTINCT oi.order_id) AS pedidos,
  ROUND(SUM(oi.price), 2) AS receita_itens
FROM workspace.olist.order_items oi
JOIN workspace.olist.products pr
  ON pr.product_id = oi.product_id
JOIN workspace.olist.orders o
  ON o.order_id = oi.order_id
WHERE o.order_status = 'delivered'
GROUP BY 1
ORDER BY receita_itens DESC
LIMIT 10;
-- 3. Ticket médio
SELECT
  COUNT(DISTINCT o.order_id) AS pedidos,
  ROUND(SUM(p.payment_value), 2) AS receita_total,
  ROUND(SUM(p.payment_value) / COUNT(DISTINCT o.order_id), 2) AS ticket_medio
FROM workspace.olist.orders o
JOIN workspace.olist.order_payments p
  ON p.order_id = o.order_id
WHERE o.order_status = 'delivered';
-- 4. % de entregas atrasadas por UF
SELECT
  c.customer_state AS uf,
  COUNT(*) AS pedidos_entregues,
  ROUND(100.0 * AVG(CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date THEN 1 ELSE 0 END), 2) AS pct_atraso
FROM workspace.olist.orders o
JOIN workspace.olist.customers c
  ON c.customer_id = o.customer_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY 1
HAVING COUNT(*) >= 100
ORDER BY pct_atraso DESC;
-- 5. Nota média: no prazo vs atrasado
SELECT
  CASE WHEN o.order_delivered_customer_date > o.order_estimated_delivery_date
       THEN 'atrasado' ELSE 'no_prazo' END AS entrega,
  COUNT(*) AS avaliacoes,
  ROUND(AVG(r.review_score), 2) AS nota_media
FROM workspace.olist.orders o
JOIN workspace.olist.order_reviews r
  ON r.order_id = o.order_id
WHERE o.order_status = 'delivered'
  AND o.order_delivered_customer_date IS NOT NULL
GROUP BY 1;
