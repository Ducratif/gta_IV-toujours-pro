<h1 align="center">🎯 Toujours Pro</h1>

<p align="center"><strong>Jason et Lucia gardent le profil Professionnel dans GTA VI</strong></p>

<p align="center">
  <kbd>GTA VI 1.0.2.1</kbd> · <kbd>Mode Histoire</kbd> · <kbd>Vodka + VISE</kbd> · <kbd>Luau</kbd>
</p>

<p align="center">
  <a href="#installation">Installation</a> ·
  <a href="#vérification-et-dépannage">Dépannage</a> ·
  <a href="https://discord.gg/sWcw9Gtd36"><strong>Discord DucraDev</strong></a>
</p>

![Toujours Pro pour GTA VI, profil Professionnel](Visuel-Discord.png)

**Toujours Pro** maintient automatiquement le **profil criminel Professionnel** de Jason et Lucia en mode Histoire. VISE charge le script au démarrage. Tu l’installes en copiant un seul fichier, puis tu joues normalement.

| 🎯 Profil Professionnel | 👥 Deux personnages | ⚙️ Activation automatique |
| --- | --- | --- |
| Le script remet le score du profil à la valeur Professionnel quand il change. | Jason et Lucia sont pris en charge, y compris quand tu alternes entre eux. | VISE lance le script en jeu. |

## Installation

> [!IMPORTANT]
> Installe le script dans le dossier `scripts` à côté de **`vodka.exe`**. La configuration utilisée ici est **GTA VI 1.0.2.1** en mode Histoire, avec Vodka et VISE sur Windows.

1. Ferme complètement GTA VI.
2. Si VISE manque, installe le pack Windows de VISE dans le dossier de Vodka. Le module Luau `vise-luau.asi` doit être chargé. [Versions officielles de VISE](https://github.com/letilav0/VISE/releases)
3. Récupère [`ToujoursPro.luau`](ToujoursPro.luau) et copie-le dans le dossier `scripts`.
4. Relance GTA VI depuis Vodka et charge une partie en **mode Histoire**.

```text
D:\vodka\
├── vodka.exe
├── plugins\
│   └── vise-luau.asi
└── scripts\
    └── ToujoursPro.luau
```

`D:\vodka` est un exemple. Utilise le dossier qui contient ton propre `vodka.exe`.

## Fonctionnement

Quand Jason ou Lucia est actif, le script vérifie le score du profil criminel des deux protagonistes. Il remet le score à **4**, la valeur **Professionnel**, et ramène à zéro les points de rupture lorsqu’ils sont positifs. Le changement de personnage est pris en charge par la même boucle.

Le script agit sur le **profil criminel**. Les autres statistiques du joueur, comme la musculation ou la concentration, relèvent d’un autre mod.

## Vérification et dépannage

Ouvre `vise.log` dans le dossier Vodka après avoir chargé une partie. Tu peux y rechercher les lignes suivantes.

```text
Toujours Pro : script charge
Toujours Pro : profil Professionnel confirme pour Jason
Toujours Pro : profil Professionnel confirme pour Lucia
```

Le premier message confirme le chargement du script. Les deux autres s’affichent lorsque le profil et les points de rupture ont été relus et confirmés pour chaque personnage.

| Symptôme | Vérification |
| --- | --- |
| Le script ne se charge pas | Vérifie le chemin `scripts\ToujoursPro.luau`, son extension et la présence de `plugins\vise-luau.asi`. |
| Le script est chargé mais la confirmation n’apparaît pas | Charge une partie en mode Histoire et attends d’avoir le contrôle de Jason ou Lucia. Vérifie les lignes `Toujours Pro` dans `vise.log`. |
| Le profil revient à une autre valeur | Vérifie la version du jeu et teste avec les autres scripts qui touchent au profil criminel temporairement désactivés. |

Pour demander de l’aide, indique le build du jeu, la version de VISE et les lignes pertinentes du journal. [Assistance sur le Discord DucraDev](https://discord.gg/sWcw9Gtd36)

## Mise à jour et désinstallation

- **Mise à jour** · Ferme GTA VI, remplace `ToujoursPro.luau` dans le dossier `scripts` et relance le jeu.
- **Désinstallation** · Ferme GTA VI, puis retire le fichier `scripts\ToujoursPro.luau`. Le jeu reprend ensuite la gestion habituelle du profil à partir de sa valeur courante.

## Crédits

**Ducratif** · Discord `ducratifoff` · [YouTube @DucraDev](https://www.youtube.com/@DucraDev)

Les appels du jeu utilisés par le script s’appuient sur les recherches de **noburuboer** sur le système de profil criminel. [No Honor](https://github.com/noburuboer/gta6-no-honor) · [VISE](https://github.com/letilav0/VISE)
