-- Projeto 1: auditoria de qualidade de dados

-- 1) Clientes sem telefone (5 de 30)
SELECT nome FROM clientes WHERE telefone IS NULL ORDER BY nome;

-- 2) Pedidos com valor zerado (2 de 90)
SELECT id, cliente_id, produto_id, data_pedido, quantidade, valor
FROM pedidos WHERE valor = 0;

-- 3) Conferência cruzada: valor diferente de quantidade x preço
SELECT p.id, c.nome, pr.nome AS produto, p.valor,
       ROUND(p.quantidade * pr.preco, 2) AS valor_esperado
FROM pedidos p
JOIN clientes c ON c.id = p.cliente_id
JOIN produtos pr ON pr.id = p.produto_id
WHERE ABS(p.valor - p.quantidade * pr.preco) > 0.01;

-- 4) E-mails duplicados (nenhum)
SELECT email, COUNT(*) AS qtd FROM clientes
GROUP BY email HAVING COUNT(*) > 1;

-- 5) Datas inválidas (nenhuma) e período da base
SELECT COUNT(*) AS datas_invalidas FROM pedidos WHERE date(data_pedido) IS NULL;
SELECT MIN(data_pedido) AS primeira, MAX(data_pedido) AS ultima FROM pedidos;

-- 6) Pedidos sem cliente / órfãos (nenhum)
SELECT COUNT(*) FROM pedidos p
LEFT JOIN clientes c ON c.id = p.cliente_id
WHERE c.id IS NULL;
