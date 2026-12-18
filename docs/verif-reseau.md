# verif-reseau

Vérifie d'un coup toute la configuration réseau et sécurité, et affiche OK, ÉCHEC ou « -- » (ignoré) pour chaque point.

```
verif-reseau          # tout vérifier (demande sudo)
verif-reseau --help
```

Code de sortie : nombre d'échecs (0 = tout va bien), pratique pour un minuteur.

## Points vérifiés

| Section | Contrôles |
|---|---|
| Gestionnaire réseau | NetworkManager actif, aucun autre gestionnaire (systemd-networkd, dhcpcd, iwd, connman) |
| Wi-Fi | connecté, une seule adresse IPv4, une seule route par défaut, économie d'énergie coupée (pilote rtw89 si présent) |
| Sécurité eduroam | certificat d'autorité, serveur vérifié, identité anonyme, disponible avant l'ouverture de session |
| DNS | resolved et relais chiffré actifs, DNS global attendu, règle `~.`, aucune autre carte qui prend tout le DNS, résolution |
| Pare-feu et SSH | ufw actif et entrées refusées par défaut, nftables.service inactif, SSH sans mot de passe ni root |
| etckeeper | minuteur actif, `/etc/.git` en 700, rien de non enregistré, aucun dépôt distant |
| Mullvad | service, connexion automatique, réseau local autorisé, connecté et confirmé par am.i.mullvad.net |
| Tailscale | service, joignabilité de ses serveurs, table de cohabitation avec Mullvad |
| Lien câblé | le serveur répond |

Une section dont le composant est absent est ignorée.

## Réglages

Fichier `~/.config/verif-reseau.conf` (ou `VERIF_RESEAU_CONF`), à ne pas mettre dans le dépôt :

```
WIFI=wlan0                         # carte Wi-Fi (détectée si vide)
ETH=eth0                           # carte vers le serveur
EAP_CONNEXION=eduroam              # nom de la connexion NetworkManager
EAP_SERVEUR=radius.exemple.fr      # serveur RADIUS attendu
DNS_LOCAL=127.0.0.1:53000          # relais DNS chiffré local
SERVEUR_LAN=192.168.1.10           # serveur sur le câble
```
