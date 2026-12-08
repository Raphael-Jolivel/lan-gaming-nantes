# Rotation des rôles transverses

| | |
|---|---|
| Ticket | SCRUM-20 |
| Version | 1.0 – 08/12/2026 |
| Auteur | Raphaël Jolivel-Savage |
| Compétence | BC2.3, BC2.4 |

## Ce que demande le sujet

- Les rôles transverses changent **au moins une fois avant G3** (16/04/2027).
- Chaque membre fait au moins : une activité de **cadrage ou coordination**, une activité **technique** et une activité de **transmission**.

## Planning de rotation

On fait 3 périodes, donc chacun passe par chaque grand rôle.

| Rôle | Période 1 : G0 → G2 (17/09/2026 → 19/02/2027) | Période 2 : G2 → G3 (20/02 → 16/04/2027) | Période 3 : G3 → G8 (17/04 → 25/06/2027) |
|---|---|---|---|
| Chef de projet + responsable client | Ethan | Raphaël | Edouard |
| Responsable qualité et documentation | Edouard | Ethan | Raphaël |
| Responsable sécurité | Raphaël | Edouard | Ethan |
| Responsable exploitation | Raphaël | Ethan | Raphaël (jour J) |
| Suppléant chef de projet | Edouard | Ethan | Raphaël |

Pour le jour J (12/06/2027), on reprend les fonctions du sujet (§10) :

| Fonction jour J | Titulaire | Doublure |
|---|---|---|
| Responsable exploitation | Raphaël | Edouard |
| Lead réseau | Ethan | Raphaël |
| Lead systèmes / cloud | Edouard | Raphaël |
| Référent sécurité | Ethan | Edouard |
| Support participants | renfort autres groupes | |

À recaler avec les autres groupes de la promo, puisque le jour J est commun.

## Activités couvertes par chacun

| Membre | Cadrage / coordination | Technique | Transmission |
|---|---|---|---|
| Raphaël | Chef de projet P2, oral client | Lot B (Proxmox, DHCP/DNS, sauvegardes) + comptes | Runbook services, formation du suppléant lot B |
| Ethan | Chef de projet P1, entretien client | Lot A (VLAN, firewall, Wi-Fi) | Fiches de test réseau, relecture qualité P2 |
| Edouard | Chef de projet P3, REX | Lot D (IaC, supervision, cloud) | Base de connaissances support, doc qualité P1 |

## Passation à chaque changement

À chaque fin de période, on fait une passation de 30 min, notée dans `comptes_rendus/` :

1. Ce qui est en cours (tickets ouverts, décisions en attente).
2. Les risques ouverts du rôle.
3. Les contacts et les prochaines échéances.
4. Visa des deux personnes (sortant / entrant).

| Passation | Date prévue | Sortant → entrant | Fait |
|---|---|---|---|
| Fin P1 | 20/02/2027 | Ethan → Raphaël (CP) | ☐ |
| Fin P2 | 17/04/2027 | Raphaël → Edouard (CP) | ☐ |
