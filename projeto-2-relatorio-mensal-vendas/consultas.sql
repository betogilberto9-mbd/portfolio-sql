-- Projeto 2: relatório mensal de vendas

-- Vendas por mês
SELECT strftime('%Y-%m', data_pedido) AS mes,
       COUNT(*) AS pedidos,
       ROUND(SUM(valor), 2) AS total_vendas
FROM pedidos
GROUP BY mes
ORDER BY mes;

-- Vendas por categoria
SELECT pr.categoria,
       COUNT(*) AS pedidos,
       ROUND(SUM(p.valor), 2) AS total_vendas
FROM pedidos p
JOIN produtos pr ON pr.id = p.produto_id
GROUP BY pr.categoria
ORDER BY total_vendas DESC;

-- Vendas por cidade
SELECT c.cidade,
       COUNT(*) AS pedidos,
       ROUND(SUM(p.valor), 2) AS total_vendas
FROM pedidos p
JOIN clientes c ON c.id = p.cliente_id
GROUP BY c.cidade
ORDER BY total_vendas DESC;
