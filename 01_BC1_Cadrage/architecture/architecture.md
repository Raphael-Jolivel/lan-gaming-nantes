# Architecture technique – logique et physique

| | |
|---|---|
| Ticket | SCRUM-28 |
| Version | 1.0 – 08/12/2026 – proposition, à ajuster après l'audit du site |
| Auteurs | Ethan (réseau, lot A), Raphaël (systèmes, lot B), Edouard (cloud, lot D) |
| Compétence | BC1.4, BC4.1 |

## 1. Principes

1. **Le jeu ne dépend pas du cloud.** Tout ce qui est critique (DHCP, DNS, pare-feu, supervision) tourne sur place. Si Internet coupe, la LAN continue.
2. **Une zone = un VLAN**, et tout passe par le pare-feu entre zones. Par défaut, tout est refusé.
3. **Pas de point unique de panne sur le critique** quand le matériel le permet : pare-feu en paire, 2 hyperviseurs, services doublés.
4. **Tout est reconstructible depuis le dépôt** : configs sauvegardées, VM déployées par scripts.
5. **Réemploi d'abord** : on part du matériel de l'école et des prêts avant d'acheter.

## 2. Schéma logique

```mermaid
flowchart TB
    INET((Internet))
    subgraph CLOUD["Cloud (hébergeur FR)"]
        STATUS[Page de statut]
        BKP[(Stockage objet chiffré<br/>sauvegardes configs)]
    end
    INET --- CLOUD
    INET --- FW

    FW["Pare-feu OPNsense x2 (HA)<br/>routage inter-VLAN, filtrage, QoS, VPN admin"]

    FW --- V10["VLAN 10 MGMT<br/>switchs, bornes, hyperviseurs, iDRAC"]
    FW --- V20["VLAN 20 SERVICES<br/>DHCP, DNS, NTP, cache, supervision, logs"]
    FW --- V30["VLAN 30 STAFF<br/>postes orga + admin"]
    FW --- V40["VLAN 40 REGIE<br/>streaming"]
    FW --- V50["VLAN 50 PARTENAIRES"]
    FW --- V60["VLAN 60 INVITES<br/>Wi-Fi public"]
    FW --- V100["VLAN 100 JOUEURS<br/>postes de jeu filaires"]
```

## 3. Schéma physique (cible P3 – 100 joueurs)

```mermaid
flowchart TB
    BOX[Arrivée Internet du site] --> FW1[LAN-FW-01]
    BOX --> FW2[LAN-FW-02]
    FW1 <-->|sync HA| FW2
    FW1 -->|10G| CORE1[LAN-CORE-01]
    FW2 -->|10G| CORE2[LAN-CORE-02]
    CORE1 <-->|stack / LACP| CORE2

    CORE1 -->|10G| SWA1[LAN-SWA-01<br/>48 x 1G joueurs]
    CORE2 -->|10G| SWA1
    CORE1 -->|10G| SWA2[LAN-SWA-02<br/>48 x 1G joueurs]
    CORE2 -->|10G| SWA2
    CORE1 -->|10G| SWA3[LAN-SWA-03<br/>48 x 1G joueurs]
    CORE2 -->|10G| SWA3
    CORE1 -->|1G| SWA4[LAN-SWA-04<br/>staff, régie, PoE bornes]

    SWA4 --> AP1[LAN-AP-01]
    SWA4 --> AP2[LAN-AP-02]
    SWA4 --> AP3[LAN-AP-03]
    SWA4 --> REGIE[PC régie]

    CORE1 -->|10G| PVE1[LAN-PVE-01]
    CORE2 -->|10G| PVE2[LAN-PVE-02]
    CORE1 --> QDEV[QDevice<br/>arbitre cluster]
```

Si on n'a qu'un seul switch cœur ou pas de 10G : un seul cœur, uplinks en 2 × 1G agrégés, et un switch de rechange préconfiguré. On le documente comme risque accepté.

## 4. Composants et choix

