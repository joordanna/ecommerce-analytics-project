-- VALIDAÇÃO - COMERCIAL

-- Conferência inicial após importação
SELECT COUNT(*) FROM comercial_base;
SELECT * FROM comercial_base LIMIT 5;


-- ETL - LOGISTICA

-- Preparação para nova carga
TRUNCATE TABLE logistica_base;

-- Ajustes de tipo para compatibilidade com CSV
ALTER TABLE logistica_base 
MODIFY atraso TINYINT;

ALTER TABLE logistica_base 
MODIFY order_delivered_customer_date VARCHAR(50);

-- Limpeza de dados
SET SQL_SAFE_UPDATES = 0;

UPDATE logistica_base
SET order_delivered_customer_date = NULL
WHERE order_delivered_customer_date = '';

SET SQL_SAFE_UPDATES = 1;

-- Validações
SELECT COUNT(*) FROM logistica_base;

-- Verificar duplicidade de pedidos
SELECT order_id, COUNT(*) 
FROM logistica_base
GROUP BY order_id
HAVING COUNT(*) > 1;

-- Distribuição da variável atraso
SELECT atraso, COUNT(*) 
FROM logistica_base
GROUP BY atraso;


-- ETL - EXPERIENCIA

-- Ajustes temporários para importação
ALTER TABLE experiencia_base 
MODIFY order_delivered_customer_date VARCHAR(50),
MODIFY order_estimated_delivery_date VARCHAR(50),
MODIFY status_entrega TINYINT;

-- Preparação para carga
TRUNCATE TABLE experiencia_base;

-- Validação inicial
SELECT COUNT(*) FROM experiencia_base;
DESCRIBE experiencia_base;

-- Limpeza de dados
SET SQL_SAFE_UPDATES = 0;

UPDATE experiencia_base
SET 
    order_delivered_customer_date = NULLIF(TRIM(order_delivered_customer_date), ''),
    order_estimated_delivery_date = NULLIF(TRIM(order_estimated_delivery_date), '');

-- Conversão de tipos
ALTER TABLE experiencia_base 
MODIFY order_delivered_customer_date DATETIME,
MODIFY order_estimated_delivery_date DATETIME;

-- Cálculo de métrica
UPDATE experiencia_base
SET dias_atraso = DATEDIFF(
    order_delivered_customer_date,
    order_estimated_delivery_date
)
WHERE order_delivered_customer_date IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;

-- Validação final
SELECT * FROM experiencia_base LIMIT 5;
SELECT COUNT(*) FROM experiencia_base;