# Validation du nombre de personnes (jauge)

| | |
|---|---|
| Ticket | SCRUM-27 |
| Version | 1.0 – 08/12/2026 |
| Auteur | Ethan (chef de projet), calculs électriques Raphaël |
| Compétence | BC1.1, BC1.6 |

## 1. Les trois paliers du sujet

| Palier | Jauge | Conditions | Décision |
|---|---|---|---|
| P1 – Certifiable | 24 postes ou clients simulés | Maquette complète, charge simulée, 4 incidents injectés | Obligatoire avant G3 |
| P2 – Pilote | 60 participants | Lieu, puissance, Internet, parc réseau, support et budget validés | Décision à G2 |
| P3 – Cible | 100 joueurs max | Tests de charge, électricité, sécurité du site, équipe jour J, plan de repli | Décision finale à G5 |

La jauge ne change pas ce qu'on doit prouver techniquement. Baisser la jauge protège le projet.

## 2. Ce que chaque palier demande concrètement

| Besoin | P1 (24 simulés) | P2 (60) | P3 (100) |
|---|---|---|---|
| Postes joueurs | VM / conteneurs sur Proxmox | 60 PC (BYOD) | 100 PC (BYOD) |
| Ports 1G accès | virtuels | 60 → 2 switchs 48 ports | 100 → 3 switchs 48 ports |
| Uplinks 10G vers le cœur | non | 2 | 3 (+ redondance si possible) |
| Électricité joueurs | ≈ 1 kW (maquette) | ≈ 36 kW, ≈ 13 circuits 16 A | ≈ 58 kW, ≈ 21 circuits 16 A |
| Débit Internet (avec 25 % de marge) | lien école | ≈ 150 Mbit/s descendant | ≈ 230 Mbit/s descendant |
| Bornes Wi-Fi | 1 | 2-3 | 3-4 |
| Staff jour J | – | 6-8 | 10-12 |
| Support | – | 2 personnes | 3 personnes |

Calculs détaillés : électricité dans `audit_site.md` §4.2, débit dans `../architecture/dimensionnement.md`.

## 3. Règle de décision proposée

| Si… | Alors… |
|---|---|
| L'audit du site montre ≥ 21 circuits 16 A dispo + Internet ≥ 250 Mbit/s + budget validé | On vise P3 (100), décision finale à G5 |
| L'audit montre entre 13 et 20 circuits, ou Internet entre 150 et 250 Mbit/s | On s'engage sur P2 (60) à G2 |
| Lieu non confirmé à G2, ou < 13 circuits, ou pas de budget | On reste sur P1 (maquette 24 postes), plan de secours pédagogique |

La jauge maximale possible = le minimum de : (circuits dispo × 5), capacité de la salle, (débit Internet / 2 Mbit/s par joueur), matériel disponible.

## 4. Proposition à date

Sans réponse du client ni audit du site, on **s'engage sur P1** (obligatoire) et on **prépare P2** comme objectif réaliste. P3 reste une option qui dépend surtout de l'électricité.

| Décision | Date | Validé par |
|---|---|---|
| P1 confirmé | 08/12/2026 (proposition) | ☐ Référent |
| P2 ou P3 | G2 – 19/02/2027 | ☐ COPIL |
| Jauge finale | G5 – 04/06/2027 | ☐ COPIL |