| Composant | Choix proposé | Pourquoi (besoin / risque / coût / reprise) |
|---|---|---|
| Pare-feu / routeur | OPNsense, 2 instances en HA (CARP) | Gratuit, filtrage + QoS + logs intégrés, bascule auto ; config exportable en XML → facile à reprendre |
| Cœur de réseau | 2 switchs L2/L3 manageables, liens 10G si dispo | Agrège les switchs d'accès ; redondance |
| Accès | Switchs 48 ports 1G manageables, uplink 10G | 1 Gbit/s par poste (socle du sujet) ; surallocation 48:10 ≈ 4,8:1, largement assez pour du jeu |
| Wi-Fi | 3-4 bornes PoE, SSID STAFF et INVITES | Staff et téléphones ; les postes de jeu restent en filaire |
| Virtualisation | Proxmox VE, 2 nœuds + QDevice | Déjà maîtrisé (alternance), gratuit, cluster et sauvegardes intégrés |
| DHCP | Kea DHCP en paire (mode HA) sur 2 VM Debian | Si une VM tombe, l'autre sert les baux |
| DNS | Unbound (résolveur) sur les 2 mêmes VM | Résolution locale + cache, marche sans Internet pour les noms internes |
| NTP | Chrony sur les VM services | Logs horodatés cohérents (preuve) |
| Cache mises à jour | LanCache | Évite que 100 mises à jour Steam saturent le lien |
| Supervision | Prometheus + Grafana + Alertmanager, SNMP exporter pour les switchs | Dashboards, seuils, alertes ; configs en fichiers texte → versionnables |
| Logs | Loki (+ syslog des switchs et du pare-feu) | Centraliser les logs horodatés, export de preuves |
| Sauvegarde configs | Oxidized (switchs) + export OPNsense → dépôt Git + copie chiffrée cloud | Restauration rapide d'un équipement |
| Sauvegarde VM | Proxmox Backup (vzdump) sur stockage local + copie chiffrée cloud (restic) | Règle 3-2-1 simplifiée |
| Automatisation | Ansible (configs), Terraform (cloud) | Rejouable, idempotent, preuve BC3/BC4 |
| Secrets | Coffre Bitwarden/Vaultwarden de l'équipe, Ansible Vault | Aucun secret dans le dépôt |
| Accès admin | Uniquement depuis VLAN 30 (postes admin) ou VPN WireGuard, comptes nominatifs | Pas d'admin exposé, traçabilité |

## 5. Service cloud retenu

Le sujet demande **un** service cloud utile, chiffré, surveillé et réversible. On propose :

| Service | Rôle | Pourquoi cloud |
|---|---|---|
| **Page de statut publique** (Uptime Kuma sur une petite instance) | Informe les joueurs et le staff de l'état des services, même si la LAN a un problème | Doit rester joignable depuis l'extérieur |
| **Stockage objet chiffré** | Sauvegarde externalisée des configs et des VM critiques | Copie hors site en cas de panne / perte du matériel |

- **Hébergeur** : un fournisseur français/européen (OVHcloud ou Scaleway) [À COMPARER dans la veille, critères : coût, localisation des données, MFA, API Terraform].
- **Sécurité** : MFA sur la console, un compte IAM par personne, clés API dans le coffre, chiffrement côté client (restic) avant envoi.
- **Réversibilité** : tout est décrit en Terraform ; les sauvegardes sont au format restic, lisibles ailleurs ; la page de statut peut tourner en local sur Proxmox.
- **Mode sans Internet** : la LAN ne dépend pas du cloud. Une copie locale de la page de statut est affichée sur écran dans la salle.

## 6. Maquette P1 (24 postes simulés)

Tout tourne sur Proxmox (matériel école ou serveur perso) :

```mermaid
flowchart LR
    subgraph PVE["Proxmox – maquette"]
        FWA[OPNsense A] <--> FWB[OPNsense B]
        FWA --- BR[Bridge VLAN-aware<br/>VLAN 10/20/30/40/50/60/100]
        FWB --- BR
        BR --- SRV1[VM srv-01<br/>Kea + Unbound]
        BR --- SRV2[VM srv-02<br/>Kea + Unbound]
        BR --- MON[VM supervision<br/>Prometheus, Grafana, Loki]
        BR --- CACHE[VM LanCache]
        BR --- CLI[24 conteneurs LXC<br/>clients simulés + iperf]
    end
```

Les 4 incidents à injecter (plan de secours du sujet) : perte DHCP, saturation / coupure de lien, compromission simulée d'un poste, panne du service cloud.

## 7. Ce qu'il reste à décider

| Point | Dépend de | Pour |
|---|---|---|
| Matériel physique exact (marques, modèles) | Inventaire de l'école / prêts | G2 |
| 10G ou 2 × 1G agrégés | Matériel dispo + mesures | G2 |
| Serveurs de jeu locaux ou non | Jeux choisis | G2 |
| Hébergeur cloud | Veille comparative | G2 |
