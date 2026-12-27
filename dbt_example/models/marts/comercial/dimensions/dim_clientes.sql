-- DIMENSÃO (dim): descreve "quem, o quê, onde". Uma linha por cliente.
-- Serve para filtrar e agrupar os números das tabelas fato.
{{ config(tags=['comercial']) }}

select
    customer_id,       -- chave da dimensão
    nome_empresa,
    nome_contato,
    cidade,
    pais
from {{ ref('stg_customers') }}
