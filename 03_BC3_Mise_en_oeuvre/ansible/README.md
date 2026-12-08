# Ansible – premiers tests sur le cluster Proxmox du lab

| | |
|---|---|
| Version | 1.0 – 08/12/2026 |
| Auteur | Raphaël Jolivel-Savage (lot B) |
| Compétence | BC3.1, BC3.3, BC3.4, BC3.6 |

## Ce que ça fait

En partant de rien, Ansible :

1. **crée 3 VM** sur le cluster Proxmox via l'API (`srv-01`, `srv-02`, `client-01`) ;
2. **configure la base** de chaque VM : nom, paquets, heure (NTP), comptes admin nominatifs, SSH durci ;
3. **installe le DNS** (Unbound) sur `srv-01` et `srv-02`, avec la zone `lan.sdv-nantes.local` ;
4. **installe le DHCP** (Kea) sur `srv-01` ;
5. **teste** que le client reçoit une IP du DHCP, que les 2 DNS répondent et que SSH est bien durci.

```
                 vmbr0 (réseau du lab, accès Ansible + Internet)
    ┌──────────────┬───────────────┬───────────────┬──────────────┐
 contrôleur     srv-01          srv-02         client-01
 (VM existante) │ DNS + DHCP     │ DNS            │ (DHCP)
                └───────────────┴───────────────┘
                 vmbr44 (réseau de test ISOLÉ, 10.44.20.0/24)
```

Le DHCP Kea n'écoute **que** sur le réseau isolé `vmbr44`. Il ne peut donc pas distribuer d'adresses sur le réseau de l'école.

## Arborescence

```
ansible/
├── ansible.cfg
├── requirements.yml              collections nécessaires
├── site.yml                      base + DNS/DHCP + tests
├── inventaires/lab/
│   ├── hosts.yml                 les VM et leurs IP
│   ├── group_vars/all.yml        toutes les variables
│   └── vault_proxmox.yml.example jeton API (à chiffrer)
├── playbooks/
│   ├── 00_creer_vms.yml          clone le modèle via l'API Proxmox
│   ├── 01_base.yml
│   ├── 02_dns_dhcp.yml
│   └── 99_tests.yml              tests de recette automatiques
├── roles/
│   ├── base/                     paquets, NTP, comptes, SSH
│   ├── dns/                      Unbound
│   └── dhcp/                     Kea
└── scripts/
    └── creer_modele_debian.sh    modèle Debian 13 cloud-init
```

## Étape 1 – Préparer Proxmox (une seule fois)

Toutes les VM de test vont sur **un seul nœud** (le bridge isolé n'existe que sur ce nœud).

**a) Créer le bridge isolé** (interface web) :
Nœud choisi → *Système* → *Réseau* → *Créer* → *Linux Bridge*
- Nom : `vmbr44`
- Ports du bridge : **laisser vide**
- Pas d'IP
- *Créer*, puis *Appliquer la configuration*

**b) Créer le modèle Debian 13** : copier `scripts/creer_modele_debian.sh` sur ce nœud, puis en root :
```bash
chmod +x creer_modele_debian.sh
./creer_modele_debian.sh local-lvm     # adapter le stockage si besoin
```

**c) Créer un utilisateur et un jeton API pour Ansible** (interface web) :
- *Centre de données* → *Permissions* → *Utilisateurs* → *Ajouter* : `ansible`, royaume `pve`
- *Permissions* → *Ajouter* → *Permission utilisateur* : chemin `/`, utilisateur `ansible@pve`, rôle `PVEAdmin` (pour le lab ; à restreindre ensuite)
- *Jetons API* → *Ajouter* : utilisateur `ansible@pve`, ID `lab`, **décocher** « Séparation des privilèges »
- Noter le secret affiché (il n'est montré qu'une fois) → directement dans le coffre de mots de passe

## Étape 2 – Préparer le contrôleur Ansible

On utilise la VM qui existe déjà sur le cluster (Debian/Ubuntu), ou un PC sous Linux / WSL.

```bash
sudo apt update && sudo apt install -y ansible git python3-proxmoxer python3-requests
git clone <url-du-depot> && cd lan-gaming-nantes/03_BC3_Mise_en_oeuvre/ansible
ansible-galaxy collection install -r requirements.yml

# Clé SSH utilisée par Ansible pour se connecter aux VM
ssh-keygen -t ed25519 -f ~/.ssh/id_ed25519 -C ansible@controleur
cat ~/.ssh/id_ed25519.pub     # à coller dans group_vars/all.yml (cle_ssh_ansible)
```

