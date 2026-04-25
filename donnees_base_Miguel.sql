/* Table BENEVOLE */
INSERT INTO BENEVOLE (IdBenevole, NomBenevole, PrenomBenevole, DateNaissanceBenevole, AdresseBenevole, TelBenevole, MailBenevole, IdBenevole_Chef)
VALUES
    (1, "Lesley", "Alston","1983-06-4","4648 Phasellus Ave","05 37 65 14 67","felis@yahoo.ca", 3),
    (2, "Harding","Stevens","1995-12-20","Ap #658-9009 Mattis. Street","02 49 58 52 02","elit.pede@icloud.com", 1),
    (3, "Aurora" ,"Clayton","1996-12-9","Ap #430-2790 Adipiscing. Road","05 24 68 75 55","donec@aol.org", 1),
    (4, "Maggy" ,"Talley","1996-06-27","1371 Facilisis. Av.","02 81 51 91 52","molestie.sed@icloud.org", 3),
    (5, "Timon","Cain","1999-10-12","Ap #502-7226 In St.","03 56 01 57 40","nulla@aol.net", 2),
    (6,"Martina","Ciaran","1989-11-18","2516 Arcu Road","02 35 24 33 73","est.arcu.ac@google.ca", 10),
    (7,"Alden","Paki","1997-04-25","3662 Neque. Rd.","07 41 73 52 03","sem.mollis@outlook.edu", 5),
    (8,"Adele","Hakeem","2000-03-29","982-9035 Urna Road","02 14 21 53 43","nisi.a@icloud.net", 5),
    (9,"Freya","Merritt","1994-03-23","Ap #149-6942 Nec St.","07 66 83 51 75","amet.ultricies@aol.ca", 4),
    (10,"Kareem","Amanda","1999-10-24","8709 Metus Av.","09 66 89 92 46","sociis.natoque@yahoo.com", 1);

/* Table STOCK */
INSERT INTO STOCK (IdStock, TypeMarchandiseStock, QteDispo, LieuStock, DateEntreeStock)
VALUES
    (1, "Nourriture" , 100, "Entrepôt A", "2024-09-05"),
    (2, "Vêtements", 200, "Entrepôt A", "2024-01-02"),
    (3, "Matériel médical", 50, "Entrepôt A", "2024-05-04"),
    (4, "Produits hygiéniques", 120, "Entrepôt B", "2024-03-03"),
    (5, "Couvertures", 80, "Entrepôt B", "2024-12-27"),
    (6, "Eau potable", 300, "Entrepôt B", "2024-11-29"),
    (7, "Matelas", 60, "Entrepôt B", "2023-02-18"),
    (8, "Jouets", 40, "Entrepôt C", "2023-05-29");

/* Table PROJET */
INSERT INTO PROJET (IdProjet, NomProjet, TypeProjet, DateProjet)
VALUES
    (1, "Aide Alimentaire" , "Humanitaire" , "2024-01-10"),
    (2, "Construction d'École" , "Infrastructure" , "2024-08-25"),
    (3, "Reforestation" , "Environnemental" , "2024-09-17"),
    (4, "Soins Médicaux" , "Santé" , "2024-02-14"),
    (5, "Distribution d'Eau Potable" , "Humanitaire" , "2023-12-27"),
    (6, "Formation Professionnelle" , "Éducation" , "2023-12-28"),
    (7, "Reconstruction de Logements" , "Infrastructure" , "2022-12-29"),
    (8, "Soutien Psychologique" , "Social" , "2022-12-30");

/* Table BENEFICIARE */
INSERT INTO BENEFICIARE (IdBeneficiaire, NomBeneficiaire, PrenomBeneficiaire, AdresseBeneficiaire, TelBeneficiaire , MailBeneficiaire)
VALUES
    (1, "Wynne","Jeanette","9005 Feugiat St.","04 72 31 25 16" ,"imperdiet@hotmail.ca" ),
    (2, "Desiree","Fitzgerald","Ap #733-2766 Elementum, Road","07 80 39 60 31" ,"semper@hotmail.couk" ),
    (3, "Erica","Serena","Ap #878-878 Placerat Rd.","04 27 34 75 34" , "elit@aol.couk"),
    (4, "Leilani","Dieter","Ap #292-2355 Consectetuer St.","02 22 94 01 08" , "convallis@protonmail.couk"),
    (5, "Riley","Zephania","582-6534 Eros. Rd.","07 58 25 42 22" , "malesuada.fames@protonmail.com"),
    (6,"Camille","Abraham","9906 Et, Rd.","03 46 52 75 26","diam.dictum@protonmail.com"),
    (7,"Vincent","Barry","P.O. Box 541, 7602 Vitae Ave","02 42 02 28 08","ipsum.sodales.purus@icloud.org"),
    (8,"Sandra","Darrel","Ap #272-3915 Nulla Street","03 84 49 20 44","imperdiet@yahoo.net"),
    (9,"Charde","Harper","Ap #577-3014 Luctus, Av.","09 13 25 66 83","augue.id.ante@aol.org"),
    (10, "Fiona","Rogan", "6687 Mauris St.","07 56 05 11 82","maecenas@hotmail.couk");

/* Table COMMANDE */
INSERT INTO COMMANDE (IdCommande, DateCommande, MontantCommande, DescCommande, FactureCommande, IdBenevole)
VALUES
    (1, "2024-03-22", 250 , "Commande de fournitures alimentaires" , "facture 1", 1),
    (2, "2024-12-7", 180 , "Achat de vêtements pour les bénéficiaires" , "facture 2", 2),
    (3, "2024-10-6", 300 , "Matériel éducatif pour un projet scolaire" , "facture 3", 3),
    (4, "2024-11-15", 120, "Produits d'hygiène pour les bénéficiaires", "facture 4", 4),
    (5, "2024-08-30", 400, "Matériel médical pour un dispensaire", "facture 5", 5),
    (6, "2024-09-20", 90, "Couvertures pour une aide d'urgence", "facture 6", 6),
    (7, "2024-07-12", 150, "Jouets pour enfants dans un foyer", "facture 7", 7);

/* Table participe */
INSERT INTO participe (IdProjet, IdBenevole)
VALUES
    (1,3),
    (1,5),
    (3,8),
    (1,4),
    (2,4),
    (1,7),
    (2,7),
    (1,10),
    (2,10),
    (2,9),
    (7,5),
    (6,6),
    (1,2),
    (3,7),
    (8,7),
    (3,2),
    (4,2),
    (5,3),
    (6,3),
    (7,4),
    (8,4),
    (1,9),
    (4,4),
    (7,10),
    (4,8),
    (2,8),
    (5,9),
    (1,1),
    (2,1),
    (6,10);

/* Table bénéficie */
INSERT INTO bénéficie (IdBeneficiaire, IdProjet)
VALUES
    (3,5),
    (4,6),
    (3,3),
    (4,4),
    (5,5),
    (6,6),
    (1,1),
    (2,2),
    (10,4),
    (10,2),
    (1,3),
    (2,4),
    (7,7),
    (8,8),
    (4,1),
    (8,1),
    (10,1),
    (5,7),
    (6,8);
/* Table gère */
INSERT INTO gère (IdBenevole, IdStock)
VALUES
    (10,4),
    (4,4),
    (1,1),
    (2,2),
    (3,3),
    (8,8),
    (9,1),
    (5,5),
    (6,6),
    (7,7),
    (10,2);