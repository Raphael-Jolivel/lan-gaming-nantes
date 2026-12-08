# Matrice de traçabilité des exigences

Version de travail : à remplir à partir du compte rendu client (`01_BC1_Cadrage/besoin/compte_rendu_besoin.md`).

| ID | Besoin | Exigence | Priorité (MoSCoW) | Solution | Test | Statut |
|---|---|---|---|---|---|---|
| EX-001 | Les joueurs jouent sans coupure | Port filaire 1 Gbit/s par poste de jeu | Must | Switchs d'accès 1G, uplink 10G | TST-001 négociation port + iperf | À faire |
| EX-002 | Les joueurs n'accèdent pas à l'admin | Filtrage inter-VLAN joueurs → management | Must | Pare-feu, règles par défaut en refus | TST-002 accès refusé + log | À faire |
| EX-003 | Le tournoi continue si Internet tombe | Mode sans Internet pour les services locaux | Must | DNS/DHCP/serveurs de jeu locaux | TST-003 coupure WAN | À faire |
| EX-004 | Le streaming ne rame pas | Priorité du flux régie | Should | QoS sur le WAN | TST-004 charge + mesure | À faire |
| EX-005 | | | | | | |
