# Numérique responsable et sobriété

| | |
|---|---|
| Ticket | SCRUM-30 |
| Version | 1.0 – 08/12/2026 |
| Auteur | Edouard (lot D) – relu par Raphaël |
| Compétence | BC1.3 |

Une LAN de 100 joueurs consomme beaucoup (≈ 55 kW de PC en charge). On ne peut pas changer ça, mais on peut éviter de gaspiller sur ce qu'on maîtrise : l'infra, le matériel et les données.

## 1. Nos choix

| Domaine | Ce qu'on fait | Pourquoi |
|---|---|---|
| Matériel | Réemploi du matériel de l'école et prêts avant tout achat ; si achat, reconditionné en priorité | La fabrication est la plus grosse part de l'impact d'un équipement |
| Matériel | Pas de surdimensionnement : 10G uniquement si les mesures le justifient | Le sujet le demande, et ça évite d'acheter pour rien |
| Virtualisation | Tous les services sur 2 hyperviseurs au lieu de serveurs dédiés | Moins de machines allumées |
| Maquette | Maquette 100 % virtuelle pour P1 | Pas de matériel physique tant que la jauge n'est pas décidée |
| Réseau | LanCache pour les mises à jour | Une mise à jour téléchargée une fois au lieu de 100 |
| Réseau | Pas de Wi-Fi pour les postes de jeu, bornes en nombre juste | Moins d'équipements, moins d'interférences |
| Cloud | Un seul service cloud, petite instance, hébergeur en France / UE | Pas de ressources inutiles, données en Europe |
| Cloud | Ressources éteintes / supprimées après l'événement (Terraform `destroy`) | Pas de facture ni de conso qui traîne |
| Données | Minimisation : on ne collecte que ce dont on a besoin, durée de conservation définie | RGPD + moins de stockage |
| Logs | Rétention courte (30 jours après l'événement, sauf preuves pour le dossier) | Stockage limité |
| Énergie | Équipements allumés le plus tard possible et éteints dès la fin ; pas de veille la nuit avant | Économie simple |
| Accessibilité | Supports lisibles (contraste, taille), consignes simples pour les joueurs | Inclusion (BC2.4) |

## 2. Indicateurs qu'on suivra

| Indicateur | Comment | Cible |
|---|---|---|
| Part de matériel réemployé ou prêté | Inventaire | > 80 % |
| Nombre d'équipements actifs | Inventaire | Le minimum qui respecte le socle |
| Énergie consommée par l'infra (hors PC joueurs) | Wattmètre sur la baie, relevé pendant la journée | À mesurer, objectif < 3 kW |
| Volume économisé par le cache | Stats LanCache | À mesurer |
| Coût cloud | Facture / console | Proche de 0 après l'événement |
| Données conservées après J+30 | Vérification | Uniquement les preuves anonymisées |

## 3. Limites

L'essentiel de la conso vient des PC des joueurs, qu'on ne contrôle pas. On peut seulement le mesurer pour le plan électrique et le mettre dans le bilan.
