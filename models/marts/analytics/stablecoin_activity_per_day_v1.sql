
{{ config(tags=['stablecoin'], grants = {'+select': ['TESTER']})}}

-- Modele : stablecoin_activity_per_day (version 1)
-- Sources : ref('stg_token_transfers') -> modele base/stg_token_transfers
--           ref('Stablecoins')         -> seed seeds/Stablecoins.csv (referentiel des stablecoins)
-- Role    : agrege la valeur (en USD) des transferts de stablecoins par jour, token et type

select
t.date,
t.token_address,
s.type,
s.symbol,
{{ conversion('t.value', 's.decimals')}} as total_usd_value

from {{ ref('stg_token_transfers')}} t 

left join {{ ref('Stablecoins')}} s
on t.token_address = s.contract_address

where s.contract_address is not null

group by 
t.date,
t.token_address,
s.type,
s.symbol

