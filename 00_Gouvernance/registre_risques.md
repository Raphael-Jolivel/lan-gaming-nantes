# Registre des risques initiaux

| | |
|---|---|
| Ticket | SCRUM-31 |
| Version | 1.0 – 08/12/2026 |
| Auteur | Raphaël Jolivel-Savage (responsable sécurité P1) |
| Compétence | BC1.4, BC1.8, BC4.4 |

## Notation

- **Probabilité (P)** : 1 faible, 2 possible, 3 probable, 4 quasi certain
- **Impact (I)** : 1 mineur, 2 gênant, 3 grave, 4 bloquant
- **Criticité** = P × I → 1-4 faible, 5-8 moyen, **9-16 élevé**

Revue du registre : à chaque revue de sprint. Un risque élevé est remonté au référent tout de suite.

## Registre

| ID | Catégorie | Risque | P | I | Crit. | Prévention | Plan de réponse si ça arrive | Pilote | État |
|---|---|---|---|---|---|---|---|---|---|
| R01 | Projet | Lieu ou partenaire (ISME) non confirmé | 3 | 4 | **12** | Demander un accord de principe et une date ferme avant G2 | Repli sur une LAN interne à l'école ou exploitation reconstituée (maquette) | Ethan (client) → sponsor | Ouvert |
| R02 | Site | Puissance électrique insuffisante (≈ 550 W par poste joueur) | 3 | 4 | **12** | Inventaire des puissances, audit du site, jauge progressive | Réduire la jauge et le nombre de zones | Raphaël → ISME / sponsor | Ouvert |
| R03 | Réseau | Débit Internet trop faible ou instable | 2 | 3 | 6 | Test du lien pendant l'audit, cache local des mises à jour, QoS | Limiter streaming et mises à jour, mode local | Ethan | Ouvert |
| R04 | Projet | Budget insuffisant ou validé tard | 3 | 3 | **9** | Réemploi du matériel de l'école, prêts, options chiffrées | Prioriser le socle, réduire la jauge | Ethan → sponsor | Ouvert |
| R05 | Matériel | Matériel (switchs, bornes, serveurs) disponible trop tard | 3 | 3 | **9** | Dates butoirs, liste d'alternatives, maquette virtuelle d'abord | Maquette virtuelle (Proxmox / GNS3) ou prêt inter-campus | Raphaël | Ouvert |
| R06 | Équipe | Contribution individuelle floue | 2 | 3 | 6 | Matrice de traces, propriétaire par ticket, revue individuelle | Entretien avec le référent et livrable correctif | Edouard (qualité) | Ouvert |
| R07 | Équipe | Surcharge (alternance, 3 personnes pour 4 lots) | 3 | 3 | **9** | Charge plafonnée par sprint, priorités MoSCoW | Retirer les options non critiques (« Could ») | Ethan (CP) | Ouvert |
| R08 | Planning | Retard déjà pris sur G1 (entretien client non fait) | 4 | 2 | 8 | Entretien avant le 18/12/2026, plan de rattrapage daté | Hypothèses écrites validées par mail par le client | Ethan | Ouvert |
| R09 | Sécurité | Fuite de secrets (mot de passe, clé API) dans le dépôt | 2 | 4 | 8 | `.gitignore`, coffre de mots de passe, scan des secrets (gitleaks) en CI | Rotation immédiate du secret, purge de l'historique, analyse | Raphaël | Ouvert |
| R10 | Sécurité | Poste joueur compromis / comportement malveillant sur le LAN | 2 | 3 | 6 | Isolation des clients dans le VLAN joueurs, filtrage inter-VLAN, règlement BYOD | Isolement du port en moins de 5 min, traces conservées | Ethan | Ouvert |
| R11 | Sécurité | Accès à l'administration depuis un VLAN non autorisé | 1 | 4 | 4 | VLAN management dédié, accès admin uniquement depuis le VLAN staff/admin, MFA cloud | Coupure, rotation des accès, analyse des logs | Raphaël | Ouvert |
| R12 | Données | Données personnelles des inscrits mal protégées (RGPD) | 2 | 3 | 6 | Minimisation, durée de conservation, accès restreint, chiffrement | Isolement, notification au référent données, suppression | Raphaël → référent données | Ouvert |
| R13 | Continuité | Panne d'un service central (DHCP, DNS) le jour J | 2 | 4 | 8 | Redondance (2 VM sur 2 hôtes), sauvegarde testée | Bascule sur le secondaire, reprise en moins de 30 min | Raphaël | Ouvert |
| R14 | Continuité | Panne d'un switch cœur ou du pare-feu | 1 | 4 | 4 | Pare-feu en HA, switch de rechange préconfiguré | Remplacement à froid avec la config du dépôt | Ethan | Ouvert |
| R15 | Cloud | Panne ou indisponibilité du service cloud | 2 | 2 | 4 | Mode sans Internet prévu, sauvegarde locale des configs | Bascule en local, communication sur la page de statut | Edouard | Ouvert |
| R16 | Cloud | Dérive de coût cloud | 1 | 2 | 2 | Alerte budget, ressources minimales, extinction hors période | Suppression des ressources inutiles | Edouard | Ouvert |
| R17 | Exploitation | Équipe tierce incapable de reprendre (doc incomplète) | 2 | 3 | 6 | Relecture par une personne extérieure au lot, répétition avant G5 | Session de transfert, correction du runbook | Edouard (qualité) | Ouvert |
| R18 | Projet | Annulation ou report de l'événement | 2 | 3 | 6 | Maquette, vidéo et recette prêtes avant G5 | Plan de secours : exploitation reconstituée avec 4 incidents injectés | Référent pédagogique | Ouvert |
| R19 | Réseau | Saturation Wi-Fi (invités, téléphones) | 3 | 2 | 6 | Postes de jeu en filaire uniquement, plan radio, limitation de débit invités | Réduire les SSID, couper le Wi-Fi invités | Ethan | Ouvert |

## Les 5 risques à suivre en priorité

1. **R01 – lieu non confirmé** et **R02 – électricité** : ce sont eux qui décident la jauge. Sans réponse avant G2, on reste sur P1 (24 postes simulés).
2. **R04 – budget** et **R05 – matériel tardif** : on commence tout en virtuel, le matériel physique n'arrive qu'après G2.
3. **R07 – surcharge** : à 3 en alternance, on garde les « Could » pour la fin.

## Historique

| Date | Risque | Changement | Par |
|---|---|---|---|
| 08/12/2026 | Tous | Création du registre | Raphaël |
