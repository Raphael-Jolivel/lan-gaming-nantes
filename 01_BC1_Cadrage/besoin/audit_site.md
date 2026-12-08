# Audit technique du lieu

| | |
|---|---|
| Ticket | SCRUM-25 |
| Version | 0.1 – 08/12/2026 – grille prête, visite à planifier |
| Auteur | Raphaël (pilote), Ethan (réseau) |
| Compétence | BC1.1, BC1.4 |
| Lieu | [nom / adresse] |
| Date de visite | [à planifier en janvier 2027] |
| Contact sur place | [nom, téléphone] |

> On ne touche à aucune installation fixe. On relève, on mesure ce qui est mesurable sans intervention, et on fait valider les chiffres électriques par le responsable du site.

## 1. Matériel à prendre pour la visite

- Mètre laser ou plan du bâtiment
- PC portable avec iperf3 et un outil de test de débit
- Smartphone avec une appli d'analyse Wi-Fi (canaux, signal)
- Appareil photo (photos des TGBT/prises **sans ouvrir**, des salles, des baies)
- Cette grille imprimée

## 2. Capacité des salles

| Salle | Surface (m²) | Capacité public annoncée | Nb de tables possibles | Postes possibles (1 m linéaire / joueur) | Remarques |
|---|---|---|---|---|---|
| | | | | | |
| | | | | | |

À noter aussi : emplacement régie, emplacement baie / « salle technique », zone staff, zone accueil, stockage du matériel la veille.

## 3. Accès et logistique

| Point | Constat |
|---|---|
| Accès livraison matériel (quai, ascenseur, escaliers) | |
| Horaires d'accès (montage veille, démontage) | |
| Accès PMR | |
| Clés / badges | |
| Gardiennage la nuit précédente | |
| Issues de secours (ne pas encombrer avec câbles / tables) | |

## 4. Électricité

### 4.1 Relevé (avec le responsable du site)

| Point | Constat |
|---|---|
| Puissance souscrite / disponible pour l'événement | |
| Nombre de circuits utilisables dans la salle | |
| Calibre des protections par circuit (16 A ? 20 A ?) | |
| Différentiel 30 mA présent | |
| Prises par circuit | |
| Possibilité de location d'armoire / groupe (par le site) | |

### 4.2 Estimation de notre besoin

Hypothèses : PC gamer en charge ≈ 450 W + écran ≈ 50 W + marge → **550 W par poste joueur** [H, à affiner avec des mesures au wattmètre].
Un circuit 16 A en 230 V = 3 680 W. On ne charge qu'à 80 % → **≈ 2 900 W utilisables** → **5 postes par circuit**.

| Jauge | Postes | Puissance joueurs | Infra (baie, régie, Wi-Fi) | Total | Circuits 16 A nécessaires |
|---|---|---|---|---|---|
| P1 – 24 simulés | 0 (virtuel) | 0 | ≈ 1 kW (maquette) | ≈ 1 kW | 1 |
| P2 – 60 joueurs | 60 | 33 kW | ≈ 3 kW | ≈ 36 kW | ≈ 13 |
| P3 – 100 joueurs | 100 | 55 kW | ≈ 3 kW | ≈ 58 kW | ≈ 21 |

C'est très probablement le facteur limitant. Si le site n'a pas ces circuits, la jauge baisse (voir `jauge.md`). Le plan de distribution doit être validé par écrit par le site.

## 5. Réseau existant

| Point | Constat |
|---|---|
| Arrivée Internet (fibre, opérateur) | |
| Débit mesuré descendant / montant (iperf / speedtest, 3 mesures) | |
| Latence et perte vers un serveur de jeu (ping 100 paquets) | |
| Possibilité d'une ligne ou d'un VLAN dédié pour l'événement | |
| Filtrage existant (ports bloqués, proxy) | |
| Câblage existant (prises RJ45 murales, catégorie) | |
| Baie / local technique accessible | |
| Wi-Fi existant (SSID, canaux occupés) | |
| Interlocuteur réseau du site | |

## 6. Environnement

| Point | Constat |
|---|---|
| Ventilation / climatisation (100 PC ≈ 55 kW de chaleur) | |
| Température de la salle en juin | |
| Éclairage pour le streaming | |
| Bruit (régie) | |

## 7. Synthèse de l'audit

| Point | OK / Réserve / Bloquant | Impact sur la jauge |
|---|---|---|
| Capacité salle | | |
| Électricité | | |
| Internet | | |
| Accès / logistique | | |
| Clim / ventilation | | |

**Jauge maximale possible d'après l'audit : ____ joueurs.**

Visa responsable du site : ______________ Date : ________
