# Périmètre du projet et dépendances

| | |
|---|---|
| Ticket | SCRUM-26 |
| Version | 1.0 – 08/12/2026 |
| Auteur | Ethan (chef de projet) – rédigé avec Raphaël |
| Compétence | BC1.2 |

## 1. Ce qu'on fait (dans le périmètre)

| Domaine | Ce qu'on livre | Lot |
|---|---|---|
| Réseau | Topologie, plan IP, VLAN, routage, QoS, Wi-Fi, redondance | A |
| Sécurité réseau | Pare-feu, filtrage inter-VLAN, isolation, durcissement | A |
| Systèmes | Virtualisation (Proxmox), DHCP, DNS, NTP, stockage | B |
| Continuité | Sauvegardes, restauration, PRA/PCA, mode dégradé | B |
| Identités | Comptes staff nominatifs, droits, accès admin, BYOD | C |
| Support | Accueil joueurs, tickets, base de connaissances | C |
| Cloud | Un service cloud utile, chiffré, réversible + IaC | D |
| Observabilité | Supervision, logs, alertes, tableaux de bord | D |
| Doc et exploitation | Schémas, inventaire, runbook, recette, main courante | Tous |

## 2. Ce qu'on coordonne sans décider (dépendances)

| Dépendance | Responsable désigné | Ce qu'on attend d'eux | Ce qu'on leur fournit | Date limite |
|---|---|---|---|---|
| Lieu | Direction campus / ISME | Confirmation du lieu, plan, accès | Besoin en surface, plan d'implantation réseau | G2 – 19/02/2027 |
| Électricité | Responsable du site | Puissance dispo, circuits, validation du plan de distribution | Inventaire des puissances | G2 puis G5 |
| Accès Internet | Site / DSI école | Débit, ligne dédiée, ouverture de ports | Calcul de dimensionnement | G2 |
| Inscriptions | Organisation / BDE [à confirmer] | Nombre d'inscrits, liste anonymisée | Besoins de données minimales | Avant ouverture des inscriptions |
| Tournoi | Organisation [à confirmer] | Jeux, format, plateforme | Accès réseau, serveurs si besoin | G2 |
| Streaming | Régie [à confirmer] | Nombre de flux, débit | VLAN régie, QoS | G3 |
| Licences | Organisation | Licences des jeux / logiciels | Liste des logiciels utilisés | G3 |
| Partenaires | Sponsor campus | Matériel prêté, contraintes | Liste de besoins matériels | G2 |
| Communication | Service com' | Infos participants | Page de statut, consignes BYOD | G5 |
| Assurance | Direction campus | Couverture matériel et public | Inventaire du matériel | G5 |

## 3. Ce qu'on ne fait pas (hors périmètre étudiant)

- Signature de contrats et engagements avec le lieu ou les partenaires
- Validation réglementaire du lieu (ERP, sécurité incendie)
- Travaux ou modifications sur l'installation électrique fixe
- Assurance
- Encaissement des inscriptions
- Décision d'accueillir le public
- Responsabilité de la sécurité des personnes

Si une de ces questions nous arrive, on la redirige vers le responsable désigné et on la note dans le journal des décisions.

## 4. Limites techniques qu'on s'impose

- Aucun secret dans les dépôts
- Aucun accès admin partagé
- Aucun changement non validé après le gel technique (G4)
- Pas de poste de jeu en Wi-Fi sauf exception testée

## 5. Schéma des dépendances

```mermaid
flowchart LR
    subgraph Nous["Notre périmètre"]
        INFRA[Infra réseau, systèmes, cloud, sécurité, supervision]
    end
    LIEU[Lieu / ISME] -->|plan, accès| INFRA
    ELEC[Électricité du site] -->|puissance, circuits| INFRA
    WAN[Accès Internet] -->|débit| INFRA
    TOURNOI[Organisation tournoi] -->|jeux, format| INFRA
    REGIE[Régie streaming] -->|nb de flux| INFRA
    INFRA -->|VLAN, QoS| REGIE
    INFRA -->|page de statut| COM[Communication]
    INSCR[Inscriptions] -->|liste anonymisée| INFRA
```
