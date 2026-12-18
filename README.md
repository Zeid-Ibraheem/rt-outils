# rt-outils

Petits outils en ligne de commande pour comprendre et diagnostiquer un réseau
sous Linux, écrits pendant un BUT Réseaux & Télécommunications.

Chaque outil marche sur n'importe quelle machine Linux : aucune adresse, aucun
nom de machine ni chemin personnel n'est écrit dans le code. Ce qui dépend de
ta machine passe par des options ou des variables d'environnement, documentées
dans `docs/`.

## Outils

| Outil | Rôle | Doc |
|---|---|---|
| `netinfo` | résumé de la config réseau : carte, Wi-Fi, IP, DNS (et son chiffrement), DHCP, IP publique | [docs/netinfo.md](docs/netinfo.md) |
| `verif-reseau` | vérifie toute la config réseau et sécurité (OK / ÉCHEC par point) | [docs/verif-reseau.md](docs/verif-reseau.md) |
| `wifi-ap` | borne Wi-Fi utilisée, bornes visibles et leur charge, suivi des changements de borne | [docs/wifi-ap.md](docs/wifi-ap.md) |

## Installation

```
git clone https://github.com/Zeid-Ibraheem/rt-outils.git
cd rt-outils
make install                          # dans ~/.local/bin, sans sudo
```

`~/.local/bin` doit être dans ton `PATH` (c'est le cas par défaut sur la
plupart des distributions).

Autres façons :

```
sudo make install PREFIX=/usr/local   # pour tous les utilisateurs
make link                             # liens vers le dépôt : un git pull suffit pour mettre à jour
make uninstall                        # retire les outils (même PREFIX qu'à l'installation)
```

## Ajouter un outil

1. Un fichier exécutable dans `bin/`, sans extension, nommé comme la commande.
2. En tête : une ligne qui dit ce qu'il fait, son usage, ses dépendances et
   ses réglages. `-h` / `--help` affiche ce bloc.
3. Aucune valeur propre à une machine dans le code : options ou variables
   d'environnement, avec une valeur par défaut raisonnable.
4. Si une dépendance optionnelle manque, l'outil le dit et continue.
5. Une page `docs/<outil>.md` et une ligne dans le tableau ci-dessus.
6. `make check` doit passer (la même vérification tourne sur GitHub à chaque push).

## Licence

MIT, voir [LICENSE](LICENSE).
