# Matrice individuelle de traces – Raphaël Jolivel-Savage

| En-tête | |
|---|---|
| Nom | Raphaël Jolivel-Savage |
| Équipe | Groupe Raphaël / Ethan / Edouard |
| Lot principal | B – Systèmes et continuité (+ C comptes et droits) |
| Rôle transverse | P1 : sécurité + exploitation · P2 : chef de projet + client · P3 : qualité + exploitation jour J |
| Suppléant | Edouard (lot B) |
| Périmètre de décision | Choix techniques du lot B, gestion des accès et des secrets |

## Règles de preuve (rappel du sujet §7.1)

Chaque ligne a : une date, une compétence, une action précise, le livrable concerné, un lien vers la trace (fichier, commit, capture), un visa. Les échecs restent avec le diagnostic et la correction.

## Traces

| Date | Compétence | Action | Livrable | Trace / lien | Visa | Écart / suite |
|---|---|---|---|---|---|---|
| 08/12/2026 | BC1.6 | Création du dépôt, de la charte, des conventions, du RACI | L0 | `00_Gouvernance/` – commit SCRUM-1 | | |
| 08/12/2026 | BC1.8 / BC4.4 | Rédaction du registre initial des risques | L0 | `00_Gouvernance/registre_risques.md` | | Revue à chaque sprint |
| 08/12/2026 | BC3.3 / BC3.6 | Projet Ansible : création des VM via l'API Proxmox, rôles base / DNS / DHCP, tests automatiques | L4 | `03_BC3_Mise_en_oeuvre/ansible/` | | À exécuter sur le cluster + captures |
| | | | | | | |

## Suivi par compétence

| Bloc | Compétences couvertes | Prochaine preuve attendue |
|---|---|---|
| BC1 | BC1.6, BC1.7, BC1.8 | Audit du site (BC1.1), sections B du dossier L2 |
| BC2 | | Oral client G3 + analyse individuelle |
| BC3 | | Déploiement DHCP/DNS + sauvegarde testée |
| BC4 | | |
