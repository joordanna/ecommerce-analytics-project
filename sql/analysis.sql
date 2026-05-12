CREATE VIEW vw_base_analitica AS
SELECT
    e.order_id,

    l.order_purchase_timestamp,

    DATEDIFF(
        l.order_delivered_customer_date,
        l.order_purchase_timestamp
    ) AS tempo_entrega,

    e.dias_atraso,
    e.status_entrega,
    e.review_score,
    e.product_category_name_english,

    c.payment_value,

    l.customer_state

FROM experiencia_base e

LEFT JOIN logistica_base l
    ON e.order_id = l.order_id

LEFT JOIN comercial_base c
    ON e.order_id = c.order_id;
    
    
SELECT * 
FROM vw_base_analitica
LIMIT 5;

-- 1)existe diferença perceptível na nota quando há atraso?

SELECT
    CASE
        WHEN dias_atraso < 0 THEN 'Antecipado'
        WHEN dias_atraso = 0 THEN 'No prazo'
        ELSE 'Atrasado'
    END AS status_atraso,
    COUNT(*) AS total_pedidos,
    ROUND(AVG(review_score), 2) AS media_avaliacao
FROM vw_base_analitica
GROUP BY status_atraso;

-- Pedidos atrasados apresentaram média de avaliação significativamente menor.
-- Enquanto pedidos antecipados tiveram média 4.29, pedidos atrasados ficaram em 2.15.

-- 2) O tempo de entrega impacta a avaliação?

-- Exploração inicial do tempo de entrega

SELECT
    MIN(tempo_entrega) AS menor_tempo,
    MAX(tempo_entrega) AS maior_tempo,
    ROUND(AVG(tempo_entrega), 2) AS media_tempo
FROM vw_base_analitica;

SELECT
    tempo_entrega,
    COUNT(*) AS total_pedidos
FROM vw_base_analitica
GROUP BY tempo_entrega
ORDER BY tempo_entrega;

-- Foram identificados casos extremos de tempo de entrega,
-- incluindo pedidos acima de 100 dias.
-- Apesar de raros, esses registros indicam possíveis exceções operacionais.

-- Análise do impacto do tempo de entrega na avaliação

SELECT
    CASE
        WHEN tempo_entrega <= 7 THEN 'Entrega rápida'
        WHEN tempo_entrega BETWEEN 8 AND 15 THEN 'Entrega média'
        WHEN tempo_entrega BETWEEN 16 AND 30 THEN 'Entrega lenta'
        ELSE 'Entrega muito lenta'
    END AS faixa_entrega,
    COUNT(*) AS total_pedidos,
    ROUND(AVG(review_score), 2) AS media_avaliacao
FROM vw_base_analitica
GROUP BY faixa_entrega;

-- Entregas rápidas e médias mantiveram avaliações elevadas.
-- Porém, entregas muito lentas reduziram drasticamente a satisfação do cliente.

-- 3) Quais estados mais atrasam?

SELECT
    customer_state,
    COUNT(*) AS total_pedidos,
    SUM(CASE WHEN dias_atraso > 0 THEN 1 ELSE 0 END) AS pedidos_atrasados,
    ROUND(
        (SUM(CASE WHEN dias_atraso > 0 THEN 1 ELSE 0 END) * 100.0) / COUNT(*),
        2
    ) AS taxa_atraso_percentual
FROM vw_base_analitica
GROUP BY customer_state
ORDER BY taxa_atraso_percentual DESC;

-- A análise proporcional mostrou resultados diferentes da análise por volume absoluto.
-- Apesar de São Paulo possuir mais pedidos atrasados em quantidade,
-- Alagoas apresentou a maior taxa percentual de atraso.


-- 4) Quais categorias possuem pior avaliação?

SELECT
    product_category_name_english,
    COUNT(*) AS total_pedidos,
    ROUND(AVG(review_score), 2) AS media_avaliacao
FROM vw_base_analitica
WHERE product_category_name_english IS NOT NULL
GROUP BY product_category_name_english
HAVING COUNT(*) >= 30
ORDER BY media_avaliacao ASC;

-- Após considerar categorias com volume relevante de pedidos,
-- office_furniture(móveis de escritório) apresentou uma das menores médias de avaliação.

-- 5) Qual é o ticket médio dos pedidos?

SELECT
    ROUND(AVG(payment_value), 2) AS ticket_medio
FROM vw_base_analitica;

-- O ticket médio dos pedidos foi de 160.37


-- 6) O valor do pedido impacta a avaliação?

-- Exploração inicial dos valores dos pedidos

SELECT
    MIN(payment_value) AS menor_valor,
    MAX(payment_value) AS maior_valor,
    ROUND(AVG(payment_value), 2) AS media_valor
FROM vw_base_analitica;

-- Análise do impacto do valor do pedido na avaliação

SELECT
    CASE
        WHEN payment_value <= 100 THEN 'Baixo valor'
        WHEN payment_value BETWEEN 101 AND 300 THEN 'Médio valor'
        ELSE 'Alto valor'
    END AS faixa_valor,
    COUNT(*) AS total_pedidos,
    ROUND(AVG(review_score), 2) AS media_avaliacao
FROM vw_base_analitica
GROUP BY faixa_valor;

-- Pedidos de maior valor apresentaram avaliações ligeiramente menores.
-- Porém, o impacto foi menos significativo quando comparado aos fatores logísticos.