# Dimensionnement de la bande passante

| | |
|---|---|
| Ticket | SCRUM-29 |
| Version | 1.0 – 08/12/2026 – hypothèses à valider par des mesures |
| Auteur | Ethan (lot A) |
| Compétence | BC1.4, BC3.6 |

> Ces chiffres sont des hypothèses de départ. On les remplace par des mesures dès qu'on a les jeux choisis et la maquette (iperf3, capture de trafic sur un vrai match).

## 1. Hypothèses par usage

| Usage | Hypothèse descendante | Hypothèse montante | Remarque |
|---|---|---|---|
| Joueur en match en ligne (jeu + voix) | 1 Mbit/s | 0,3 Mbit/s | Les jeux compétitifs consomment peu ; on prend large |
| Appareil Wi-Fi (staff, invité) | 1 Mbit/s | 0,25 Mbit/s | Moyenne, débit limité par client |
| Flux streaming 1080p | – | 8 Mbit/s par flux | Hypothèse 2 flux |
| Régie (retours, chat, navigateur) | 10 Mbit/s | 2 Mbit/s | |
| Services (sauvegardes cloud, supervision) | 5 Mbit/s | 5 Mbit/s | Sauvegardes lancées hors plage de jeu |
| Mises à jour de jeux | 30 Mbit/s plafonnés | – | Passent par LanCache, débit limité par QoS |

## 2. Calcul Internet

| | P2 – 60 joueurs | P3 – 100 joueurs |
|---|---|---|
| Joueurs ↓ | 60 × 1 = 60 | 100 × 1 = 100 |
| Wi-Fi ↓ | 20 × 1 = 20 | 40 × 1 = 40 |
| Régie ↓ | 10 | 10 |
| Services ↓ | 5 | 5 |
| Mises à jour ↓ | 30 | 30 |
| **Total ↓** | **125 Mbit/s** | **185 Mbit/s** |
| **Avec marge 25 % ↓** | **≈ 155 Mbit/s** | **≈ 230 Mbit/s** |
| Streaming ↑ | 2 × 8 = 16 | 16 |
| Joueurs ↑ | 60 × 0,3 = 18 | 30 |
| Wi-Fi + régie + services ↑ | 12 | 17 |
| **Total ↑** | **46 Mbit/s** | **63 Mbit/s** |
| **Avec marge 25 % ↑** | **≈ 60 Mbit/s** | **≈ 80 Mbit/s** |

**Besoin :** un lien d'au moins **250 Mbit/s descendant / 100 Mbit/s montant** pour P3. Une fibre classique (≥ 500 Mbit/s symétrique) suffit si elle est dédiée ou au moins pas partagée avec tout le bâtiment.

## 3. QoS (ordre de priorité sur le lien Internet)

1. Streaming régie (débit garanti 20 Mbit/s ↑)
2. Trafic de jeu (ports des jeux)
3. DNS, NTP, services
4. Navigation staff et partenaires
5. Invités (limités à 2 Mbit/s par client)
6. Mises à jour (plafonnées à 30 Mbit/s, de préférence via le cache)

## 4. Réseau local

| Lien | Débit | Charge estimée | Commentaire |
|---|---|---|---|
| Poste joueur → switch d'accès | 1 Gbit/s | quelques Mbit/s en jeu | Socle du sujet |
| Switch d'accès → cœur | 10 Gbit/s (ou 2 × 1G agrégés) | < 1 Gbit/s | 48 ports / 10G = surallocation 4,8:1 |
| Cœur → pare-feu | 10 Gbit/s | trafic inter-VLAN + Internet | Le pare-feu doit tenir ≥ 1 Gbit/s filtré |
| Cœur → Proxmox | 10 Gbit/s | cache + sauvegardes | Le cache peut pousser fort en début de journée |

## 5. Mesures à faire pour valider

| Mesure | Outil | Quand | Trace |
|---|---|---|---|
| Négociation 1G sur un port d'accès | `ethtool` / interface switch | Maquette physique | Capture |
| Débit poste → serveur | iperf3 | Maquette | Fiche de test |
| Débit réel du lien du site | iperf3 / speedtest | Audit du site | `audit_site.md` |
| Trafic réel d'un match | Capture (Wireshark) sur 10 min | Dès que les jeux sont connus | Fichier + analyse |
| Latence / perte en charge | ping + iperf en parallèle | Recette | Mesures avant / pendant / après |
