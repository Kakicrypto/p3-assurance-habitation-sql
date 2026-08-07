-- 1. Lister les numéros de contrats (contrat_ID) avec leur surface pour le code postal 92100
select contrat_id, surface, code_postal
from public.contrat
where code_postal = 92100;

-- 2. Lister le nom des régions de France
select distinct reg_nom
from public.region;

-- 3. Combien existe-t-il de contrats sur les résidences principales ?
select count(*) as total_contrats
from public.contrat
where type_contrat = 'Residence principale';

-- 4. Quels sont les 5 contrats qui ont les surfaces les plus élevées ?
select contrat_id, surface 
from public.contrat
order by surface desc
limit 5;

-- 5. Quel est le prix moyen de la cotisation mensuelle ?
select round(AVG(prix_cotisation_mensuel), 2) as moyenne_cotisation
from public.contrat;

-- 6. Quel est le nombre de contrats pour chaque catégorie de prix de la valeur déclarée des biens ?
select valeur_declaree_biens, count(*) as nombre_contrats
from public.contrat
group by valeur_declaree_biens
order by nombre_contrats desc;

-- 7. Quel est le nombre de formules "integral" sur la région Pays de la Loire ?
select count(*) as integral_pays_de_la_loire
from public.contrat c
inner join public.region r on r.code_dep_code_commune = c.code_dep_code_commune
where r.reg_nom = 'Pays de la Loire' and c.formule = 'Integral';

-- 8. Lister les numéros de contrats avec le type de contrat et leur formule pour les maisons du département 71
select contrat_id, type_contrat, formule
from public.contrat c
left join public.region r on r.code_dep_code_commune = c.code_dep_code_commune
where r.dep_code = '71' and c.type_local = 'Maison';

-- 9. Quelle est la surface moyenne des contrats à Paris ?
select AVG(surface) as surface_moy
from public.contrat c
inner join public.region r on r.code_dep_code_commune = c.code_dep_code_commune
where r.com_nom_maj_court like 'PARIS%' and r.aca_nom = 'Paris';

-- 10. Classement des 10 départements où le prix moyen de la cotisation est le plus élevé
select dep_nom, round(AVG(prix_cotisation_mensuel),2) as moyenne_cotisation
from public.contrat c
inner join public.region r on r.code_dep_code_commune = c.code_dep_code_commune
group by dep_nom
order by moyenne_cotisation desc
limit 10;

-- 11. Liste des communes ayant eu au moins 150 contrats
select com_nom_maj_court, count(*) as nombre_contrats
from public.contrat c
inner join public.region r on r.code_dep_code_commune = c.code_dep_code_commune
group by com_nom_maj_court
having count(*)>= 150
order by nombre_contrats desc;

-- 12. Quel est le nombre de contrats pour chaque région ?
select reg_nom, count(*) as nombre_contrats
from public.contrat c
inner join public.region r on r.code_dep_code_commune = c.code_dep_code_commune
group by reg_nom
order by nombre_contrats desc;
