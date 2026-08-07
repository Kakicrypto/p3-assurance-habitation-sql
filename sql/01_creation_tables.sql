CREATE TABLE public.Region (
                Code_dep_code_commune VARCHAR(6) NOT NULL,
                reg_code INTEGER NOT NULL,
                reg_nom VARCHAR(26) NOT NULL,
                aca_nom VARCHAR(24) NOT NULL,
                dep_nom VARCHAR(43) NOT NULL,
                com_nom_maj_court VARCHAR(32) NOT NULL,
                dep_code VARCHAR(3) NOT NULL,
                dep_nom_num VARCHAR(49) NOT NULL,
                CONSTRAINT region_pk PRIMARY KEY (Code_dep_code_commune)
);
COMMENT ON COLUMN public.Region.aca_nom IS 'Nom complet de l''academie';
COMMENT ON COLUMN public.Region.dep_nom IS 'Nom complet du departement';
COMMENT ON COLUMN public.Region.com_nom_maj_court IS 'Nom de la commune';
COMMENT ON COLUMN public.Region.dep_code IS 'Numéro du departement';
COMMENT ON COLUMN public.Region.dep_nom_num IS 'Nom du departement et numero du departement entre parenthese';


CREATE TABLE public.Contrat (
                Contrat_ID INTEGER NOT NULL,
                No_voie INTEGER,
                B_T_Q CHAR(1),
                Type_de_voie VARCHAR(4),
                Voie VARCHAR(26),
                Code_dep_code_commune VARCHAR(6) NOT NULL,
                Code_postal INTEGER NOT NULL,
                Surface INTEGER NOT NULL,
                Type_local VARCHAR(11) NOT NULL,
                occupation VARCHAR(12) NOT NULL,
                Type_contrat VARCHAR(20) NOT NULL,
                Formule VARCHAR(9) NOT NULL,
                Valeur_declaree_biens VARCHAR(12) NOT NULL,
                Prix_cotisation_mensuel INTEGER NOT NULL,
                CONSTRAINT contrat_pk PRIMARY KEY (Contrat_ID)
);


ALTER TABLE public.Contrat ADD CONSTRAINT region_contrat_fk
FOREIGN KEY (Code_dep_code_commune)
REFERENCES public.Region (Code_dep_code_commune)
ON DELETE NO ACTION
ON UPDATE NO ACTION
NOT DEFERRABLE;
