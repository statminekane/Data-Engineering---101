WITH flux_par_jour AS (
    SELECT compte_id,
           DATE_TRUNC('month', horodatage)::date AS mois,
           horodatage::date AS jour,
           COUNT(id_operation) AS nb_operations,
           SUM(variation_fcfa) AS flux_journalier
    FROM operations_bancaires
    GROUP BY compte_id, mois, jour
),
historique AS (
    SELECT f.*,
           LAG(flux_journalier) OVER (
               PARTITION BY compte_id ORDER BY jour
           ) AS flux_precedent
    FROM flux_par_jour AS f
)
SELECT compte_id, mois, jour, nb_operations, flux_journalier,
       flux_precedent,
       flux_journalier - flux_precedent AS ecart_flux,
       SUM(flux_journalier) OVER mensuel AS flux_cumule_mensuel,
       ROUND(AVG(flux_journalier) OVER mensuel, 2) AS flux_moyen_cumule,
       ROUND(AVG(flux_journalier) OVER (
           PARTITION BY compte_id ORDER BY jour
           ROWS BETWEEN 2 PRECEDING AND CURRENT ROW
       ), 2) AS moyenne_mobile_3j
FROM historique
WINDOW mensuel AS (
    PARTITION BY compte_id, mois ORDER BY jour
    ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW
)
ORDER BY compte_id, jour;
