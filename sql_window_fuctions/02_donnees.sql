BEGIN;
DO $$
BEGIN
 IF current_database() <> 'atelier_fenetres' THEN
  RAISE EXCEPTION 'Connexion requise à atelier_fenetres';
 END IF;
END $$;
SET LOCAL search_path = public;

CREATE TABLE recettes_fiscales (
 id_recette integer PRIMARY KEY, date_encaissement date NOT NULL,
 region text NOT NULL, impot text NOT NULL, montant_fcfa integer
);
INSERT INTO recettes_fiscales
SELECT i, date '2024-01-01' + ((i-1)/5),
 (ARRAY['Dakar','Thiès','Saint-Louis','Kaolack','Ziguinchor','Fatick','Diourbel','Kolda','Louga','Matam','Kaffrine','Kédougou','Sédhiou','Tambacounda'])[1+i%14],
 (ARRAY['TVA','IS','IR','Droits d’enregistrement'])[1+(i/7+i)%4],
 CASE WHEN i%53<>0 THEN (10+i*73%301)*10000 END
FROM generate_series(1,3650) i;

CREATE TABLE ventes (
 id_ligne integer PRIMARY KEY, reference text, date_vente date,
 boutique text, client_id integer, montant_fcfa integer
);
INSERT INTO ventes
SELECT i,'V-'||i,date '2024-01-01'+(i-1)/6,
 'B-'||(1+i%9), CASE WHEN i%41<>0 THEN 1+i*17%211 END,
 (1+i*37%120)*500 FROM generate_series(1,4200) i;
-- Réimport partiel avec de nouveaux identifiants techniques.
INSERT INTO ventes
SELECT id_ligne+4200,reference,date_vente,boutique,client_id,montant_fcfa
FROM ventes WHERE id_ligne<=100;

CREATE TABLE employes (
 id_employe integer PRIMARY KEY, nom text, service text,
 embauche date, salaire_fcfa integer, prime_fcfa integer
);