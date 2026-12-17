# wifi-ap

Borne Wi-Fi utilisée, bornes visibles avec leur charge, et suivi des changements de borne.

```
wifi-ap              # borne utilisée + toutes les bornes visibles
wifi-ap --suivre     # suivi en continu, signale chaque changement de borne
wifi-ap wlan1        # une carte précise
wifi-ap --help
```

## Ce qu'il affiche

| Section | Contenu |
|---|---|
| Borne utilisée | réseau, BSSID et fabricant, bande et canal, signal, débit radio théorique (envoi / réception), durée de connexion à cette borne, paquets renvoyés et échoués |
| Bornes visibles | toutes les bornes, triées par signal : réseau, bande, canal, signal, nombre d'appareils connectés et occupation du canal (si la borne les diffuse), regroupement estimé par borne physique |
| Mode `--suivre` | une ligne toutes les N secondes (borne, signal, débit) et `CHANGEMENT de borne` quand la carte passe à une autre borne |

## Limites

- Le nombre d'appareils et l'occupation du canal viennent du champ « BSS Load »
  que certaines bornes (souvent les bornes d'entreprise) mettent dans leurs
  annonces. Une borne qui ne le diffuse pas affiche « - ». Le compte inclut tous
  les appareils connectés à cette radio, même inactifs.
- Le débit affiché est le débit radio négocié, pas le débit réel : celui-ci est
  en général 2 à 3 fois plus faible, et partagé avec les autres appareils.
- Le regroupement par borne physique est une estimation fondée sur les adresses.
- Le balayage demande les droits root.

## Dépendances

Obligatoire : `iw`. Optionnelle : `hwdata` (nom du fabricant).

## Réglage

| Variable | Rôle | Défaut |
|---|---|---|
| `WIFI_AP_INTERVALLE` | secondes entre deux mesures en mode `--suivre` | `2` |
| `WIFI_AP_OUI` | fichier des fabricants | `/usr/share/hwdata/oui.txt` |
