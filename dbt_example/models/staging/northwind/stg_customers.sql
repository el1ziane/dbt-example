-- STAGING: clientes, apenas com as colunas que serão usadas
{{ config(tags=['staging', 'northwind']) }}

select
    customer_id,
    company_name as nome_empresa,    -- renomear colunas é típico da staging
    contact_name as nome_contato,
    city as cidade,
    country as pais
from {{ source('northwind', 'customers') }}
