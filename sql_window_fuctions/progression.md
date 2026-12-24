Atelier PostgreSQL · Fonctions de fenêtre
33/33 exercices abordés (100 %) · Série finale 3/5 validés (60 %)
Les exercices supplémentaires sont suivis séparément.
- F4 en révision à la demande de l’apprenant. F5 corrigé sur demande. À revoir avec F4 en autonomie.
- Exercices réalisés — 01 avec indices, 02 sans assistance, 03 avec correction de la partie A, 04 et 05 avec indices, 06 avec indice sur le nom de table, 07 avec indices, 08 sans assistance, 09 avec indice, 10 avec indices, 11 avec indices sur le tri final, 12 avec indices, 13 avec correction fournie, 14 sans assistance, 15 avec indices, 16 avec indices, 17 sans assistance, 18 sans assistance, 19 avec indices, 20 avec indice, 21 avec indices, 22 avec correction fournie, 23 avec indices, 24 avec indices, 25 avec indice, 26 avec indices, 27 avec indices, 28 avec indices, F1 avec indices, F2 avec indices, F3 avec indices
- Réussis sans assistance — 02, 08, 14, 17 et 18
- Erreurs commises — accents graves autour des identifiants puis barre oblique inverse après l’alias. Ex. 03 — alias inaccessible et arrondis absents, OVER appliqué à ROUND. Ex. 04 — division entière et syntaxe de CAST. Ex. 05 — OVER mal placé ou absent. Ex. 06 — faute de frappe dans le nom de table. Ex. 07 — orthographe, arrondis et position de OVER. Ex. 09 — division entière dans les deux taux. Ex. 10 — compte omis ou mal nommé. Ex. 11 — tri final absent puis inversé. Ex. 12 — faute de frappe et tri final omis. Ex. 13 — colonne inconnue et confusion entre partition et tri.
- Notions acquises — somme et effectif globaux avec conservation du détail, écart à la moyenne avant arrondi, distinction entre zéro et NULL, contribution au total global, taux de complétude, somme par région, moyenne et écart par service, minimum, maximum et amplitude par station, contributions par boutique et au réseau, partition par compte et mois, cumul de fin de journée, cumul par transaction avec départage, cumul régional chronologique, minimum historique régional, numérotation par service avec départage, numérotation par récence avec départage décroissant, classement salarial avec et sans sauts de rang, filtrage des rangs après une CTE, mesure précédente par station, délai entre opérations successives par compte, comparaison mensuelle par région après agrégation, comparaison au mois suivant par boutique, solde par compte avec départage des opérations simultanées, moyenne cumulée et écart avant arrondi, cumul annuel par région après agrégation mensuelle, somme et moyenne cumulées sur les mêmes mois, moyenne mobile sur trois observations par station, première et dernière variation par compte avec départage, fenêtre nommée sur sept jours
- Notions à revoir — identifiants PostgreSQL et noms des colonnes calculées, portée des alias et précision des calculs, division entière, position de OVER dans les calculs imbriqués, périmètre des fenêtres par compte et par mois, exercice 13 à refaire seul, signe et base du taux d’évolution, remise à zéro annuelle en autonomie, exercice 29 corrigé, reprise intégrée à F5
- Exercices supplémentaires — 03-C validé avec indice de ponctuation, 05-A validé avec indices de rédaction, 07-A validé avec indice orthographique, 16-A validé sans assistance, 19-A validé avec indice, 21-A correction fournie sur demande
Journal des tentatives
Exercice	Tentative	Résultat	Indice reçu	Lisibilité	Point à retravailler
01	1	42601	Délimiteurs des identifiants	Espacement irrégulier	Nom du total et identifiants
01	2	42601, position 103	Fin de ligne	Espacement irrégulier	Alias et barre oblique inverse
01	3	Validé après décodage du formatage supposé, 3 650 lignes	Indices précédents	Alias explicite	Distinguer balisage et SQL
02	1	Validé, 1 200 employés dont 400 avec prime NULL	Aucun	Alias clair	Aucune erreur
03	1	42703	Portée des alias	Noms explicites, ligne longue	Arrondis et réutilisation de la moyenne
03	2	42601 puis 42703 sans la barre inverse	Sous-requête	Séparer les calculs	Portée de l’alias et arrondi de la moyenne
03	3	42601 puis 42809 sans la barre inverse	Rôle de chaque fonction	Séparer les expressions	Position de OVER et portée de l’alias
03-A	1	42601 puis 42809 sans la barre inverse	Repartir de la moyenne initiale	Alias clair	OVER rattaché à ROUND
03-A	2	42601 puis 42809 sans la barre inverse	Distinguer les deux OVER	Alias clair	AVG correctement fenêtré, ROUND aussi par erreur
03-B	1	03 validé, 4 380 lignes conformes	Correction de 03-A fournie	Indentation claire	Consolider sur les primes
03-C	1	42601	Comparer la ponctuation des alias	Calculs bien séparés	Virgule avant AS
03-C	2	Validé, 1 200 écarts conformes	Ponctuation à la tentative 1	Espacement à harmoniser	Aucun calcul à corriger
04	1	4 300 contributions à zéro	Types des opérandes	Alias clairs, ligne longue	Division entière
04	2	Erreur de syntaxe dans CAST	Séparateur avant le type	Ligne longue	Conversion décimale
04	3	Validé, 4 300 contributions exactes	Indices précédents	Aérer les calculs	Effet des arrondis
05	1	Erreur de syntaxe	Rattachement de OVER et division entière	Colonnes séparées	Fenêtrer chaque agrégat
05	2	42803	Comparer les comptages du taux et des montants manquants	Colonnes séparées	Deux agrégats ordinaires dans le taux
05	3	Erreur près de OVER	Comparer avec montants_renseignes	Aérer le taux	OVER après CAST
05	4	Validé, 3 650 lignes conformes	Indices précédents	Alias clairs	Aérer le calcul du taux
05-A	1	Erreur de syntaxe	Vérifier les parenthèses et le nom du montant	Calculs séparés	Premier arrondi et nom de colonne
05-A	2	Validé, 4 300 lignes conformes	Indices précédents	Calculs séparés	Harmoniser les espaces
06	1	Table introuvable	Relire le nom après FROM	Colonnes alignées et alias clair	Orthographe de la table
06	2	Validé, 14 régions et 3 650 lignes conformes	Orthographe uniquement	Alias explicite, colonnes alignées	Aucun calcul à corriger
07	1	Erreur de syntaxe	Relire le mot avant BY	Alias explicites	Orthographe et deux arrondis
07	2	OVER appliqué à ROUND	Comparer les deux calculs	Alias clairs	Position de OVER dans l’écart
07	3	Validé, 1 200 écarts conformes	Indices précédents	Alias clairs	Harmoniser les espaces
07-A	1	Erreur de syntaxe	Relire le mot précédant BY	Alias clairs	Orthographe dans les deux fenêtres
07-A	2	Erreur près de BY	Comparer les deux fenêtres	Alias clairs	Orthographe dans moyenne_boutique
07-A	3	Validé, 4 300 écarts conformes	Orthographe uniquement	Alias clairs	Espacement
08	1	Validé, 4 380 lignes conformes	Aucun	Alias clairs	Couper la ligne avant la soustraction
09	1	Deux CA corrects, deux contributions à zéro	Types avant division	Garder chaque alias avec AS	Division entière
09	2	Validé, 8 600 pourcentages conformes	Division entière à la tentative 1	Alias explicites	Garder AS et son alias ensemble
10	1	Mois correct, comptes mélangés	Comparer les périmètres	Alias clairs	Partitionnement à plusieurs critères
10	2	Colonne compte inconnue	Comparer les trois fenêtres mensuelles	Aligner les critères	Identifiant du compte et périmètre du comptage
10	3	Colonne inconnue dans la dernière fenêtre	Vérifier la première et la dernière fenêtre	Aligner les critères	Comptage par compte et par mois
10	4	Validé sur 1 puis 17 mois, 5 000 lignes par test	Indices précédents	Aligner les alias	Revoir les partitions multiples
11	1	Tri final non garanti	Distinguer calcul et affichage	Colonnes claires	Ordre des ventes de même date
11	2	Cumuls corrects, dates décroissantes	Vérifier le sens du tri final	Tri lisible	Chronologie demandée
11	3	Validé, 700 cumuls et ordre conformes	Tri final	Clair	Distinguer calcul et affichage
12	1	Erreur de syntaxe	Relire le mot avant BY et le tri final	Colonnes distinctes	Orthographe et ordre de restitution
12	2	Erreur près de BY	Comparer les deux mots de tri	Tri final correct	Orthographe dans OVER
12	3	Validé, 4 300 cumuls conformes	Orthographe et tri final	Alias clair	Séparer les clés de tri
13	1	Erreur 42703	Colonne compte inconnue, fenêtre globale et tri mensuel	Alias clair	Distinguer partition et ordre chronologique
13	2	À reprendre	Compteur global et ex æquo	Tri final correct, alias clair	Partition et départage dans la fenêtre
13	Correction	Fournie sur demande	À refaire	—	Comptage par compte
14	1	3 650 cumuls corrects	Aucune	Alias précis	Aérer la fenêtre
15	1	À reprendre	Montants NULL conservés et dates non départagées	Alias clair	Filtrage et ordre de la fenêtre
15	2	À reprendre	Dates non départagées	Filtre correct et alias clair	Ordre de calcul et ordre d’affichage
15	3	Validé avec indices, 3 582 minima corrects	Aucune	Alias clair	Départage vérifié
16	1	À reprendre	Fenêtre absente, tri final incomplet	Alias clair	Numérotation par service
16	2	À reprendre	Numérotation globale, départage et tri final absents	Alias clair	Partition par service
16	3	À reprendre	Clauses inversées et identifiant dans la partition	Tri final correct	Groupe et départage
16	4	À reprendre	1 200 partitions individuelles	Ordre des clauses corrigé	Distinguer groupe et départage
16	5	Validé avec indices, 1 200 numéros corrects	Aucune	Alias clair	Consolider avec 16-A
16-A	1	Validé sans assistance, 4 300 numéros corrects	Aucune	Alias clair	Départage acquis
17	1	Validé sans assistance, 5 000 numéros corrects	Aucune	Alias clair	Tri décroissant maîtrisé
18	1	Validé sans assistance, 2 400 rangs corrects	Aucune	Alias clairs	Ex æquo préservés
19	1	À reprendre	Fonction de fenêtre dans WHERE, filtre NULL absent	Alias clair	Filtrer avant et après le classement
19	2	À reprendre	NULL non exclus et tri final non garanti	Filtrage du rang correct	Nommer la CTE plus précisément
19	3	À reprendre	NULL exclus trop tard, tri extérieur absent	Alias clair	Séparer les filtres
19	4	À reprendre	AND superflu et tri extérieur absent	Filtres bien répartis	Distinguer tri de fenêtre et affichage
19	5	Validé avec indices, 323 ventes conformes	Aucune	Préciser le nom de la CTE	Consolider avec 19-A
19-A	1	À reprendre	Primes NULL classées premières	Tri final correct	Filtrer avant le classement
19-A	2	Validé avec indice, 93 employés	Aucune	Préciser le nom de la CTE	Filtrage avant classement
20	1	À reprendre	Argument manquant dans LAG	Alias clair et tris corrects	Valeur à décaler
20	2	Validé avec indice, 4 380 valeurs conformes	Aucune	Alias clair	Ligne précédente et veille calendaire
21	1	À reprendre	Deux noms de colonnes et ordre de fenêtre	CAST superflu	Chronologie puis départage
21	2	À reprendre	Fenêtres différentes, partition par identifiant unique	Tri final correct	Même chronologie par compte
21	3	À reprendre	Partition par horodatage	Fenêtres cohérentes	Groupe, chronologie et départage
21	4	À reprendre	Horodatages identiques non départagés	Partition correcte, CAST superflu	Ordre déterministe
21	5	Validé avec indices, 5 000 lignes conformes	Aucune	CAST superflu	Consolider avec 21-A
22	1	À reprendre	Nom de CTE, fenêtre incomplète, dénominateur, écart et arrondi	Tri final correct	Base de variation
22	2	À reprendre	Nom de CTE, fenêtre incomplète, écart absent	Pourcentage corrigé	Départage et fermeture de la fenêtre
22	3	À reprendre	Espace dans le nom de CTE et écart absent	Fenêtre corrigée	Vérifier les colonnes de sortie
22	4	À reprendre	Espace dans le nom de CTE et alias réutilisé dans le même SELECT	Écart explicite	Portée des alias
22	5	À reprendre	Nom de CTE, alias hors portée, salaire précédent absent du résultat	Colonnes explicites	Distinguer calcul et affichage
22	6	À compléter	Salaire précédent absent du résultat	CTE et calculs corrects	Vérifier la projection finale
22	Correction	Fournie sur demande	Calculs déjà corrects	8 colonnes vérifiées	Portée des alias
23	1	À reprendre	Agrégation mensuelle absente, ratio au lieu de la variation	Alias clairs	Une ligne par région et par mois avant LAG
23	2	À reprendre	Année perdue, total mensuel absent, pourcentage incomplet	Écart correct	Agréger avant LAG
23	3	À reprendre	Parenthèse en trop, cumul au lieu du total mensuel, LAG prématuré	Alias clairs	Regrouper avant de comparer
23	4	À reprendre	Total mensuel absent avant LAG, fenêtre vide	Mois corrigé	Produire une ligne par région et par mois
23	5	Étape 1 validée, 336 totaux conformes	Tri à prévoir en sortie	Alias clairs	Comparer les mois consécutifs
23	6	Étape 2 à reprendre	Chronologie absente de la fenêtre	CTE et tri final corrects	Ordre de calcul de LAG
23	7	Étape 2 validée, 336 lignes conformes	Aucune	Alias clairs	Calculer la croissance
23	8	Étape 3 en cours	Alias indisponible (42703), ratio brut et alias final absent	Protection contre zéro correcte	Portée des alias et pourcentages
23	9	Étape 3 en cours	WITH répété, virgule en trop, portée de l’alias, ratio brut	Préciser le nom de la deuxième CTE	Enchaînement des CTE et croissance_pct
23	10	Étape 3 en cours	Virgule avant FROM et ratio non converti	Portée des alias corrigée	Convertir avant arrondi
23	11	Validé avec indices, 336 lignes conformes	Aucune	Deux CTE bien séparées	Refaire sur les ventes
24	1	En cours	EXTRACT, regroupement incomplet et base du taux	LEAD bien ordonné	Mois avec année et valeur de départ
24	2	En cours	Signe inversé du taux	CTE bien structurées	Vérifier la cohérence avec l’écart
24	3	Validé avec indices, 207 lignes conformes	Aucune	CTE claires	Refaire le taux en autonomie
25	1	En cours	Horodatages identiques non départagés dans la fenêtre	Colonnes explicites	Distinguer ordre de calcul et affichage
25	2	Validé avec indice, 5 000 soldes corrects	Aucune	Tri cohérent et colonnes explicites	Reproduire le départage en autonomie
26	1	En cours	Colonne mal orthographiée et arrondi prématuré	CTE pertinente	Garder la précision avant soustraction
26	2	En cours	Alias final manquant	Arrondi au bon niveau	Nommage des colonnes calculées
26	3	Validé avec indices, 4 380 lignes conformes	Aucune	Colonnes explicites	Conserver la précision intermédiaire
27	1	En cours	EXTRACT, montant absent, agrégation mensuelle manquante, cumul sans remise à zéro	Tri final correct	Distinguer regroupement et fenêtre
27	2	En cours	Cumul répété par encaissement et absence de remise à zéro annuelle	Première CTE correcte	Agréger avant de cumuler
27	3	En cours	Sélection du montant brut et regroupement incomplet	Somme classique pertinente	Choisir les dimensions mensuelles
27	4	En cours	Regroupement incomplet (42803)	Colonnes explicites	Vérifier les dimensions de regroupement
27	5	Agrégation mensuelle validée	Cumul par année entière sans remise à zéro	CTE claires	Distinguer partition et ordre mensuel
27	6	En cours	Cumul continu entre années	Ordre mensuel correct	Définir la remise à zéro annuelle
27	7	Validé avec indices, 336 lignes conformes	Aucune	Année redondante dans le tri de la fenêtre	Répéter sur les ventes
28	1	En cours	Montant brut sélectionné, year inconnu, moyenne sans remise à zéro ni arrondi	CTE distinctes	Granularité et cohérence des fenêtres
28	2	En cours	Regroupement par montant et moyenne sur plusieurs années	Alias et arrondi corrigés	Une ligne par mois et boutique, reprise en janvier
28	3	En cours	Moyenne sans remise à zéro annuelle	Granularité corrigée	Comparer les partitions des deux fenêtres
28	4	Validé avec indices, 207 lignes conformes	Aucune	Année redondante dans le tri interne	Répéter par compte et par jour
29	1	En cours	Virgule finale, nb_operations perdu, cumul avant agrégation, mois et arrondi oubliés	Dates correctes	Agréger les opérations par jour avant les fenêtres mensuelles
29	2	En cours	Colonnes individuelles dans le regroupement journalier, cumul prématuré	Arrondi corrigé	Agréger les deux indicateurs ensemble
29	Correction	Fournie sur demande, à refaire	—	Deux CTE	Agrégation journalière puis cumul mensuel
F1	1	En cours	Point-virgule prématuré, source absente et stations mélangées	Bornes et arrondis corrects	Partition par station
F1	2	En cours	Source absente de la CTE	Partition et ponctuation corrigées	Identifier la source du SELECT interne
F1	3	Validé avec indices, 4 380 lignes conformes	Aucune	Arrondis en sortie	Revoir les bornes sur une période complète
F2	1	En cours	Ex æquo non départagés et borne finale implicite	CTE et écart clairs	Ordre déterministe et fin de partition
F2	2	Validé avec indices, 5 000 lignes conformes	Aucune	CTE claire	Retenir la borne finale explicite
F3	1	En cours	Température absente du résultat et moyenne non arrondie	Fenêtre nommée bien réutilisée	Vérifier les colonnes finales
F3	2	En cours	OVER appliqué à ROUND, température absente en sortie	Fenêtre nommée correcte	Arrondir après le calcul de la moyenne
F3	3	En cours	Température absente du résultat final	Arrondi corrigé	Contrôler les neuf colonnes
F3	4	Validé avec indices, 4 380 lignes conformes	Aucune	Fenêtre partagée et arrondi en sortie	Vérifier les colonnes finales
F4	1	En cours	Source absente, doublons conservés, classement par date, seuil et tri final	Filtrage externe pertinent	Distinguer référence et boutique
F4	2	En cours	CTE fermée avant la numérotation, source absente, jour inconnu	Filtre externe pertinent	Une ligne par référence avant le classement
F4	3	En cours	Faute dans EXTRACT, parenthèse prématurée, jour prioritaire, sortie à revoir	Partition par référence et filtre corrects	Conserver la date complète et les six colonnes
F4	4	Déduplication correcte	Rang technique en sortie	Tri par identifiant pertinent	Sélectionner les six colonnes métier
F4	5	À corriger	Deux noms de colonnes fusionnés	Déduplication	Vérifier les séparateurs
F4	6	Étape 1 validée avec aide	Aucune	4 200 références uniques et six colonnes	Classement par boutique
F4	7	Étape 2 en cours	Déduplication et filtre NULL absents, rang et tri final oubliés	Départage correct	Enchaîner les deux classements
F4	8	Étape 2 en cours	V-81 et V-94 incorrectes	Rang, départage et tri corrects	Dédupliquer avant le filtre NULL et le classement
F4	Corrigé	Correction fournie sur demande	Déduplication omise	Classement par boutique	Refaire en autonomie
F5	1	En cours	Source, déclaration de CTE, alias, cumul mensuel	Fenêtre de trois lignes	Une ligne par compte et jour avant les calculs
F5	2	En cours	5 000 lignes au lieu de 350, cumul mensuel incorrect	Syntaxe corrigée	Agrégation quotidienne
F5	3	En cours	ORDER superflu et colonnes individuelles après regroupement	Agrégats journaliers pertinents	Distinguer entrées et sorties de la CTE
F5	4	En cours	Regroupement par opération, variation brute en sortie	Fenêtres mensuelles correctes à la lecture	Une ligne par compte et jour
F5	5	En cours	Regroupement par montant et identifiant brut en sortie	Fenêtres inchangées	Distinguer clés et mesures
F5	6	Corrigé fourni	5 000 lignes au lieu de 350, regroupement par montant	Fenêtres mensuelles	Agréger avant les fenêtres
Parcours
Numéros	Série	Validés
01–05	OVER()	5/5
06–10	PARTITION BY	5/5
11–15	ORDER BY dans OVER()	5/5
16–17	ROW_NUMBER()	2/2
18–19	RANK() et DENSE_RANK()	2/2
20–24	LAG() et LEAD()	5/5
25–28	Sommes et moyennes cumulées	4/4
F1	Moyenne mobile sur trois jours et écart	1/1
F2	FIRST_VALUE et LAST_VALUE sur une période complète	1/1
F3	Clause WINDOW et indicateurs mobiles	1/1
F4	Déduplication et Top N par groupe	0/1
F5	Synthèse bancaire en autonomie, reprise du 29	0/1
Le parcours révisé conserve les 28 exercices traités. Les cinq derniers remplacent la suite du programme initial. Le journal conserve la numérotation historique.