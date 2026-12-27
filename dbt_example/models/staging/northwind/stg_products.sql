-- STAGING: produtos, apenas com as colunas que serão usadas
{{ config(tags=['staging', 'northwind']) }}

select
    product_id,
    product_name as nome_produto,
    category_id,
    unit_price as preco_unitario,
    discontinued = 1 as fora_de_linha    -- transforma 0/1 em verdadeiro/falso
from {{ source('northwind', 'products') }}
