# Matrice des flux réseau

| | |
|---|---|
| Ticket | SCRUM-29 |
| Version | 1.0 – 08/12/2026 |
| Auteur | Ethan (lot A), relu par Raphaël (sécurité) |
| Compétence | BC1.4, BC3.5, BC4.3 |

Règle par défaut sur le pare-feu : **tout ce qui n'est pas listé est refusé et journalisé.**

## 1. Matrice synthétique (source en ligne → destination en colonne)

| Source ↓ / Dest. → | MGMT | SERVICES | STAFF | REGIE | PARTEN. | INVITES | JOUEURS | Internet |
|---|---|---|---|---|---|---|---|---|
| **MGMT** | ✅ | ✅ syslog, NTP, SNMP traps | ❌ | ❌ | ❌ | ❌ | ❌ | ⚠️ mises à jour équipements |
| **SERVICES** | ✅ SNMP, SSH (sauvegarde configs) | ✅ | ❌ | ❌ | ❌ | ❌ | ❌ | ✅ DNS, NTP, HTTPS (cache, sauvegardes cloud) |
| **STAFF** | ⚠️ postes admin seulement : SSH, HTTPS | ✅ DNS, NTP, Grafana | ✅ | ⚠️ support | ❌ | ❌ | ⚠️ support (ping) | ✅ |
| **REGIE** | ❌ | ✅ DNS, NTP | ❌ | ✅ | ❌ | ❌ | ❌ | ✅ priorité haute (RTMP/SRT) |
| **PARTENAIRES** | ❌ | ✅ DNS | ❌ | ❌ | ✅ | ❌ | ❌ | ✅ |
| **INVITES** | ❌ | ✅ DNS | ❌ | ❌ | ❌ | ❌ (isolation clients) | ❌ | ✅ débit limité |
| **JOUEURS** | ❌ | ✅ DNS, NTP, DHCP, LanCache | ❌ | ❌ | ❌ | ❌ | ✅ (jeu en LAN) | ✅ ports des jeux + HTTPS |

✅ autorisé · ⚠️ autorisé avec restriction · ❌ refusé + log

## 2. Détail des règles

| ID | Nom | Source | Destination | Protocole / port | Action | Log | Justification |
|---|---|---|---|---|---|---|---|
| F01 | TOUS_vers_SERVICES_DHCP | Tous VLAN clients | LAN-SRV-01/02 | UDP 67/68 (relais) | Autoriser | Non | Obtenir une IP |
| F02 | TOUS_vers_SERVICES_DNS | Tous VLAN | LAN-SRV-01/02 | UDP/TCP 53 | Autoriser | Non | Résolution |
| F03 | TOUS_vers_SERVICES_NTP | MGMT, SERVICES, STAFF, JOUEURS | LAN-SRV-01/02 | UDP 123 | Autoriser | Non | Heure commune pour les logs |
| F04 | JOUEURS_vers_SERVICES_CACHE | JOUEURS | LAN-SRV-CACHE01 | TCP 80/443 | Autoriser | Non | Mises à jour via cache |
| F05 | JOUEURS_vers_INTERNET_JEUX | JOUEURS | Internet | Ports des jeux retenus [à lister] + TCP 443 | Autoriser | Oui (échantillon) | Jeu en ligne |
| F06 | JOUEURS_vers_JOUEURS | JOUEURS | JOUEURS | Tous | Autoriser (même VLAN) | Non | Jeu en LAN ; isolation possible au cas par cas |
| F07 | REGIE_vers_INTERNET_STREAM | REGIE | Internet | TCP 1935 (RTMP), UDP SRT, TCP 443 | Autoriser + file QoS haute | Oui | Diffusion |
| F08 | ADMIN_vers_MGMT | Postes admin (alias, VLAN 30) | MGMT | TCP 22, 443 | Autoriser | Oui | Administration |
| F09 | VPN_ADMIN_vers_MGMT | VPN WireGuard (comptes nominatifs) | MGMT, SERVICES | TCP 22, 443, 3000 | Autoriser | Oui | Admin à distance |
| F10 | SERVICES_vers_MGMT_SUPERVISION | LAN-SRV-MON01 | MGMT | UDP 161 (SNMP), TCP 22 (Oxidized) | Autoriser | Non | Supervision et sauvegarde des configs |
| F11 | MGMT_vers_SERVICES_LOGS | MGMT | LAN-SRV-MON01 | UDP 514 (syslog) | Autoriser | Non | Logs centralisés |
| F12 | STAFF_vers_SERVICES_GRAFANA | STAFF | LAN-SRV-MON01 | TCP 3000 | Autoriser | Non | Tableaux de bord |
| F13 | SERVICES_vers_CLOUD | LAN-SRV-MON01, PVE | Cloud (IP fixes) | TCP 443 | Autoriser | Oui | Sauvegardes chiffrées, page de statut |
| F14 | INVITES_vers_INTERNET | INVITES | Internet | TCP 80/443, UDP 443 | Autoriser, limité | Non | Navigation |
| F15 | DEFAUT_REFUS | Tous | Tous | Tous | **Refuser** | **Oui** | Tout le reste |

Isolement d'un poste suspect : désactivation du port switch (ou règle de blocage sur l'IP) en moins de 5 minutes, logs conservés.
