-- Análise de vendas de uma papelaria fictícia (SQLite)
-- Rode primeiro o arquivo banco.sql e depois uma consulta por vez.
-- A data de referência da análise é 2026-12-01.

-- 1. Quanto a loja faturou no total?
SELECT
  COUNT(*) AS vendas,
  SUM(quantidade) AS itens_vendidos,
  ROUND(SUM(quantidade * preco_unitario), 2) AS faturamento
FROM vendas;

-- 2. Quais são os 5 produtos que mais faturam?
SELECT
  p.nome,
  SUM(v.quantidade) AS itens_vendidos,
  ROUND(SUM(v.quantidade * v.preco_unitario), 2) AS faturamento
FROM vendas v
JOIN produtos p ON p.id = v.produto_id
GROUP BY p.id, p.nome
ORDER BY faturamento DESC
LIMIT 5;

-- 3. Quanto cada categoria faturou?
SELECT
  p.categoria,
  ROUND(SUM(v.quantidade * v.preco_unitario), 2) AS faturamento
FROM vendas v
JOIN produtos p ON p.id = v.produto_id
GROUP BY p.categoria
ORDER BY faturamento DESC;

-- 4. Como o faturamento mudou mês a mês?
SELECT
  strftime('%Y-%m', data_venda) AS mes,
  ROUND(SUM(quantidade * preco_unitario), 2) AS faturamento
FROM vendas
GROUP BY mes
ORDER BY mes;

-- 5. Quais produtos estão parados há mais de 90 dias (ou nunca venderam)?
SELECT
  p.nome,
  p.estoque,
  COALESCE(MAX(v.data_venda), 'nunca vendeu') AS ultima_venda,
  ROUND(p.estoque * p.preco, 2) AS valor_parado
FROM produtos p
LEFT JOIN vendas v ON v.produto_id = p.id
GROUP BY p.id, p.nome, p.estoque, p.preco
HAVING MAX(v.data_venda) IS NULL
    OR MAX(v.data_venda) < date('2026-12-01', '-90 days')
ORDER BY valor_parado DESC;

-- 6. Quais produtos podem faltar? (estoque menor que as vendas dos últimos 90 dias)
SELECT
  p.nome,
  p.estoque,
  SUM(v.quantidade) AS vendidos_90_dias
FROM produtos p
JOIN vendas v ON v.produto_id = p.id
WHERE v.data_venda >= date('2026-12-01', '-90 days')
GROUP BY p.id, p.nome, p.estoque
HAVING p.estoque < SUM(v.quantidade)
ORDER BY vendidos_90_dias DESC;
