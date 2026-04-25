/* 1. Donner le nom et le prénom des bénévoles par ordre alphabétique */
SELECT NomBenevole, PrenomBenevole
FROM BENEVOLE
ORDER BY NomBenevole;

/* 2. Donner le nom et le prénom des bénéficiaires par ordre alphabétique */
SELECT NomBeneficiaire, PrenomBeneficiaire
FROM BENEFICIARE
ORDER BY NomBeneficiaire;

/*3. Donner la liste des projets réalisés depuis 2024 */
SELECT *
FROM PROJET
WHERE DateProjet >= '2024-01-01';

/* 4. Afficher les noms et prénoms des bénéficiaires du projet "Construction d'école" (numéro 2) et trier par ordre alphabétique */
SELECT B.NomBeneficiaire, B.PrenomBeneficiaire
FROM BENEFICIARE B
INNER JOIN bénéficie BB ON BB.IdBeneficiaire = B.IdBeneficiaire
WHERE BB.IdProjet = 2
ORDER BY B.NomBeneficiaire;

/* 5. Nom et prénom des bénévoles qui participent au projet d'aide alimentaire et à la construction d'école (1 et 2) */
SELECT B.NomBenevole, B.PrenomBenevole
FROM BENEVOLE B
INNER JOIN participe P1 ON P1.IdBenevole = B.IdBenevole
INNER JOIN participe P2 ON P2.IdBenevole = B.IdBenevole
WHERE P1.IdProjet = 1 AND P2.IdProjet = 2;

/* 6. Compter le nombre total de projets */
SELECT COUNT(*) AS NombreDeProjets
FROM PROJET;

/* 7. Compter le nombre de bénéficiaires pour chaque projet et trier dans l'ordre décroissant */
SELECT P.IdProjet, P.NomProjet, COUNT(BB.IdBeneficiaire) AS NombreDeBeneficiaires
FROM PROJET P
INNER JOIN bénéficie BB ON BB.IdProjet = P.IdProjet
GROUP BY P.IdProjet, P.NomProjet
ORDER BY NombreDeBeneficiaires DESC;

/* 8 Donner la quantité totale de marchandises stockées */
SELECT SUM(QteDispo) AS QuantiteTotale
FROM STOCK;

/* 9. Compter le nombre de projets pour chaque type de projet et trier par ordre décroissant */
SELECT TypeProjet, COUNT(*) AS NombreDeProjets
FROM PROJET
GROUP BY TypeProjet
ORDER BY NombreDeProjets DESC;

/* 10. Donner le nombre de participations pour chaque bénévole et trier par ordre décroissant */
SELECT B.IdBenevole,B.NomBenevole,B.PrenomBenevole, COUNT(P.IdProjet) AS NombreDeParticipations
FROM BENEVOLE B
INNER JOIN participe P ON P.IdBenevole = B.IdBenevole
GROUP BY B.IdBenevole, B.NomBenevole, B.PrenomBenevole
ORDER BY NombreDeParticipations DESC;

/* 11. Donner le nom et prénom des bénévoles qui gèrent plusieurs stocks */
SELECT B.IdBenevole, B.NomBenevole, B.PrenomBenevole, COUNT(G.IdStock) AS NombreDeStocks
FROM BENEVOLE B
INNER JOIN gère G ON G.IdBenevole = B.IdBenevole
GROUP BY B.IdBenevole, B.NomBenevole
HAVING COUNT(G.IdStock) > 1;

/* 12. Donner le nom et prénom des bénévoles qui gèrent le stock de nourriture */
SELECT B.NomBenevole, B.PrenomBenevole, S.TypeMarchandiseStock 
FROM BENEVOLE B
INNER JOIN gère G ON G.IdBenevole = B.IdBenevole
INNER JOIN STOCK S ON S.IdStock = G.IdStock
WHERE S.TypeMarchandiseStock = 'Nourriture';

/* 13. Donner le nom et prénom des bénéficiaires avec les projets dont ils bénéficient */
SELECT B.NomBeneficiaire, B.PrenomBeneficiaire, P.NomProjet
FROM bénéficie BE
INNER JOIN BENEFICIARE B ON B.IdBeneficiaire = BE.IdBeneficiaire
INNER JOIN PROJET P ON P.IdProjet = BE.IdProjet
ORDER BY B.NomBeneficiaire;

/* 14. Donner le nom et prénom des bénévoles et des projets auxquels ils participent, trier par nom de projet */
SELECT B.NomBenevole, B.PrenomBenevole, P.NomProjet
FROM BENEVOLE B 
INNER JOIN participe PR ON PR.IdBenevole = B.IdBenevole
INNER JOIN PROJET P ON P.IdProjet = PR.IdProjet
ORDER BY P.NomProjet;

/* 15. Donner pour chaque projet le nombre de bénévoles */
SELECT P.NomProjet, COUNT(PR.IdBenevole) AS NombreBenevoles
FROM PROJET P
INNER JOIN participe PR ON PR.IdProjet = P.IdProjet
GROUP BY P.NomProjet
ORDER BY NombreBenevoles DESC

/* 16. Donner pour chaque bénévole le nom de leur chef */
SELECT B1.NomBenevole AS Benevole, B2.NomBenevole AS Chef
FROM BENEVOLE B1
INNER JOIN BENEVOLE B2 ON B2.IdBenevole_Chef = B1.IdBenevole;

/* 17. Donner le nom et prénom des bénévoles qui ont passé des commandes supérieures à 200 euros */
SELECT B.NomBenevole, B.PrenomBenevole , C.DescCommande
FROM BENEVOLE B
INNER JOIN COMMANDE C ON C.IdBenevole = B.IdBenevole
WHERE C.MontantCommande > 200;

/* 18. Donner le nom et prénom des bénévoles ayant participé à 3 projet ou plus , trier par ordre alphabétique */
SELECT B.NomBenevole, B.PrenomBenevole, COUNT(P.IdProjet) AS NombreProjets
FROM BENEVOLE B
INNER JOIN participe P ON P.IdBenevole = B.IdBenevole
GROUP BY B.IdBenevole
HAVING COUNT(P.IdProjet) >= 3
ORDER BY B.NomBenevole;

/* 19. Donner le montant total des commandes pour chaque bénévole */
SELECT B.NomBenevole, B.PrenomBenevole,SUM(C.MontantCommande) AS MontantTotal
FROM BENEVOLE B
INNER JOIN COMMANDE C ON C.IdBenevole = B.IdBenevole
GROUP BY B.IdBenevole;

/* 20. Donner les commandes passées par les bénévoles et trier par date*/
SELECT C.DateCommande, C.DescCommande, B.NomBenevole, B.PrenomBenevole
FROM COMMANDE C
INNER JOIN BENEVOLE B ON B.IdBenevole = C.IdBenevole
ORDER BY C.DateCommande ASC;
