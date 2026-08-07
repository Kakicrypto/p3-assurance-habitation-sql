-- Vérification de l'intégrité de la base : recherche des contrats dont la
-- clé étrangère (code_dep_code_commune) n'a pas de correspondance dans la table Region
select Contrat_ID, c.Code_dep_code_commune, Code_postal, r.Code_dep_code_commune
from Contrat c
left join Region r on r.Code_dep_code_commune = c.Code_dep_code_commune
where r.Code_dep_code_commune is null
order by c.Code_postal;

-- Constat : 9 lignes sans correspondance, toutes sur des codes postaux DOM-TOM
-- (97460, 97434, 97470). Recherche manuelle des codes commune/région corrects :

select com_nom_maj_court, Code_dep_code_commune
from Region
where com_nom_maj_court LIKE '%PAUL%' and aca_nom = 'La Réunion';
-- -> ST PAUL : 974415

select com_nom_maj_court, Code_dep_code_commune
from Region
where com_nom_maj_court LIKE '%BENOIT%' and aca_nom = 'La Réunion';
-- -> ST BENOIT : 974410

-- Correction des lignes orphelines
-- NB : la version d'origine de cette requête contenait une erreur logique
-- (`where code_dep_code_commune = '97460' and code_dep_code_commune = '97434'`,
-- une condition toujours fausse puisqu'une même colonne ne peut valoir deux
-- choses à la fois sur une même ligne). Corrigé en `or`, qui reflète l'intention
-- réelle : mettre à jour les lignes portant l'un OU l'autre code erroné.
update Contrat c
set code_dep_code_commune = '974415'
where code_dep_code_commune = '97460' or code_dep_code_commune = '97434';

update Contrat c
set code_dep_code_commune = '974410'
where code_dep_code_commune = '97470';
