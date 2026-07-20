{{config(materialized='view')}}

-- Modele : stg_contracts
-- Source  : source('eth', 'contracts') -> table eth.eth_schema.contracts
-- Role    : vue de staging qui expose telles quelles les colonnes de la table brute "contracts"

select
address,
block_number,
block_timestamp,
bytecode,
date,
last_modified

from {{ source('eth', 'contracts')}}
