# Argumentaire avant-vente

| | |
|---|---|
| Ticket | SCRUM-34 |
| Version | 1.0 – 08/12/2026 |
| Auteurs | Ethan (client), Raphaël, Edouard |
| Compétence | BC2.2 |

Le sujet demande d'argumenter chaque choix par **un besoin, un risque, un coût et une condition de reprise**. On garde ce format pour chaque grande décision, et on l'utilise pour répondre aux questions pendant l'oral.

## Les choix et leurs arguments

### 1. Jauge progressive (24 → 60 → 100)
| Besoin | Le client veut une LAN réussie, pas forcément la plus grosse |
|---|---|
| Risque | Électricité et lieu pas confirmés : viser 100 directement pourrait tout faire échouer |
| Coût | On n'achète / loue le matériel que pour la jauge validée |
| Reprise | La maquette 24 postes sert de base, on ajoute des switchs d'accès identiques pour monter |

### 2. Postes de jeu en filaire uniquement
| Besoin | Latence stable, pas de coupures en match |
|---|---|
| Risque | Le Wi-Fi saturé par les téléphones du public ferait ramer les joueurs |
| Coût | Câbles et switchs, mais pas besoin de bornes haut de gamme |
| Reprise | Un câble ou un port HS se change en 2 minutes |

### 3. Segmentation en VLAN + pare-feu entre les zones
| Besoin | Les joueurs ne doivent pas toucher à l'admin, au streaming ni aux autres zones |
|---|---|
| Risque | Un poste infecté ou un joueur curieux pourrait casser l'événement |
| Coût | Aucun surcoût : fonction des switchs et du pare-feu |
| Reprise | Règles documentées dans la matrice de flux, config exportable |

### 4. Services critiques en double (pare-feu, DHCP, DNS, hyperviseurs)
| Besoin | Personne ne doit perdre sa connexion à cause d'une seule panne |
|---|---|
| Risque | Un DHCP en panne = plus aucun nouveau joueur connecté |
| Coût | Matériel en réemploi, logiciels gratuits |
| Reprise | Bascule automatique, reprise testée et chronométrée (< 30 min) |

### 5. La LAN ne dépend pas du cloud
| Besoin | L'événement doit continuer même si Internet coupe |
|---|---|
| Risque | Lien Internet du site incertain |
| Coût | Le cloud se limite à 2 petits services peu chers |
| Reprise | Tout est en Terraform ; les sauvegardes sont lisibles ailleurs ; la page de statut peut tourner en local |

### 6. Logiciels open source (OPNsense, Proxmox, Grafana…)
| Besoin | Budget limité, solution maîtrisée par l'équipe |
|---|---|
| Risque | Moins de support éditeur → compensé par la doc et la maquette testée |
| Coût | 0 € de licence |
| Reprise | Outils très répandus, beaucoup de doc, configs en fichiers texte |

### 7. Supervision et page de statut
| Besoin | Savoir qu'un problème arrive avant que les joueurs ne le signalent, informer le public |
|---|---|
| Risque | Sans supervision, on découvre les pannes par les plaintes |
| Coût | Logiciels gratuits, une VM |
| Reprise | Tableaux de bord et alertes partagés avec l'équipe d'exploitation |

## Valeur pour le client (à dire simplement)

- **Une LAN qui tient** : pas de point unique de panne sur le critique, mode dégradé prévu.
- **Un événement sûr** : zones séparées, accès admin protégés, données des joueurs limitées et protégées.
- **Pas de mauvaise surprise** : jauge décidée sur des preuves (électricité, Internet), budget maîtrisé.
- **Reprenable** : une autre équipe peut refaire tourner l'événement l'année suivante avec notre doc.

## Objections probables et réponses

| Objection | Réponse |
|---|---|
| « Pourquoi pas directement 100 joueurs ? » | On veut 100 si le lieu et l'électricité le permettent. Pour l'instant on n'a pas les preuves (≈ 21 circuits 16 A nécessaires). On décide à G2 puis G5. |
| « Ça coûte combien ? » | Logiciels gratuits, matériel en réemploi en priorité. Le budget réel dépend de la jauge et des prêts : chiffré dans le dossier. |
| « Et si Internet tombe ? » | Le jeu en LAN continue, les services locaux restent en place ; le streaming et les jeux en ligne sont coupés, on prévient via la page de statut et au micro. |
| « Et si un joueur pirate le réseau ? » | Il ne voit que la zone joueurs. On peut isoler son poste en moins de 5 minutes, les logs sont conservés. |
| « Pourquoi du cloud si tout est local ? » | Pour 2 choses qui doivent rester accessibles même si la salle a un problème : la page de statut et la copie des sauvegardes. |
| « Qui gère le jour J ? » | Un responsable d'exploitation qui décide, un lead réseau, un lead systèmes, un référent sécurité et du support, chacun avec une doublure. |
