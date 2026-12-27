-- DIMENSÃO: uma linha por produto, já com o nome da categoria
{{ config(tags=['comercial']) }}

select
    p.product_id,      -- chave da dimensão
    p.nome_produto,
    c.category_name as categoria,
    p.preco_unitario,
    p.fora_de_linha
from {{ ref('stg_products') }} as p
-- left join: mantém o produto mesmo que ele não tenha categoria
left join {{ source('northwind', 'categories') }} as c
    on p.category_id = c.category_id
