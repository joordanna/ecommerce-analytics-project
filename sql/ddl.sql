CREATE DATABASE pipeline_ecommerce;
USE pipeline_ecommerce;

CREATE TABLE comercial_base (
    order_id VARCHAR(50) PRIMARY KEY,
    order_purchase_timestamp DATETIME NOT NULL,
    payment_value DECIMAL(10,2) NOT NULL
);

CREATE TABLE logistica_base (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50) NOT NULL,
    order_purchase_timestamp DATETIME NOT NULL,
    order_delivered_customer_date DATETIME NULL,
    order_estimated_delivery_date DATETIME NOT NULL,
    order_status VARCHAR(20) NOT NULL,
    customer_state VARCHAR(5) NOT NULL,
    atraso BIT NOT NULL
);

CREATE TABLE experiencia_base (
    order_id VARCHAR(50) PRIMARY KEY,
    review_score FLOAT NOT NULL,
    product_category_name_english VARCHAR(100) NULL,
    order_delivered_customer_date DATETIME NULL,
    order_estimated_delivery_date DATETIME NOT NULL,
    dias_atraso FLOAT NULL,
    status_entrega BIT NOT NULL
);

--
SELECT COUNT(*) FROM comercial_base;
SELECT * FROM comercial_base LIMIT 5;
-- Importação validada via COUNT e amostragem


TRUNCATE TABLE logistica_base;

ALTER TABLE logistica_base 
MODIFY atraso TINYINT;

ALTER TABLE logistica_base 
MODIFY order_delivered_customer_date VARCHAR(50);
-- Coluna "atraso" ajustada para TINYINT para compatibilidade com CSV

SELECT COUNT(*) FROM logistica_base;

-- verificando se há duplicidade
SELECT order_id, COUNT(*) 
FROM logistica_base
GROUP BY order_id
HAVING COUNT(*) > 1;

-- verificando null em datas
SELECT COUNT(*) ;

-- verificando colunas de atraso
SELECT atraso, COUNT(*) 
FROM logistica_base
GROUP BY atraso;

SET SQL_SAFE_UPDATES = 0;

-- garantindo que vazio esteja nulo
UPDATE logistica_base
SET order_delivered_customer_date = NULL
WHERE order_delivered_customer_date = '';

SET SQL_SAFE_UPDATES = 1;

-- ajuste antes da importação de experiencia 
ALTER TABLE experiencia_base 
MODIFY order_delivered_customer_date VARCHAR(50),
MODIFY order_estimated_delivery_date VARCHAR(50),
MODIFY status_entrega TINYINT;

TRUNCATE TABLE experiencia_base;
SELECT * FROM experiencia_base;
SELECT COUNT(*) FROM experiencia_base;

DESCRIBE experiencia_base;

SET SQL_SAFE_UPDATES = 0;

UPDATE experiencia_base
SET 
    order_delivered_customer_date = NULLIF(TRIM(order_delivered_customer_date), ''),
    order_estimated_delivery_date = NULLIF(TRIM(order_estimated_delivery_date), '');
    
ALTER TABLE experiencia_base 
MODIFY order_delivered_customer_date DATETIME,
MODIFY order_estimated_delivery_date DATETIME;

SET SQL_SAFE_UPDATES = 1;

SELECT * FROM experiencia_base LIMIT 5;

SET SQL_SAFE_UPDATES = 0;

UPDATE experiencia_base
SET dias_atraso = DATEDIFF(
    order_delivered_customer_date,
    order_estimated_delivery_date
)
WHERE order_delivered_customer_date IS NOT NULL;

SET SQL_SAFE_UPDATES = 1;

