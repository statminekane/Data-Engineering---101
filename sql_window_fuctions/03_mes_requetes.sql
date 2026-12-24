-- Historique des requêtes originales, par exercice et par tentative.
-- Historique des requêtes originales, par exercice et par tentative.
-- Exercice 01 · Tentative 1 · SQLSTATE 42601
select `id_recette`, `date_encaissement` , `region` , impot, montant_fcfa, sum(montant_fcfa) over()
from recettes_fiscales;
-- Exercice 01 · Tentative 2 · SQLSTATE 42601
select id_recette, date_encaissement , region , impot, montant_fcfa, sum(montant_fcfa) over() as total\
from recettes_fiscales;
-- Exercice 01 · Tentative 3 · Message original avec balisage
&#x20;select id_recette, date_encaissement , region , impot, montant_fcfa, sum(montant_fcfa) over() as `total_national_fcfa`\
from recettes_fiscales;
-- Exercice 02 · Tentative 1 · Validé sans assistance
select id_employe, nom, service, salaire_fcfa, count(id_employe) over() as effectif_total
from employes;
-- Exercice 03 · Tentative 1 · SQLSTATE 42703
select id_mesure, station, jour, temperature_c, avg(temperature_c) over() as moyenne_globale, (temperature_c - moyenne_globale) as ecart_temperature
from mesures
-- Exercice 03 · Tentative 2
select id_mesure, station, jour, temperature_c, avg(temperature_c) over() as moyenne_globale, round(temperature_c - moyenne_globale,2) as ecart_temperature\
from mesures
-- Exercice 03 · Tentative 3
select id_mesure, station, jour, temperature_c, round(avg(temperature_c),2) over() as moyenne_globale, round(temperature_c - moyenne_globale,2) over() as ecart_temperature\
from mesures
-- Étape 03-A · Tentative 1
select id_mesure, station, jour, temperature_c, round(avg(temperature_c),2) over() as moyenne_globale\
from mesures
-- Étape 03-A · Tentative 2
select id_mesure, station, jour, temperature_c, round(avg(temperature_c) over(),2) over() as moyenne_globale\
from mesures
-- Exercice 03-B · Validé avec assistance sur 03-A
SELECT
    id_mesure,
    station,
    jour,
    temperature_c,
    ROUND(AVG(temperature_c) OVER(), 2) AS moyenne_globale,
    ROUND(temperature_c - AVG(temperature_c) OVER(),2) as ecart_temperature
FROM mesures;