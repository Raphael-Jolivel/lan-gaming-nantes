# Plan d'adressage et VLAN

| | |
|---|---|
| Ticket | SCRUM-28 |
| Version | 1.0 – 08/12/2026 |
| Auteur | Ethan (lot A) |
| Compétence | BC1.4, BC3.5 |

Réseau global : **10.44.0.0/16** (44 pour la Loire-Atlantique, facile à retenir). Le 3e octet = numéro de VLAN.

| VLAN | Nom | Réseau | Passerelle (VIP CARP) | Plage DHCP | Taille utile | Usage |
|---|---|---|---|---|---|---|
| 10 | MGMT | 10.44.10.0/24 | 10.44.10.1 | aucune (IP fixes) | 254 | Switchs, bornes, hyperviseurs, interfaces d'admin |
| 20 | SERVICES | 10.44.20.0/24 | 10.44.20.1 | aucune (IP fixes) | 254 | DHCP, DNS, NTP, cache, supervision, logs |
| 30 | STAFF | 10.44.30.0/24 | 10.44.30.1 | .100 → .200 | 254 | Postes orga, postes admin, support |
| 40 | REGIE | 10.44.40.0/24 | 10.44.40.1 | .100 → .150 | 254 | Streaming, caméras, PC régie |
| 50 | PARTENAIRES | 10.44.50.0/24 | 10.44.50.1 | .100 → .200 | 254 | Stands partenaires |
| 60 | INVITES | 10.44.60.0/23 | 10.44.60.1 | 10.44.60.50 → 10.44.61.250 | 510 | Wi-Fi public (téléphones) |
| 100 | JOUEURS | 10.44.100.0/24 | 10.44.100.1 | .10 → .200 | 254 | Postes de jeu filaires |
| 999 | PARKING | – | – | – | – | VLAN natif des trunks et ports inutilisés (aucun routage) |

Durée de bail : 12 h pour les joueurs (une journée), 1 h pour les invités.

## Adresses fixes principales

| Équipement | IP | VLAN |
|---|---|---|
| LAN-FW-01 / LAN-FW-02 | .2 / .3 dans chaque VLAN | tous |
| LAN-CORE-01 / 02 | 10.44.10.11 / .12 | 10 |
| LAN-SWA-01 à 04 | 10.44.10.21 → .24 | 10 |
| LAN-AP-01 à 04 | 10.44.10.31 → .34 | 10 |
| LAN-PVE-01 / 02 | 10.44.10.41 / .42 | 10 |
| QDevice | 10.44.10.43 | 10 |
| LAN-SRV-01 (DHCP/DNS/NTP) | 10.44.20.11 | 20 |
| LAN-SRV-02 (DHCP/DNS/NTP) | 10.44.20.12 | 20 |
| LAN-SRV-MON01 (supervision, logs) | 10.44.20.21 | 20 |
| LAN-SRV-CACHE01 (LanCache) | 10.44.20.31 | 20 |

## Wi-Fi

| SSID | VLAN | Sécurité | Remarque |
|---|---|---|---|
| LAN-STAFF | 30 | WPA3 (ou WPA2-Enterprise si RADIUS en place) | Clé dans le coffre, changée après l'événement |
| LAN-INVITES | 60 | WPA2/WPA3 avec clé affichée, isolation des clients | Débit limité par client |
| (pas de SSID joueurs) | – | – | Postes de jeu en filaire |
