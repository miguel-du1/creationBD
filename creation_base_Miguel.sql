DROP TABLE IF EXISTS gère;
DROP TABLE IF EXISTS bénéficie;
DROP TABLE IF EXISTS participe;
DROP TABLE IF EXISTS COMMANDE;
DROP TABLE IF EXISTS BENEFICIARE;
DROP TABLE IF EXISTS PROJET;
DROP TABLE IF EXISTS STOCK;
DROP TABLE IF EXISTS BENEVOLE;

CREATE TABLE BENEVOLE(
   IdBenevole INTEGER PRIMARY KEY,
   NomBenevole VARCHAR(50) NOT NULL,
   PrenomBenevole VARCHAR(50) NOT NULL,
   DateNaissanceBenevole DATE NOT NULL,
   AdresseBenevole VARCHAR(255) NOT NULL,
   TelBenevole VARCHAR(15) NOT NULL, 
   MailBenevole VARCHAR(255) NOT NULL, 
   IdBenevole_Chef INTEGER,
   FOREIGN KEY(IdBenevole_Chef) REFERENCES BENEVOLE(IdBenevole)
);

CREATE TABLE STOCK(
   IdStock INTEGER PRIMARY KEY,
   TypeMarchandiseStock VARCHAR(50) NOT NULL,
   QteDispo INTEGER NOT NULL CHECK (QteDispo >= 0),
   LieuStock VARCHAR(100) NOT NULL,
   DateEntreeStock DATE NOT NULL 
);

CREATE TABLE PROJET(
   IdProjet INTEGER PRIMARY KEY,
   NomProjet VARCHAR(50) NOT NULL,
   TypeProjet VARCHAR(50) NOT NULL,
   DateProjet DATE NOT NULL 
);

CREATE TABLE BENEFICIARE(
   IdBeneficiaire INTEGER PRIMARY KEY,
   NomBeneficiaire VARCHAR(50) NOT NULL,
   PrenomBeneficiaire VARCHAR(50) NOT NULL,
   AdresseBeneficiaire VARCHAR(255) NOT NULL,
   TelBeneficiaire VARCHAR(15) NOT NULL, 
   MailBeneficiaire VARCHAR(100) 
);

CREATE TABLE COMMANDE(
   IdCommande INTEGER PRIMARY KEY,
   DateCommande DATE NOT NULL,
   MontantCommande DECIMAL(10, 2) NOT NULL CHECK (MontantCommande >= 0),
   DescCommande VARCHAR(200),
   FactureCommande VARCHAR(50),
   IdBenevole INTEGER NOT NULL,
   FOREIGN KEY(IdBenevole) REFERENCES BENEVOLE(IdBenevole)
);

CREATE TABLE participe(
   IdBenevole INTEGER,
   IdProjet INTEGER,
   PRIMARY KEY(IdBenevole, IdProjet),
   FOREIGN KEY(IdBenevole) REFERENCES BENEVOLE(IdBenevole),
   FOREIGN KEY(IdProjet) REFERENCES PROJET(IdProjet)
);

CREATE TABLE bénéficie(
   IdProjet INTEGER,
   IdBeneficiaire INTEGER,
   PRIMARY KEY(IdProjet, IdBeneficiaire),
   FOREIGN KEY(IdProjet) REFERENCES PROJET(IdProjet),
   FOREIGN KEY(IdBeneficiaire) REFERENCES BENEFICIARE(IdBeneficiaire)
);

CREATE TABLE gère(
   IdBenevole INTEGER,
   IdStock INTEGER,
   PRIMARY KEY(IdBenevole, IdStock),
   FOREIGN KEY(IdBenevole) REFERENCES BENEVOLE(IdBenevole),
   FOREIGN KEY(IdStock) REFERENCES STOCK(IdStock)
);

