WITH operations AS (
    SELECT compte_id, id_operation,
           DATE_TRUNC('month', horodatage)::date AS mois,
           horodatage::date AS jour, variation_fcfa
    FROM operations_bancaires
),
calcul_operations AS (
    SELECT compte_id, mois, jour,
           COUNT(id_operation) AS nb_operations,
           SUM(variation_fcfa) AS flux_journalier
    FROM operations
    GROUP BY compte_id, mois, jour
)
SELECT compte_id, mois, jour, nb_operations, flux_journalier,
       SUM(flux_journalier) OVER (
           PARTITION BY compte_id, mois ORDER BY jour
       ) AS flux_cumule_mensuel,
       ROUND(AVG(flux_journalier) OVER (
           PARTITION BY compte_id, mois ORDER BY jour
       ), 2) AS flux_moyen_cumule
FROM calcul_operations
ORDER BY compte_id, mois, jour;
