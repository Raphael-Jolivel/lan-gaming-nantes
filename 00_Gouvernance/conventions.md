# Conventions de nommage et de travail

| | |
|---|---|
| Ticket | SCRUM-18 |
| Version | 1.0 – 08/12/2026 |
| Auteur | Raphaël Jolivel-Savage |

## 1. Fichiers et dossiers

- Minuscules, sans accents ni espaces, mots séparés par `_` : `matrice_flux.md`, `plan_adressage.md`.
- Documents versionnés hors Git (PDF remis, exports) : `AAAAMMJJ_<livrable>_v<maj>.<min>.pdf`, ex. `20270219_L2_dossier_cadrage_v1.0.pdf`.
- Captures de preuve : `AAAAMMJJ_<ticket>_<objet>.png`, ex. `20270310_SCRUM-45_test_isolation_vlan100.png`.
- Chaque document commence par un en-tête : ticket, version, date, auteur, compétence.

## 2. Git

### Branches
- `main` : protégée, uniquement par pull request relue par 1 personne.
- `feat/SCRUM-xx-description-courte` : nouvelle fonctionnalité ou doc.
- `fix/SCRUM-xx-description-courte` : correction.

### Commits
Format : `SCRUM-xx: verbe à l'infinitif + objet`

```
SCRUM-28: ajouter le schéma logique des VLAN
SCRUM-31: mettre à jour le registre des risques après l'audit du site
```

### Tags
Un tag par porte passée : `G1`, `G2`, `G3`… et un tag pour le corpus figé : `corpus-G2-v1`.

## 3. Équipements

Format : `<site>-<rôle>-<numéro>`. Site = `LAN` (lieu de l'événement), `LAB` (maquette école), `CLD` (cloud).

| Rôle | Code | Exemple |
|---|---|---|
| Pare-feu | FW | `LAN-FW-01`, `LAN-FW-02` |
| Switch cœur | CORE | `LAN-CORE-01` |
| Switch d'accès | SWA | `LAN-SWA-01` |
| Borne Wi-Fi | AP | `LAN-AP-01` |
| Hyperviseur | PVE | `LAN-PVE-01` |
| Serveur / VM | SRV | `LAN-SRV-DNS01`, `LAN-SRV-MON01` |
| Poste joueur | PJ | `LAN-PJ-001` à `LAN-PJ-100` |
| Poste staff | PS | `LAN-PS-01` |

## 4. Réseau

- VLAN : `VLAN<id>-<NOM>`, ex. `VLAN100-JOUEURS`. Liste dans `01_BC1_Cadrage/architecture/plan_adressage.md`.
- Description de port switch : `<équipement d'en face>-<port d'en face>`, ex. `LAN-CORE-01-Te1/0/1`.
- Règles de pare-feu : `<SRC>_vers_<DST>_<service>`, ex. `JOUEURS_vers_SERVICES_DNS`.
- Domaine interne : `lan.sdv-nantes.local` [À VALIDER].

## 5. Comptes

- Comptes nominatifs : `prenom.nom` (utilisateur), `adm-prenom.nom` (admin).
- Aucun compte `admin` / `root` utilisé au quotidien. Les comptes génériques restent dans le coffre, en secours (bris de glace).
- Comptes joueurs : identifiant d'inscription, jamais le nom complet dans les logs exportés.

## 6. Tickets Jira

- Epic = grand thème, ticket = livrable, sous-tâche = action d'une personne.
- Titre : verbe à l'infinitif.
- État : À faire → En cours → En revue → Terminé. Un ticket passe en « Terminé » seulement si la trace existe dans le dépôt.
