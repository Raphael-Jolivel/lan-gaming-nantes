# LAN Gaming Nantes – Projet d'études B3 SRC

Dépôt du groupe **Raphaël Jolivel-Savage, Ethan, Edouard** – Sup de Vinci Nantes, promo B3 CPI SRC 2026-2027.

Événement visé : **samedi 12 juin 2027**, avec ISME Nantes comme partenaire pressenti.
Objectif : concevoir, déployer, sécuriser, superviser et exploiter l'infrastructure d'une LAN Gaming (de 24 postes simulés à 100 joueurs max).

## Organisation du dépôt

| Dossier | Contenu |
|---|---|
| `00_Gouvernance` | Charte, conventions, rôles, RACI, rotation, planning, risques, décisions, modèles |
| `01_BC1_Cadrage` | Besoin client, audit du site, périmètre, jauge, architecture, flux, numérique responsable, dossier L2 |
| `02_BC2_Coordination` | Support client, argumentaire, déroulé de l'oral |
| `03_BC3_Mise_en_oeuvre` | Configs, scripts, supervision, tests (à partir de G2) |
| `04_BC4_Cloud` | Architecture cloud, IaC, coûts, sécurité (à partir de G2) |
| `05_Exploitation` | Runbook, inventaire, changements, recette, incidents |
| `06_REX` | Bilan client, KPI, écarts, amélioration |
| `INDIVIDUEL_<Nom>` | Matrice de traces, contributions, analyse BC2, dossiers BC3/BC4 |

## Lien avec le Jira (Projet d'études B3)

| Ticket | Sous-tâche | Fichier |
|---|---|---|
| SCRUM-1 | SCRUM-18 Charte et conventions | `00_Gouvernance/charte_projet.md`, `00_Gouvernance/conventions.md` |
| | SCRUM-19 Lots et rôles | `00_Gouvernance/roles_lots_raci.md` |
| | SCRUM-20 Rotation des rôles | `00_Gouvernance/rotation_roles.md` |
| | SCRUM-21 Planning prévisionnel | `00_Gouvernance/planning.md` |
| | SCRUM-22 Structure de traces | `INDIVIDUEL_*/matrice_traces.md`, `00_Gouvernance/modeles/` |
| SCRUM-2 | SCRUM-23 Questionnaire client | `01_BC1_Cadrage/besoin/questionnaire_client.md` |
| | SCRUM-24 Compte rendu + MoSCoW | `01_BC1_Cadrage/besoin/compte_rendu_besoin.md` |
| | SCRUM-25 Audit technique du lieu | `01_BC1_Cadrage/besoin/audit_site.md` |
| | SCRUM-26 Périmètre et dépendances | `01_BC1_Cadrage/besoin/perimetre.md` |
| | SCRUM-27 Jauge | `01_BC1_Cadrage/besoin/jauge.md` |
| SCRUM-3 | SCRUM-28 Schémas d'architecture | `01_BC1_Cadrage/architecture/architecture.md`, `plan_adressage.md` |
| | SCRUM-29 Flux et bande passante | `01_BC1_Cadrage/architecture/matrice_flux.md`, `dimensionnement.md` |
| | SCRUM-30 Numérique responsable | `01_BC1_Cadrage/numerique_responsable.md` |
| | SCRUM-31 Registre des risques | `00_Gouvernance/registre_risques.md` |
| SCRUM-5 | SCRUM-32 Dossier de cadrage L2 | `01_BC1_Cadrage/dossier_cadrage_L2.md` |
| | SCRUM-33 Support de présentation | `02_BC2_Coordination/support_presentation.md` (Marp) |
| | SCRUM-34 Argumentaire | `02_BC2_Coordination/argumentaire.md` |
| | SCRUM-35 Oral | `02_BC2_Coordination/deroule_oral.md` |
| | SCRUM-36 Analyse individuelle | `INDIVIDUEL_*/analyse_dynamique_BC2.md` |
| Prototype | Premiers tests Ansible sur le cluster Proxmox | `03_BC3_Mise_en_oeuvre/ansible/` |

Dans chaque commit, on met la référence du ticket (voir `00_Gouvernance/conventions.md`).

## Règles de base

- Aucun mot de passe, clé ou token dans le dépôt (voir `.gitignore`). Les secrets vont dans le coffre (Bitwarden/Vaultwarden de l'équipe).
- Pas de compte admin partagé : un compte nominatif par personne.
- Tout ce qui est marqué **[À VALIDER]** est une hypothèse à confirmer avec le client ou le site.

## Mettre le dépôt sur GitHub

```bash
cd lan-gaming-nantes
git init -b main
git add .
git commit -m "SCRUM-1: initialisation du dépôt"
# créer un dépôt vide "lan-gaming-nantes" sur GitHub (privé), puis :
git remote add origin git@github.com:<compte>/lan-gaming-nantes.git
git push -u origin main
```

Ajouter Ethan, Edouard et le référent pédagogique en collaborateurs, et protéger la branche `main` (pull request obligatoire, 1 relecture).

Le support de présentation est écrit en Markdown [Marp](https://marp.app/) : extension VS Code « Marp for VS Code », puis *Export Slide Deck* en PDF ou PPTX.
