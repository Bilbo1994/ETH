{{ config(group = 'fraud_risk', access='private') }}

-- Modele : confirmed_frauds
-- Source  : ref('stg_transactions_enriched') -> modele staging/analytics/stg_transactions_enriched
-- Role    : filtre les transactions liees a des adresses suspectes confirmees comme frauduleuses
--           (groupe fraud_risk, prive)

select
*
from {{ ref('stg_transactions_enriched')}}

where from_address in ('0x80d04079ffc53eb14edbeeb37279d126f45552df', '0x80d04079ffc53eb14edbeeb37279d126f45552df')