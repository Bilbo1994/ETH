{{ config(tags=['stablecoin'])}}

-- Modele : stg_token_transfers
-- Source  : source('eth', 'token_transfers') -> table eth.eth_schema.token_transfers
-- Role    : vue de staging qui expose telles quelles les colonnes de la table brute "token_transfers"

select
transaction_hash,
date,
token_address,
value

from {{ source('eth','token_transfers')}}