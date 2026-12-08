# Planning prévisionnel et jalons de validation

| | |
|---|---|
| Ticket | SCRUM-21 |
| Version | 1.0 – 08/12/2026 |
| Auteur | Raphaël Jolivel-Savage – validation : chef de projet (Ethan) |
| Compétence | BC1.7 |

## 1. Portes de validation (fixées par le sujet)

| Porte | Date | Objet | Ce qu'on doit présenter | État |
|---|---|---|---|---|
| G0 | 17/09/2026 | Lancement | Groupes, rôles, dépôt, matrice de traces | Passée – dépôt à régulariser (SCRUM-1) |
| G1 | 19/11/2026 | Besoin | Compte rendu client, contraintes, hypothèses, audit du site planifié | **En retard** : entretien client pas encore fait |
| G2 | 19/02/2027 | Cadrage et corpus | Dossier BC1, architecture, budget, planning, risques, jauge P2/P3 | À venir |
| G3 | 16/04/2027 | Prototype | Tranche verticale, oral BC2, scripts, supervision, vidéo, plan de secours | À venir |
| G4 | 28/05/2027 | Gel technique | Configs, inventaire, sauvegardes, runbook V1 | À venir |
| G5 | 04/06/2027 | Recette finale | Charge, sécurité, reprise, électricité, répétition, jauge finale | GO / NO-GO |
| G6 | 12/06/2027 | Jour J | LAN, supervision, support, incidents, mesures | Service public |
| G7 | 18/06/2027 | Dossiers finaux | BC3, BC4, dépôt, preuves | Individuel |
| G8 | 25/06/2027 | REX | Analyse individuelle, bilan client, améliorations | Clôture |

**Point d'attention :** G1 est dépassée. Plan de rattrapage : entretien client avant le 18/12/2026, compte rendu validé avant le 08/01/2027, à présenter au référent comme plan d'action daté (règle de porte du sujet).

## 2. Découpage en sprints (2 semaines)

| Sprint | Dates | Objectif | Tickets principaux |
|---|---|---|---|
| S1 | 07/12 → 18/12/2026 | Rattraper G0/G1 : dépôt, rôles, entretien client | SCRUM-1, SCRUM-23 |
| *Vacances* | 19/12/2026 → 03/01/2027 | Avancement léger : relecture, veille | – |
| S2 | 04/01 → 15/01/2027 | Compte rendu MoSCoW, audit du site, périmètre, jauge | SCRUM-24 à 27 |
| S3 | 18/01 → 29/01/2027 | Architecture, plan IP, matrice de flux, risques | SCRUM-28 à 31 |
| S4 | 01/02 → 12/02/2027 | Dossier de cadrage L2, budget, veille, numérique responsable | SCRUM-30, 32 |
| S5 | 15/02 → 26/02/2027 | **G2** (19/02) + préparation oral + rotation P2 | SCRUM-33, 34 |
| S6 | 01/03 → 12/03/2027 | Maquette : Proxmox, VLAN, firewall, DHCP/DNS | Lot A, B |
| S7 | 15/03 → 26/03/2027 | Maquette : supervision, logs, IaC, service cloud | Lot D |
| S8 | 29/03 → 09/04/2027 | 24 postes simulés, tests de charge, vidéo de secours, oral | Lot C, SCRUM-35 |
| S9 | 12/04 → 23/04/2027 | **G3** (16/04) + analyse BC2 + rotation P3 | SCRUM-36 |
| S10–S12 | 26/04 → 28/05/2027 | Durcissement, sauvegardes, runbook V1, **G4 gel** | L7 |
| S13 | 31/05 → 11/06/2027 | **G5 recette** (04/06), répétition, réserves | Check-list GO/NO-GO |
| – | 12/06/2027 | **Jour J** | |
| S14 | 14/06 → 25/06/2027 | **G7** dossiers BC3/BC4 (18/06), **G8** REX (25/06) | L5, L6, L8 |

À adapter au calendrier d'alternance (semaines école / entreprise) : [À COMPLÉTER avec le rythme réel].

## 3. Diagramme de Gantt

```mermaid
gantt
    title LAN Gaming Nantes – planning prévisionnel
    dateFormat  YYYY-MM-DD
    axisFormat  %d/%m

    section Démarrage
    Dépôt, charte, rôles (SCRUM-1)        :done, s1, 2026-12-07, 2026-12-18
    section Besoin (L1)
    Entretien client (SCRUM-23)           :crit, b1, 2026-12-07, 2026-12-18
    Compte rendu + MoSCoW (SCRUM-24)      :b2, 2027-01-04, 2027-01-15
    Audit du site (SCRUM-25)              :b3, 2027-01-04, 2027-01-22
    Périmètre + jauge (SCRUM-26/27)       :b4, after b2, 7d
    section Cadrage (L2)
    Architecture + flux (SCRUM-28/29)     :a1, 2027-01-18, 2027-01-29
    Risques + num. responsable (30/31)    :a2, 2027-01-25, 2027-02-05
    Dossier de cadrage L2 (SCRUM-32)      :a3, 2027-02-01, 2027-02-17
    G2 Cadrage                            :milestone, g2, 2027-02-19, 0d
    section Avant-vente (L3)
    Support + argumentaire (SCRUM-33/34)  :v1, 2027-02-15, 2027-03-26
    Oral client (SCRUM-35)                :crit, v2, 2027-04-12, 2027-04-16
    Analyse individuelle (SCRUM-36)       :v3, 2027-04-12, 2027-04-23
    section Prototype (L4)
    Maquette réseau + systèmes            :p1, 2027-03-01, 2027-03-12
    Supervision, IaC, cloud               :p2, 2027-03-15, 2027-03-26
    Charge 24 postes + vidéo secours      :p3, 2027-03-29, 2027-04-09
    G3 Prototype                          :milestone, g3, 2027-04-16, 0d
    section Exploitation
    Durcissement + runbook V1             :e1, 2027-04-26, 2027-05-28
    G4 Gel technique                      :milestone, g4, 2027-05-28, 0d
    Recette finale                        :e2, 2027-05-31, 2027-06-04
    G5 GO / NO-GO                         :milestone, g5, 2027-06-04, 0d
    Jour J                                :milestone, g6, 2027-06-12, 0d
    section Clôture
    Dossiers BC3 / BC4                    :c1, 2027-06-13, 2027-06-18
    REX                                   :c2, 2027-06-19, 2027-06-25
```

## 4. Chemin critique

Entretien client → compte rendu → audit du site (électricité, capacité) → décision de jauge → architecture → dossier L2 (G2) → maquette → G3.

Si l'audit du site prend du retard, toute l'architecture physique glisse. C'est pour ça qu'on lance l'audit en même temps que le compte rendu, et que l'architecture logique (indépendante du lieu) est faite avant.

## 5. Suivi des révisions

| Version | Date | Changement | Auteur |
|---|---|---|---|
| 1.0 | 08/12/2026 | Première version | Raphaël |
