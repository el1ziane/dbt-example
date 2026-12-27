-- STAGING (stg): primeira camada sobre os dados brutos.
-- Seleciona e padroniza as colunas de uma única fonte, sem joins nem agregações.

-- config: define opções apenas deste modelo (as tags permitem rodar em grupo)
{{
    config(
        tags=['staging', 'northwind']
    )
}}

-- CTE (with): um bloco de consulta com nome, usado logo abaixo
with orders as (
    select
        order_id,          -- identificador do pedido
        customer_id,       -- cliente que fez o pedido
        employee_id,       -- funcionário que atendeu
        order_date,        -- data do pedido
        required_date,     -- data limite de entrega
        shipped_date,      -- data de envio (nula se ainda não saiu)
        ship_via,          -- transportadora
        freight,           -- valor do frete
        ship_name,
        ship_address,
        ship_city,
        ship_region,
        ship_postal_code,
        ship_country,
        -- coluna calculada: regra simples aplicada já na staging
        case
            when shipped_date is null then 'Pendente'
            else 'Enviado'
        end as status_envio
    -- source(): aponta para uma tabela declarada no sources.yml
    from {{ source('northwind', 'orders') }}
)

select * from orders
