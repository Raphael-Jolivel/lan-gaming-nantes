# Dossier de cadrage – L2 (BC1)

| | |
|---|---|
| Ticket | SCRUM-32 |
| Projet | LAN Gaming Nantes – 12 juin 2027 |
| Groupe | Raphaël Jolivel-Savage, Ethan, Edouard |
| Version | 0.1 – 08/12/2026 – trame complète, à finaliser pour G2 (19/02/2027) |
| Porte | G2 – Cadrage et corpus |
| Compétences | BC1.1 à BC1.8 |

## Attribution des sections

Chaque section a un auteur principal (responsable du contenu) et un relecteur. Ça sert de trace individuelle pour l'évaluation E1.

| § | Section | Auteur | Relecteur | Compétence | Source dans le dépôt |
|---|---|---|---|---|---|
| 1 | Contexte et besoin client | Ethan | Edouard | BC1.1 | `besoin/compte_rendu_besoin.md` |
| 2 | Spécifications et critères d'acceptation | Ethan | Raphaël | BC1.2 | `besoin/compte_rendu_besoin.md` §5-6, `../00_Gouvernance/modeles/matrice_exigences.md` |
| 3 | Périmètre, dépendances, jauge | Ethan | Raphaël | BC1.2 | `besoin/perimetre.md`, `besoin/jauge.md` |
| 4 | Méthode de projet | Raphaël | Ethan | BC1.3 | `../00_Gouvernance/charte_projet.md` |
| 5 | Numérique responsable | Edouard | Raphaël | BC1.3 | `numerique_responsable.md` |
| 6 | Architecture et disponibilité | Ethan (réseau), Raphaël (systèmes), Edouard (cloud) | les deux autres | BC1.4 | `architecture/` |
| 7 | Veille technologique et réglementaire | Edouard | Ethan | BC1.5 | §7 ci-dessous |
| 8 | Ressources et budget | Raphaël | Ethan | BC1.6 | §8 ci-dessous |
| 9 | Planification | Raphaël | Ethan | BC1.7 | `../00_Gouvernance/planning.md` |
| 10 | Gestion des changements et engagements de service | Raphaël | Edouard | BC1.8 | §10 ci-dessous |
| 11 | Risques | Raphaël | Ethan | BC1.4 / BC1.8 | `../00_Gouvernance/registre_risques.md` |
| 12 | Synthèse et décisions demandées | Ethan | tous | BC1 | §12 ci-dessous |

> Pour la version remise à G2 : on recopie le contenu des fichiers sources dans chaque section, on exporte en PDF (`20270219_L2_dossier_cadrage_v1.0.pdf`), et on tague le dépôt `G2`.

---

## 1. Contexte et besoin client
*Auteur : Ethan*

Sup de Vinci Nantes organise une LAN Gaming le samedi 12 juin 2027 avec ISME Nantes comme partenaire pressenti. Notre groupe conçoit et exploite l'infrastructure. L'objectif principal est un service fiable, qu'une équipe tierce peut reprendre.

[Reprendre la reformulation validée par le client.]

## 2. Spécifications et critères d'acceptation
*Auteur : Ethan*

