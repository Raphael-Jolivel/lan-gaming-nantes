# Déroulé de l'oral avant-vente

| | |
|---|---|
| Ticket | SCRUM-35 |
| Version | 1.0 – 08/12/2026 |
| Devant | Client + référent pédagogique |
| Date | [à confirmer – prévu autour de G3, 16/04/2027] |
| Durée | 20 min de présentation + 10 min de questions [à confirmer] |
| Support | `support_presentation.md` (Marp → PDF) |
| Compétence | BC2.1, BC2.2, BC2.3 |

## Répartition du temps et des parties

| Temps | Partie | Slides | Qui parle |
|---|---|---|---|
| 0:00 – 2:00 | Intro, équipe, ce qu'on a compris du besoin | 1-3 | Ethan |
| 2:00 – 5:00 | Périmètre et jauge progressive | 4-5 | Ethan |
| 5:00 – 9:00 | Architecture : zones, réseau, sécurité | 6-7 | Ethan |
| 9:00 – 12:00 | Services, continuité, que se passe-t-il si… | 8-9 | Raphaël |
| 12:00 – 14:30 | Cloud, supervision, numérique responsable | 10-11 | Edouard |
| 14:30 – 17:00 | Planning, budget, risques | 12-13 | Raphaël |
| 17:00 – 19:00 | Ce qu'on demande au client (décisions) | 14 | Edouard |
| 19:00 – 20:00 | Conclusion | 15 | Ethan |
| 20:00 – 30:00 | Questions | – | Celui dont c'est le lot répond, les autres complètent |

## Règles pour l'oral

- On parle au **client**, pas au prof : pas de jargon sans l'expliquer (« VLAN = zone séparée du réseau »).
- Une idée par slide, on ne lit pas.
- Chaque choix : le besoin, le risque, le coût, la reprise (voir `argumentaire.md`).
- On reformule les questions avant de répondre.
- Si on ne sait pas : « on n'a pas encore la réponse, on revient vers vous avant le [date] », et on le note.
- Un membre prend des notes pendant les questions (Edouard pendant que les autres parlent, Raphaël pendant sa propre partie si besoin).

## Questions probables du jury (tirées du §30 du sujet)

| Question | Qui répond | Piste de réponse |
|---|---|---|
| Quel besoin précis justifie ce choix technique ? | Celui du lot | Revenir à l'exigence EX-xxx et au compte rendu client |
| Quelle preuve montre que ça marche en charge et en mode dégradé ? | Raphaël | Tests sur la maquette 24 postes, mesures avant / pendant / après, fiches de test |
| Quel risque résiduel acceptez-vous, validé par qui ? | Raphaël | Ex. un seul switch cœur si pas de 2e : switch de rechange préconfiguré, accepté en G2 par le référent |
| Comment une équipe tierce reprend-elle le service ? | Edouard | Runbook, configs dans Git, répétition prévue avant G5 |
| Qu'avez-vous automatisé et quel risque d'erreur disparaît ? | Edouard | Ansible / Terraform : plus d'oubli de règle ou de config différente entre 2 équipements |
| Comment sont protégés les secrets, les identités, les données ? | Raphaël | Coffre, comptes nominatifs, MFA cloud, minimisation, chiffrement |
| Quelle contribution personnelle apparaît dans le dépôt ? | Chacun | Montrer sa matrice de traces et ses commits |
| Quel changement avez-vous refusé ou différé, et pourquoi ? | Ethan | [à remplir avec un vrai exemple du journal des décisions] |

## Répétitions

| Date | Type | Chrono | Points à corriger |
|---|---|---|---|
| | Répétition à 3 | | |
| | Répétition devant un autre groupe | | |
| | Répétition finale | | |

## Le jour de l'oral

- [ ] PDF du support sur 2 clés USB + en ligne
- [ ] Démo ou vidéo de secours de la maquette prête
- [ ] Dossier de cadrage imprimé (1 exemplaire jury)
- [ ] Chrono / montre
- [ ] Compte rendu de l'oral rédigé dans les 48 h (`00_Gouvernance/comptes_rendus/`)
