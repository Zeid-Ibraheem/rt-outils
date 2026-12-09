# netinfo

Résumé lisible de la configuration réseau de la carte qui sort vers Internet.

```
netinfo            # carte de la route par défaut (tunnels ignorés)
netinfo eno1       # une carte précise
netinfo --help
```

## Ce qu'il affiche

| Section | Contenu |
|---|---|
| Interface | nom, type (Wi-Fi / Ethernet), état, MAC et fabricant, MTU, pilote, connexion NetworkManager |
| Wi-Fi | SSID, borne (BSSID) et fabricant, fréquence et bande, signal, débits |
| IPv4 | adresses, passerelle et sa MAC ; alerte si plusieurs adresses ou routes par défaut |
| IPv6 | adresses globales |
| DNS | serveurs réellement utilisés (réglage global avec `~.` ou serveurs de la carte), chiffrement (DoT, ou relais local comme dnscrypt-proxy), DNSSEC, noms qui contournent le réglage global |
| DHCP | serveur, durée du bail, gestionnaires réseau qui gèrent la carte (alerte s'ils sont plusieurs) |
| Sortie Internet | IP publique vue après le NAT |

## Dépendances

Obligatoire : `iproute2` (`ip`).
Optionnelles, chaque section s'adapte si elles manquent : `iw`, `nmcli`,
`resolvectl`, `networkctl`, `curl`, `hwdata`.

## Réglage

| Variable | Rôle | Défaut |
|---|---|---|
| `NETINFO_IP_URL` | service qui renvoie l'IP publique en texte brut | `https://api.ipify.org` |

## Limites connues

- Le chiffrement DNS n'est reconnu que pour DoT (systemd-resolved) et les
  relais locaux dnscrypt-proxy et stubby ; un autre relais est signalé
  « non vérifié ».
- La ligne « IP publique » contacte un service extérieur.
