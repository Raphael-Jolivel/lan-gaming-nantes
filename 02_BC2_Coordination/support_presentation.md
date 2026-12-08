---
marp: true
theme: default
paginate: true
size: 16:9
style: |
  section { font-family: 'Segoe UI', Arial, sans-serif; font-size: 26px; }
  h1 { color: #1d3557; }
  h2 { color: #1d3557; }
  table { font-size: 22px; }
  footer { color: #888; }
footer: "LAN Gaming Nantes – Groupe Raphaël / Ethan / Edouard – Sup de Vinci Nantes B3 SRC"
---

<!-- Ticket SCRUM-33 – Support de présentation client – v1.0 – 08/12/2026 -->

# LAN Gaming Nantes
## Proposition d'infrastructure

Samedi 12 juin 2027

Raphaël Jolivel-Savage · Ethan · Edouard
B3 Systèmes, Réseaux & Cloud – Sup de Vinci Nantes

---

## Qui fait quoi

| | Rôle |
|---|---|
| **Ethan** | Réseau et sécurité · chef de projet |
| **Raphaël** | Serveurs, sauvegardes, comptes · sécurité |
| **Edouard** | Cloud, supervision, support · qualité |

---

## Ce qu'on a compris

- Une LAN **fiable** pour les étudiants SDV et ISME
- Un tournoi et une **diffusion en direct**
- L'événement doit **continuer même si Internet coupe**
- Les données des joueurs doivent être **protégées**
- Une autre équipe doit pouvoir **reprendre** l'installation

*[à ajuster avec les mots du client après l'entretien]*

---

## Ce qu'on fait / ce qu'on ne fait pas

| On s'en occupe | On coordonne | On ne fait pas |
|---|---|---|
| Réseau, serveurs, Wi-Fi | Lieu, électricité | Contrats, assurance |
| Sécurité, sauvegardes | Accès Internet | Travaux électriques |
| Supervision, support | Tournoi, streaming | Encaissement |
| Doc et exploitation | Inscriptions | Sécurité des personnes |

---

## Une jauge qui monte avec les preuves

| Étape | Joueurs | Quand on décide |
|---|---|---|
| Maquette | 24 simulés | Garanti avant avril |
| Pilote | 60 | Février 2027 |
| Cible | 100 max | 4 juin 2027 |

**Ce qui décide : l'électricité.** 100 PC ≈ 55 kW ≈ 21 circuits de 16 A.

---

## Le réseau en zones séparées

| Zone | Qui | Peut aller vers |
|---|---|---|
| Joueurs | PC de jeu (câble) | Serveurs locaux, Internet (jeux) |
| Staff | Organisateurs | Outils de suivi, Internet |
| Régie | Streaming | Internet en priorité |
| Invités | Téléphones (Wi-Fi) | Internet seulement, débit limité |
| Administration | Équipe technique | Tout, avec compte personnel |

Entre les zones : **un pare-feu doublé** qui bloque tout ce qui n'est pas prévu.

<!-- Option : remplacer le tableau par l'export image du schéma Mermaid (architecture.md §2) -->

---

## Pour les joueurs

- **Câble 1 Gbit/s** pour chaque poste, pas de Wi-Fi pour jouer
- Mises à jour des jeux **téléchargées une seule fois** (cache)
- Le streaming est **prioritaire** sur le lien Internet
- Besoin Internet : **≈ 250 Mbit/s** pour 100 joueurs

---

## Et si quelque chose tombe en panne ?

| Panne | Ce qui se passe |
|---|---|
| Un serveur | Le 2e prend le relais automatiquement |
| Le pare-feu | Le 2e bascule tout seul |
| Un switch joueurs | Switch de rechange déjà configuré |
| Internet | On continue à jouer en local, on prévient le public |
| Un poste piraté | Isolé en moins de 5 min |

---

## Nos engagements le jour J

- Services critiques disponibles **> 99 %**
- Incident important pris en charge en **< 10 min**
- Retour à la normale en **< 30 min**
- Testé et chronométré **avant** l'événement

---

## Le cloud, juste là où c'est utile

- **Page de statut** : les joueurs voient si un service a un problème
- **Copie des sauvegardes**, chiffrée, chez un hébergeur en France / UE
- Tout est **supprimé après l'événement**

La LAN ne dépend **pas** du cloud pour fonctionner.

---

## Sobre et responsable

- Matériel de l'école et prêts **avant tout achat**
- Maquette **100 % virtuelle** au départ
- Logiciels **gratuits** et open source
- **Le minimum** de données collectées sur les joueurs

---

## Planning

| Date | Étape |
|---|---|
| Février 2027 | Architecture, budget et jauge validés |
| Avril 2027 | Maquette 24 postes qui fonctionne |
| 28 mai 2027 | On ne touche plus à rien (gel) |
| 4 juin 2027 | Tests finaux · GO / NO-GO |
| **12 juin 2027** | **Jour J** |

---

## Les risques qu'on surveille

| Risque | Ce qu'on fait |
|---|---|
| Lieu pas confirmé | Repli sur une LAN à l'école |
| Électricité insuffisante | On réduit la jauge |
| Budget | Réemploi, prêts, on priorise l'essentiel |
| Matériel en retard | On commence en virtuel |

---

## Ce qu'on a besoin de vous

1. **Confirmer le lieu** et nous permettre de le visiter
2. **Nous mettre en contact** avec le responsable électrique du site
3. **Valider la jauge** visée (60 ou 100)
4. **Valider le budget**
5. **Fixer les règles** sur les données et le droit à l'image

---

# Merci

Des questions ?

*Dossier de cadrage complet et dépôt du projet disponibles sur demande*
