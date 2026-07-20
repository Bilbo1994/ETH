{{ config(group = 'fraud_risk', access='private') }}

-- Modele : stg_fraud
-- Sources : ref('stg_transactions_enriched') -> modele staging/analytics/stg_transactions_enriched
--           ref('stg_contracts')             -> modele base/stg_contracts
-- Role    : croise les transactions de creation de contrat avec le bytecode deploye
--           pour reperer les contrats frauduleux (groupe fraud_risk, prive)

select
t.from_address,
c.bytecode,
count(c.bytecode) bytecode_count

from {{ref('stg_transactions_enriched')}} t

left join {{ref('stg_contracts')}} c 
on t.receipt_contract_address = c.address

where t.transaction_category='contract_creation'
and c.bytecode is not null

group by 1,2