Si `python3-proxmoxer` n'existe pas sur la distrib : `pip install proxmoxer requests`.

## Étape 3 – Adapter les variables

Tout ce qui est marqué `# À ADAPTER` :

- `inventaires/lab/hosts.yml` : 3 IP **libres** sur le réseau du lab (`ansible_host`) et des VMID libres ;
- `inventaires/lab/group_vars/all.yml` : IP d'un nœud, nom du nœud, stockage, passerelle, clé SSH du contrôleur, clés publiques des admins.

Puis le jeton API, chiffré :
```bash
cp inventaires/lab/vault_proxmox.yml.example inventaires/lab/vault_proxmox.yml
nano inventaires/lab/vault_proxmox.yml        # mettre le vrai secret
ansible-vault encrypt inventaires/lab/vault_proxmox.yml
```

## Étape 4 – Lancer

```bash
# 1. Créer les VM (environ 2-3 min)
ansible-playbook playbooks/00_creer_vms.yml --ask-vault-pass

# 2. Vérifier qu'Ansible joint bien les 3 VM
ansible all -m ping

# 3. Tout configurer + tester
ansible-playbook site.yml
```

Pour ne relancer qu'une partie : `ansible-playbook playbooks/99_tests.yml`, ou `ansible-playbook site.yml --limit srv-02`.

## Ce qu'on montre en démo (et ce qu'on garde comme trace)

| # | Ce qu'on montre | Pourquoi c'est une preuve | Trace à garder |
|---|---|---|---|
| 1 | Les VM apparaissent toutes seules dans Proxmox | Déploiement automatisé (BC3.3) | Capture Proxmox + sortie du playbook 00 |
| 2 | Premier `site.yml` : plein de `changed` | La config est appliquée | Sortie console |
| 3 | **Deuxième** `site.yml` : `changed=0` partout | Idempotence : on peut relancer sans risque | Capture du PLAY RECAP |
| 4 | Les tests `99_tests.yml` en vert (DHCP, DNS, SSH) | Recette automatisée (BC3.6) | Capture + fiche de test |
| 5 | Une erreur volontaire dans `kea-dhcp4.conf.j2` → Ansible refuse de l'appliquer (`validate`) | La config cassée n'arrive jamais sur le serveur | Capture de l'erreur |
| 6 | On supprime `srv-02` et on le recrée en 2 commandes | Reprise / reconstruction rapide | Temps chronométré |
| 7 | `git log` | Tout est versionné, chacun a ses commits | Lien vers les commits |

Pour la sortie en fichier : `ansible-playbook site.yml | tee ../preuves/$(date +%Y%m%d)_site.log`.

## En cas de problème

| Symptôme | Piste |
|---|---|
| `00_creer_vms` : erreur 401 / 403 | Jeton mal copié, ou « Séparation des privilèges » restée cochée |
| `00_creer_vms` : le clone ne trouve pas le modèle | Le modèle doit être sur le même nœud que `pve_node`, nom `tpl-debian13` |
| `ansible -m ping` : `UNREACHABLE` | IP déjà prise, mauvaise passerelle, ou clé SSH pas la bonne dans `cle_ssh_ansible` |
| Unbound ne démarre pas | `ens19` sans IP : vérifier que `net1` est bien sur `vmbr44` et que `ipconfig1` est rempli |
| Test DHCP KO | Sur le client : `ip a show ens19`, `journalctl -u systemd-networkd`. Si `networkctl renew` n'existe pas : `sudo networkctl reconfigure ens19` |
| Logs Kea | Sur srv-01 : `journalctl -u kea-dhcp4-server -f` |

## Ce qui viendra ensuite

- DHCP en haute dispo (Kea HA entre srv-01 et srv-02)
- OPNsense en VM + les VLAN du plan d'adressage
- Supervision (node_exporter + Prometheus + Grafana) avec son propre rôle
- Les 24 clients simulés (conteneurs LXC créés en boucle)
- Lancement depuis Semaphore UI plutôt qu'en ligne de commande