Exigences priorisées en MoSCoW (10 Must, 5 Should, 3 Could, 2 Won't) et critères d'acceptation mesurables : voir le compte rendu de besoin.

Les plus importants : port 1 Gbit/s par joueur, segmentation complète, services critiques disponibles à plus de 99 %, reprise en moins de 30 min, incident P2 pris en charge en moins de 10 min.

## 3. Périmètre, dépendances et jauge
*Auteur : Ethan*

- Dans le périmètre : réseau, systèmes, cloud, sécurité, supervision, support, doc, exploitation.
- Dépendances : lieu, électricité, Internet, tournoi, streaming, inscriptions.
- Jauge : engagement sur P1 (24 postes simulés), P2 (60) préparé, P3 (100) selon l'audit électrique. Le facteur limitant attendu est l'électricité : ≈ 21 circuits 16 A pour 100 joueurs.

## 4. Méthode de projet
*Auteur : Raphaël*

Scrum allégé : sprints de 2 semaines, backlog Jira, revue + planification à chaque sprint, points courts deux fois par semaine. Rôles transverses qui tournent sur 3 périodes. Décisions tracées dans un journal, changements après G4 soumis à une demande de changement.

Pourquoi Scrum : on est en alternance avec des disponibilités variables, le besoin va encore bouger (lieu, jauge), et les portes du sujet donnent déjà les grandes échéances. Des sprints courts permettent de réajuster sans tout replanifier.

## 5. Numérique responsable
*Auteur : Edouard*

Réemploi du matériel, maquette 100 % virtuelle pour P1, virtualisation des services, cache des mises à jour, un seul petit service cloud supprimé après l'événement, minimisation des données. Indicateurs : part de matériel réemployé, consommation de l'infra, coût cloud.

## 6. Architecture et disponibilité
*Auteurs : Ethan (réseau), Raphaël (systèmes), Edouard (cloud)*

- 7 VLAN + 1 VLAN parking, routage et filtrage sur une paire de pare-feu OPNsense en HA.
- Accès 1G par joueur, cœur en 10G si le matériel suit.
- 2 hyperviseurs Proxmox + QDevice ; DHCP (Kea HA) et DNS (Unbound) doublés.
- Supervision Prometheus / Grafana / Loki, sauvegardes de configs dans Git + copie chiffrée cloud.
- Cloud : page de statut + stockage objet chiffré, tout en Terraform. La LAN fonctionne sans Internet.
- Mode dégradé : perte d'Internet → jeu en LAN, streaming coupé ; perte d'un hôte → bascule sur l'autre ; perte d'un switch d'accès → remplacement par le switch de rechange préconfiguré.

Schémas, plan d'adressage, matrice de flux et dimensionnement : dossier `architecture/`.

## 7. Veille technologique et réglementaire
*Auteur : Edouard*

| Sujet | Options comparées | Critères | Choix / statut |
|---|---|---|---|
| Pare-feu | OPNsense, pfSense CE, matériel constructeur | Coût, HA, QoS, logs, export de config | OPNsense (à confirmer) |
| Virtualisation | Proxmox VE, VMware ESXi, Hyper-V | Coût de licence, compétence équipe, cluster | Proxmox |
| Supervision | Prometheus/Grafana, Zabbix, LibreNMS | SNMP, alertes, config versionnable | Prometheus/Grafana (à confirmer face à Zabbix) |
| Hébergeur cloud | OVHcloud, Scaleway, AWS/Azure | Localisation des données, coût, MFA, Terraform | [à comparer] |
| Cache | LanCache, rien | Économie de bande passante | LanCache |
| Réglementaire | RGPD (inscriptions, logs, image), conservation des logs de connexion pour un accès Internet ouvert au public, droit à l'image, mineurs | – | [à valider avec le référent données] |

Sources : [à compléter avec les liens consultés et la date].

## 8. Ressources et budget
*Auteur : Raphaël*

### 8.1 Ressources humaines

| Personne | Lot | Disponibilité estimée | Charge prévue jusqu'à G3 |
|---|---|---|---|
| Raphaël | B + C | [selon rythme alternance] | [en jours] |
| Ethan | A | | |
| Edouard | D + C | | |

### 8.2 Matériel (P3)

| Matériel | Qté | Source privilégiée | Coût si achat/location |
|---|---|---|---|
| Pare-feu (petit serveur ou appliance) | 2 | Réemploi école | [devis] |
| Switch cœur L3 10G | 1-2 | Prêt école / partenaire | [devis] |
| Switch d'accès 48 ports 1G + uplink 10G | 3 | Prêt école / location | [devis] |
| Switch staff/régie PoE | 1 | Réemploi | [devis] |
| Bornes Wi-Fi PoE | 3-4 | Prêt école | [devis] |
| Serveurs Proxmox | 2 | Réemploi | – |
| Câbles RJ45 (2-5 m) | ≈ 130 | Stock école + achat | [devis] |
| Multiprises / rallonges (validées par le site) | selon plan | Site / location | [devis] |
| Switch de rechange préconfiguré | 1 | Prêt | – |
| Onduleur pour la baie | 1 | Réemploi | [devis] |

### 8.3 Logiciels et cloud

Logiciels : tous gratuits / open source (OPNsense, Proxmox, Kea, Unbound, Prometheus, Grafana, Loki, LanCache, Ansible, Terraform).
Cloud : une petite instance + quelques Go de stockage objet sur 2 mois environ → coût faible, à chiffrer précisément pendant la veille.

### 8.4 Budget prévisionnel

| Poste | Montant | Réserve 10 % |
|---|---|---|
| Achats | [à chiffrer] | |
| Locations | [à chiffrer] | |
| Cloud | [à chiffrer] | |
| Consommables | [à chiffrer] | |
| **Total** | | |

Valideur : sponsor campus (G2).

## 9. Planification
*Auteur : Raphaël*

14 sprints de 2 semaines entre le 07/12/2026 et le 25/06/2027, calés sur les portes G2 à G8. Chemin critique : entretien client → audit du site → jauge → architecture → G2 → maquette → G3. Diagramme de Gantt dans `00_Gouvernance/planning.md`.

G1 est en retard : plan de rattrapage avec entretien avant le 18/12/2026.

## 10. Gestion des changements et engagements de service
*Auteur : Raphaël*

- Avant G4 : changements libres mais tracés (commit + ticket).
- Après G4 (28/05/2027) : gel. Tout changement passe par une demande de changement (motif, impact, test, rollback, visa).
- Chaque changement a un retour arrière testé (config précédente dans Git, snapshot de VM).

| Engagement (jour J) | Cible |
|---|---|
| Disponibilité des services critiques | > 99 % sur la plage publique |
| Prise en charge d'un incident P2 | < 10 min |
| Retour nominal après panne critique | < 30 min |
| Isolement d'un poste suspect | < 5 min après décision |

## 11. Risques
*Auteur : Raphaël*

19 risques identifiés, 6 élevés. Les deux principaux : lieu non confirmé (R01) et électricité insuffisante (R02), qui décident de la jauge. Registre complet avec prévention, réponse et pilote : `00_Gouvernance/registre_risques.md`.

## 12. Synthèse et décisions demandées
*Auteur : Ethan*

| Décision demandée | À qui | Pour quand |
|---|---|---|
| Valider l'architecture proposée | Référent / client | G2 |
| Confirmer le lieu et organiser l'audit | Direction campus / ISME | Janvier 2027 |
| Décider la jauge P2 ou P3 | COPIL | G2 |
| Valider le budget | Sponsor campus | G2 |
| Valider la politique de données (inscriptions, logs, image) | Référent données | Avant les inscriptions |
