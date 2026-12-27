-- FATO (fct): tabela com os números do negócio (medidas), pronta para análise.
-- Aqui há uma linha por mês e ano, com o total de frete.
-- docs.node_color: cor do modelo no gráfico de linhagem (dbt docs)
{{
    config(
        tags=['comercial'],
        docs={'node_color': 'red'}
    )
}}

with vendas as (
    select * from {{ ref('int_vendas') }}
)

select * from vendas
