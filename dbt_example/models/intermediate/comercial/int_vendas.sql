-- INTERMEDIATE (int): passo entre a staging e os marts, onde ficam os cálculos e regras.
-- Neste projeto a camada é "ephemeral" (ver dbt_project.yml): não vira tabela no banco,
-- o dbt copia o SQL como CTE dentro dos modelos que a usam.
{{
    config(
        tags=['comercial']
    )
}}

with orders as (
    select
        extract(month from order_date) as mes,
        extract(year from order_date) as ano,
        freight as total_frete
    -- ref(): aponta para outro modelo e cria a dependência entre eles
    from {{ ref('stg_orders') }}
),

vendas as (
    select
        mes,
        ano,
        sum(total_frete) as total_frete    -- soma o frete de cada mês
    from orders
    group by mes, ano
)

select * from vendas
