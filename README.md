# FS Enterprise

Infrastructure Linux d'entreprise - Laboratoire personnel

## Presentation

Projet personnel d'administration systemes et reseaux
realise sous Debian 13 et VirtualBox.

Version de reference : v1.0.2

## Architecture

- Client Ubuntu : 192.168.57.1
- Serveur Debian : 192.168.57.10
- Reseau prive : 192.168.57.0/24
- Domaine : fs-lab.test
- Interface NAT pour la connectivite externe
- PostgreSQL 17 dans un reseau Docker interne
- Stockage permanent EXT4 et LVM

## Objectifs et technologies

- Administration Linux et gestion des permissions
- Securisation SSH et SFTP
- Apache HTTP et HTTPS
- DNS BIND9 et DHCP Kea
- Pare-feu nftables, routage et NAT
- Gestion du stockage EXT4 et LVM
- Sauvegardes Bash, rsync et SHA256
- Automatisation Cron et systemd
- Docker et PostgreSQL 17
- Versionnement Git
- Diagnostic et resolution des incidents

## Contenu du depot

- configs/ : configurations versionnees
- scripts/ : sauvegarde et supervision
- docs/ : documentation technique
- screenshots/ : preuves techniques selectionnees

## Supervision

- Premier controle : 3 minutes apres demarrage
- Intervalle : 5 minutes
- Controle CPU, RAM et stockage
- Surveillance des services Linux configures

## Resultats de l'audit du 1er decembre 2026

- 22 travaux pratiques
- 149 captures documentees
- 7 services critiques actifs lors de l'audit
- PostgreSQL healthy
- 0 unite systemd en echec
- Version Git de reference : v1.0.2

Ces resultats correspondent a un audit ponctuel.

## Gestion des incidents

Diagnostic de blocages RCU, retour temporaire au noyau
precedent, reconstruction des modules VirtualBox et
verification apres redemarrage.

La cause racine des blocages RCU reste indeterminee.

## Precautions

Les configurations sont propres au laboratoire.

Adapter les UUID, chemins de stockage et parametres
reseau avant toute reutilisation.

Ne pas appliquer directement daemon.json ou fstab
sur une autre machine.

## Auteur

Fanilo Sarobidy

Administration Systemes et Reseaux - 2026

## Documentation du projet

- [Rapport professionnel](docs/rapports/rapport-professionnel.pdf)
- [Fiche projet](docs/rapports/fiche-projet.pdf)
- [Politique de securite](docs/securite.md)
- [Historique des versions](CHANGELOG.md)

## Apercu du portail intranet

![Portail intranet FS Enterprise](screenshots/36-linux-apache-intranet-portal.png)

## Preuves techniques

- [Validation DNS](screenshots/49-linux-dns-infrastructure-audit.png)
- [Audit du pare-feu](screenshots/65-linux-firewall-infrastructure-final-audit.png)
- [Stockage LVM](screenshots/79-linux-lvm-storage-integrity-audit.png)
- [Sauvegarde et restauration](screenshots/85-linux-backup-restoration-audit.png)
- [Supervision](screenshots/98-linux-monitoring-final-audit.png)
- [Docker, PostgreSQL et Git](screenshots/118-linux-final-docker-postgresql-git-audit.png)
- [Validation HTTPS](screenshots/121-linux-final-enterprise-https-validation.png)
- [Audit final](screenshots/133-linux-final-project-closure.png)
