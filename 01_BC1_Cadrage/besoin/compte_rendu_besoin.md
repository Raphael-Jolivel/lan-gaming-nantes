# Compte rendu de besoin et priorisation MoSCoW

| | |
|---|---|
| Ticket | SCRUM-24 |
| Version | 0.1 – 08/12/2026 – **pré-remplie avec les hypothèses tirées du sujet, à corriger après l'entretien** |
| Auteurs | Ethan (rédaction), Edouard (MoSCoW), Raphaël (relecture) |
| Compétence | BC1.1, BC1.2 |
| Entretien du | [date] – présents : [noms] |
| Validation client | ☐ Validé par mail le ___ |

> Tout ce qui est marqué **[H]** vient du sujet ou de nos hypothèses, pas encore du client. À confirmer ou corriger après l'entretien.

## 1. Contexte

Sup de Vinci Nantes organise une LAN Gaming le **samedi 12 juin 2027** avec ISME Nantes comme partenaire pressenti. Notre promo gère l'infrastructure : réseau, systèmes, cloud, sécurité, supervision et exploitation le jour J.

## 2. Ce que le client a dit

| Thème | Réponse du client |
|---|---|
| Objectif de l'événement | [à remplir] |
| Public | [à remplir] – [H] étudiants SDV + ISME, possibilité de public extérieur |
| Horaires | [à remplir] – [H] journée + soirée, montage la veille |
| Jauge | [à remplir] – [H] progressive 24 → 60 → 100 |
| Jeux | [à remplir] |
| Postes | [à remplir] – [H] BYOD (joueurs avec leur PC) |
| Tournoi | [à remplir] |
| Lieu | [à remplir] – [H] ISME Nantes ou campus |
| Internet sur place | [à remplir] |
| Streaming | [à remplir] – [H] 1 à 2 flux Twitch |
| Données | [à remplir] |
| Budget | [à remplir] |
| Critères de réussite | [à remplir] |

## 3. Reformulation

[À réécrire après l'entretien, en 4-5 lignes, avec les mots du client.]

Version provisoire : le client veut une LAN fiable pour 60 à 100 joueurs en filaire, avec un tournoi et une diffusion en direct. L'important : que les joueurs ne subissent pas de coupure, que le streaming tienne, et que l'événement puisse continuer même si Internet tombe. Les données des inscrits doivent être protégées.

## 4. Contraintes

| Type | Contrainte | Source |
|---|---|---|
| Date | 12/06/2027, non déplaçable | Sujet |
| Lieu | Pas d'intervention sur l'installation électrique fixe | Sujet |
| Sécurité | Aucun secret dans les dépôts, pas de compte admin partagé | Sujet |
| Changements | Aucun changement non validé après le gel G4 (28/05/2027) | Sujet |
| Données | RGPD : inscriptions, logs, droit à l'image | Sujet |
| Équipe | 3 personnes en alternance | Groupe |
| Budget | [à remplir] | Client |

## 5. Priorisation MoSCoW

| ID | Exigence | Priorité | Justification |
|---|---|---|---|
| EX-001 | Port filaire 1 Gbit/s par poste de jeu | **Must** | Demandé par le socle technique du sujet |
| EX-002 | Segmentation VLAN (joueurs, staff, régie, invités, partenaires, services, management) + matrice de flux | **Must** | Sécurité et socle technique |
| EX-003 | DHCP, DNS, NTP locaux et redondés | **Must** | Sans eux, personne ne se connecte |
| EX-004 | Filtrage inter-VLAN, management inaccessible aux joueurs | **Must** | Sécurité |
| EX-005 | Comptes nominatifs, MFA sur les consoles cloud, secrets hors dépôt | **Must** | Sécurité, sujet |
| EX-006 | Supervision avec alertes et logs horodatés | **Must** | Exploitation + preuve BC3 |
| EX-007 | Sauvegarde testée + rollback + mode sans Internet | **Must** | Continuité |
| EX-008 | Un service cloud utile, chiffré et réversible | **Must** | Socle cloud + BC4 |
| EX-009 | Maquette 24 postes simulés + 4 incidents injectés avant G3 | **Must** | Palier P1 obligatoire |
| EX-010 | Runbook repris par une équipe tierce | **Must** | Enjeu principal du projet |
| EX-011 | QoS : priorité au streaming, limitation des mises à jour | **Should** | Streaming fiable |
| EX-012 | Wi-Fi staff + invités séparés | **Should** | Confort, pas critique pour le jeu |
| EX-013 | Cache local des mises à jour de jeux (LanCache) | **Should** | Économise le lien Internet |
| EX-014 | Page de statut publique pour les participants | **Should** | Communication en cas d'incident |
| EX-015 | Redondance du cœur de réseau (liens 10G agrégés, pare-feu HA) | **Should** | Selon matériel disponible |
| EX-016 | Serveurs de jeu hébergés localement | **Could** | Seulement si les jeux le demandent |
| EX-017 | Tableau de bord public (nb joueurs, débit) sur écran | **Could** | Animation |
| EX-018 | Portail captif avec CGU pour le Wi-Fi invités | **Could** | |
| EX-019 | Gestion des inscriptions et de l'encaissement | **Won't** | Hors périmètre étudiant |
| EX-020 | Travaux électriques | **Won't** | Hors périmètre, interdit par le sujet |

## 6. Critères d'acceptation (proposition)

| Critère | Seuil | Comment on le prouve |
|---|---|---|
| Connexion d'un poste dans chaque zone | Adresse, DNS et accès attendus | Fiche de test + capture |
| Isolation joueur → management | Accès refusé et log visible | Log pare-feu |
| Disponibilité des services critiques | > 99 % sur la plage publique | Supervision |
| Prise en charge d'un incident P2 | < 10 min | Horodatage ticket |
| Retour nominal après panne critique | < 30 min | Test chronométré |
| Isolement d'un poste suspect | < 5 min après décision | Log switch / pare-feu |
| Reprise par une équipe tierce | Sans aide de l'auteur | PV de répétition |

## 7. Questions restées ouvertes

| Question | Qui doit répondre | Pour quand |
|---|---|---|
| | | |
