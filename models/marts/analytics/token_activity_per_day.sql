{{ config(tags=['token'], alias=var('token_name_var')~'_activity_per_day' )}}

-- Modele : token_activity_per_day (alias dynamique via var('token_name_var'))
-- Source  : ref('stg_token_transfers') -> modele base/stg_token_transfers
-- Role    : agrege par jour la valeur convertie des transferts pour un seul token,
--           dont l'adresse et les decimales sont parametrees via var('token_address_var') / var('token_decimals_var')

select
t.date,
t.token_address,
{{ conversion('t.value', var('token_decimals_var')) }} as total_value

from {{ ref('stg_token_transfers')}} t 

where lower(t.token_address) = '{{ var("token_address_var")}}'

group by 
t.date,
t.token_address