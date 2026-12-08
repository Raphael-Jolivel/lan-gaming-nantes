# Charte projet – LAN Gaming Nantes

| | |
|---|---|
| Ticket | SCRUM-18 |
| Version | 1.0 – 08/12/2026 |
| Auteur | Raphaël Jolivel-Savage (rédaction) – relu par Ethan, Edouard |
| Livrable | L0 – Démarrage |
| Compétence | BC1.6, BC2.3 |

## 1. Pourquoi ce projet

Sup de Vinci Nantes veut organiser une LAN Gaming le **samedi 12 juin 2027** avec un partenaire local (ISME Nantes, pressenti). La promo B3 SRC fait office d'équipe d'ingénierie : on s'occupe de l'infrastructure, de sa sécurité, de sa supervision, de la continuité et de l'exploitation le jour J.

Le vrai enjeu : livrer un service **fiable et reprenable**. Une autre équipe doit pouvoir faire tourner l'infra uniquement avec nos docs, scripts et procédures.

## 2. Parties prenantes

| Qui | Rôle dans le projet |
|---|---|
| Sup de Vinci Nantes / Emineo | Commanditaire |
| Accompagnement client (désigné par l'école) | Interlocuteur client, valide le besoin |
| ISME Nantes | Partenaire pressenti (lieu, public) |
| Responsable pédagogique B3 CPI SRC | Référent, valide les portes et les traces |
| Direction certification | Valide le périmètre certificatif et les grilles |
| Direction campus | Lieu, assurance, électricité, accueil du public |
| Autres groupes de la promo | Coordination sur l'infra commune |
| Notre groupe | Raphaël, Ethan, Edouard |

## 3. Objectifs du groupe

1. Comprendre et reformuler le besoin avant de choisir une techno.
2. Livrer une maquette complète à 24 postes simulés avant G3 (16/04/2027) : c'est le palier obligatoire.
3. Préparer le passage à 60 puis 100 joueurs si le lieu, l'électricité et le budget suivent.
4. Tout documenter pour qu'un tiers puisse reprendre.
5. Garder des traces individuelles datées pour BC1 à BC4.

## 4. Périmètre (résumé)

- **Dedans** : réseau, systèmes, virtualisation, cloud, segmentation, identités, sauvegardes, supervision, logs, automatisation, support, doc, recette, exploitation.
- **Dépendances** (on coordonne, on ne décide pas) : lieu, électricité, accès Internet, inscriptions, tournoi, streaming, partenaires, licences, communication.
- **Hors périmètre** : contrats, validation réglementaire du lieu, travaux électriques, assurance, encaissement, décision d'accueil du public, sécurité des personnes.

Détail dans `01_BC1_Cadrage/besoin/perimetre.md`.

## 5. Façon de travailler

- **Méthode** : Scrum allégé, sprints de 2 semaines, backlog dans Jira (« Projet d'études B3 »).
- **Rituels** :
  - point d'équipe court 2 fois par semaine (15 min, Discord) ;
  - revue de sprint + planification toutes les 2 semaines, avec compte rendu dans `00_Gouvernance/comptes_rendus/` ;
  - point avec le référent toutes les 2 semaines (sept–déc), puis selon le rythme du sujet.
- **Outils** : Jira (tâches), GitHub (dépôt, revues), Discord (échanges), Vaultwarden/Bitwarden (secrets), draw.io ou Mermaid (schémas).
- **Décisions** : prises en point d'équipe, notées dans `00_Gouvernance/decisions.md`. Si désaccord : le chef de projet tranche, et s'il y a un impact client ou certification on remonte au référent.
- **Blocage** : on le signale tout de suite sur Discord + dans le ticket, sans attendre la porte suivante.

## 6. Règles de l'équipe

- Chaque tâche a un propriétaire nommé dans Jira.
- Une procédure est relue par quelqu'un qui ne l'a pas écrite.
- Aucun secret dans le dépôt, aucun compte admin partagé.
- Après le gel technique (G4, 28/05/2027), aucun changement sans demande de changement validée.
- Les échecs restent dans le dossier avec le diagnostic et la correction.
- Chacun met à jour sa matrice de traces au moins une fois par sprint.

## 7. Critères de réussite

| Critère | Mesure |
|---|---|
| Portes passées | GO à chaque porte, ou plan d'action daté si refus |
| Maquette P1 | 24 postes simulés + 4 incidents injectés gérés avant G3 |
| Reprise par un tiers | Runbook exécuté sans aide de l'auteur (PV de répétition) |
| Traces | Matrice individuelle à jour à chaque revue |
| Service jour J | Services critiques > 99 % de dispo, incident P2 pris en charge en moins de 10 min |

## 8. Validation

| Nom | Rôle | Date | Visa |
|---|---|---|---|
| Raphaël Jolivel-Savage | | | |
| Ethan | | | |
| Edouard | | | |
| Référent pédagogique | | | |
