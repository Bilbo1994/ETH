-- Modele : fiat_backed_activity_per_day
-- Source  : ref('stablecoin_activity_per_day', v=2) -> modele marts/analytics/stablecoin_activity_per_day_v2
-- Role    : filtre l'activite stablecoin quotidienne sur le seul type "Fiat-Backed"

select
*
from {{ref('stablecoin_activity_per_day', v=2)}}
where
type = 'Fiat-Backed'