# 🏡 Requêtes SQL — Base de données assurance habitation

Conception d'une base de données PostgreSQL (contrats d'assurance habitation en
France) et exploitation par 12 requêtes d'analyse métier.

![PostgreSQL](https://img.shields.io/badge/PostgreSQL-SQL-336791)

---

## 🎯 Contexte & méthodologie

1. **Découverte de la mission** — découverte des fichiers et des logiciels requis (Power Architect, DBeaver)
2. **Préanalyse des fichiers** — remplissage du dictionnaire de données, définition précise des tailles de variables
3. **Schéma relationnel** — modification du fichier fourni avec les données du dictionnaire
4. **Création de la base de données** — import et exécution de la requête SQL de création de table, correction des problèmes d'intégrité
5. **Création des requêtes demandées** — requêtes d'exercice et d'analyse, vérification des résultats et de leur cohérence

---

## 🛠️ Compétences mobilisées

- **Modélisation** : schéma relationnel à 2 tables (`Region`, `Contrat`), clé étrangère avec contrainte d'intégrité référentielle
- **SQL DDL** : création de tables avec commentaires de colonnes, contraintes de clé primaire/étrangère
- **Débogage de données** : diagnostic d'un problème d'intégrité référentielle (`LEFT JOIN ... WHERE ... IS NULL`), recherche manuelle des valeurs correctes, correction via `UPDATE`
- **SQL d'analyse** : 12 requêtes combinant jointures, agrégations, `GROUP BY`/`HAVING`, tris et classements

---

## 🔍 Vérification & correction d'intégrité

Un contrôle de cohérence (`LEFT JOIN` + `WHERE ... IS NULL`) a révélé **9 contrats**
sans correspondance entre leur clé étrangère et la table `Region` — tous liés à
des codes postaux DOM-TOM (97460, 97434, 97470). Une recherche manuelle a permis
de retrouver les bons codes commune (La Réunion : Saint-Paul, Saint-Benoît) et de
corriger les lignes concernées par `UPDATE`.

*(voir `sql/02_verification_correction.sql` — inclut la correction d'une erreur
de logique `AND`/`OR` détectée et corrigée par rapport à la version initiale de
la requête de correction)*

---

## 📊 Exemples de résultats

| Requête | Résultat |
|---|---|
| Nombre total de contrats | 30 335 |
| Contrats résidence principale | 25 620 |
| Cotisation mensuelle moyenne | 19,33 € |
| Top contrat par surface | 815 m² (contrat 104211) |
| Surface moyenne à Paris | ~51,7 m² |

*(voir `sql/03_requetes_analyse.sql` pour les 12 requêtes complètes, et
`docs/presentation_p3.pdf` pour l'ensemble des résultats détaillés)*

---

## 📁 Structure du projet

```
p3-assurance-habitation/
├── sql/
│   ├── 01_creation_tables.sql          # DDL : schéma Region / Contrat
│   ├── 02_verification_correction.sql  # diagnostic + correction d'intégrité
│   └── 03_requetes_analyse.sql         # 12 requêtes d'analyse métier
└── docs/
    └── presentation_p3.pdf             # support de présentation complet
```

---

Fait par [Kakicrypto](https://github.com/Kakicrypto) — projet de formation Data Analyst.
