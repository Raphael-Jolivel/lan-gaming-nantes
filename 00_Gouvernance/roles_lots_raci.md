# Lots techniques, rôles et RACI

| | |
|---|---|
| Ticket | SCRUM-19 |
| Version | 1.0 – 08/12/2026 |
| Auteur | Raphaël Jolivel-Savage – à valider en point d'équipe |
| Compétence | BC1.6, BC2.4 |

## 1. Répartition des lots techniques

On est 3 pour 4 lots. Chacun prend un lot principal, et le lot C (identités et support) est partagé parce qu'il touche tout le monde le jour J.

| Lot | Contenu | Propriétaire | Suppléant | Pourquoi |
|---|---|---|---|---|
| **A – Réseaux et sécurité** | Topologie, plan IP, VLAN, routage, QoS, Wi-Fi, firewall, isolation, redondance | **Ethan** | Raphaël | [À compléter par Ethan : intérêt / expérience] |
| **B – Systèmes et continuité** | Proxmox, DHCP, DNS, NTP, stockage, sauvegardes, inventaire, PRA/PCA | **Raphaël** | Edouard | Expérience Proxmox et AD en alternance (AdExcel) |
| **C – Identités et support** | Comptes, accès staff, BYOD, partages, onboarding, support, base de connaissances | **Raphaël** (comptes, droits) + **Edouard** (support, KB) | Ethan | Lot transverse, partagé |
| **D – Cloud et observabilité** | Git, scripts, IaC, service cloud, logs, alertes, dashboards, sauvegarde des configs | **Edouard** | Ethan | [À compléter par Edouard] |

Règle : le suppléant relit les procédures du lot et doit savoir les dérouler seul (c'est la preuve de reprise par un tiers).

## 2. Rôles transverses (période 1 : jusqu'à G2)

| Rôle | Titulaire | Suppléant |
|---|---|---|
| Chef de projet | Ethan | Edouard |
| Responsable client | Ethan | Raphaël |
| Responsable qualité et documentation | Edouard | Raphaël |
| Responsable sécurité | Raphaël | Ethan |
| Responsable exploitation | Raphaël (préparation runbook) | Edouard |

À 3, une personne cumule deux rôles. On a regroupé ceux qui vont ensemble (chef de projet + client, sécurité + exploitation). La rotation est décrite dans `rotation_roles.md`.

## 3. RACI des livrables

R = réalise, A = valide (un seul), C = consulté, I = informé.

| Livrable | Raphaël | Ethan | Edouard | Référent | Client |
|---|---|---|---|---|---|
| L0 Charte, RACI, dépôt, conventions | R | A | C | I | – |
| L0 Registre initial des risques | R | A | C | I | – |
| L1 Questionnaire et entretien client | C | R/A | C | I | C |
| L1 Compte rendu + MoSCoW | C | R/A | R | I | C |
| L1 Audit du site | R | A | C | I | C |
| L1 Périmètre et jauge | C | R/A | C | C | C |
| L2 Architecture logique et physique | C | R/A | C | I | I |
| L2 Plan d'adressage et matrice de flux | C | R/A | C | I | – |
| L2 Services, sauvegardes, PRA | R/A | C | C | I | – |
| L2 Cloud, supervision, numérique responsable | C | A | R | I | – |
| L2 Planning, budget, ressources | C | R/A | C | I | C |
| L2 Dossier de cadrage complet | R | A | R | C | I |
| L3 Présentation client | R | R/A | R | C | I |
| L3 Analyse individuelle BC2 | R (la sienne) | R (la sienne) | R (la sienne) | A | – |
| L4 Prototype | R (B, C) | R (A) | R (D) | A | I |
| L7 Pack exploitation | R | C | R | A | I |

Le « A » suit le chef de projet en poste : quand le rôle tourne, le valideur change aussi.

## 4. Contacts

| Nom | Rôle | Contact |
|---|---|---|
| Raphaël Jolivel-Savage | Lot B + C, sécurité | [mail école] |
| Ethan | Lot A, chef de projet | [mail école] |
| Edouard | Lot D + C, qualité | [mail école] |
| Référent pédagogique | | [à compléter] |
| Accompagnement client | | [à compléter] |
