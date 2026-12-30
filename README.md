# Análise de vendas com SQL

Análise das vendas de uma **papelaria fictícia** entre junho e novembro de 2026, usando SQL para responder perguntas do dia a dia de uma operação: o que vende mais, o que está parado e o que pode faltar.

![Consulta SQL e resultado dos produtos parados há mais de 90 dias](resultado.png)

> Todos os produtos, preços e vendas foram inventados para estudo.

## Perguntas e respostas

| Pergunta | Resposta |
|---|---|
| Quanto a loja faturou? | R$ 7.549,00 em 200 vendas |
| Qual produto mais faturou? | Caderno inteligente A5 (R$ 2.157,60) |
| Qual categoria mais faturou? | Cadernos (R$ 3.587,20, cerca de 48% do total) |
| Qual foi o melhor mês? | Novembro (R$ 1.620,10) |
| O que está parado há mais de 90 dias? | 5 produtos, que somam R$ 5.879,10 em estoque |
| O que pode faltar? | 4 produtos com estoque menor que as vendas dos últimos 90 dias |

## O que eu faria com esses resultados

- **Repor primeiro** a caneta gel preta: há 25 em estoque e 39 foram vendidas em 90 dias.
- **Avaliar uma promoção** para a caneta tinteiro e o planner 2026, que têm os maiores valores parados. O planner é mais urgente, porque perde valor com a virada do ano.
- **Rever a compra** do organizador de mesa e do carimbo decorativo, que não tiveram nenhuma venda no período.

## Arquivos

- `banco.sql`: cria as tabelas `produtos` e `vendas` e insere os dados.
- `consultas.sql`: as 6 consultas comentadas.

## Como executar

1. Abra um editor de SQLite, como o [SQLite Online](https://sqliteonline.com).
2. Cole e execute todo o conteúdo de `banco.sql`.
3. Cole e execute uma consulta de `consultas.sql` por vez.

## SQL utilizado

`SELECT`, `JOIN`, `LEFT JOIN`, `GROUP BY`, `HAVING`, `ORDER BY`, `SUM`, `COUNT`, `MAX`, `COALESCE` e funções de data do SQLite.

---

Projeto de estudo feito por **Amanda**, com apoio de IA (Claude).
