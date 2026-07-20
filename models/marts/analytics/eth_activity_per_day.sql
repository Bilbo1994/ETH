{{ config(materialized ='table', tags =['daily'])}}

-- Modele : eth_activity_per_day
-- Source  : ref('stg_transactions_enriched') -> modele staging/analytics/stg_transactions_enriched
-- Role    : agrege le nombre et le volume (en ETH) de transactions par jour et par categorie

select

date,
transaction_category,
count(*) as tx_count,
{{ conversion('value', '18') }} as sum_eth_ethereum

from {{ ref('stg_transactions_enriched') }}

group by 
date,
transaction_category
