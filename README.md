# Prism Smash pour iPhone et iPad

Version iOS de **Prism Smash**, le casse-briques rétro. L'app embarque la [version web](https://laurent-67370.github.io/crystal-hammer/)
(dépôt [crystal-hammer](https://github.com/Laurent-67370/crystal-hammer)) avec [Capacitor](https://capacitorjs.com) :
le jeu est dans l'app et se joue hors ligne, sans rien charger depuis internet.

La version Android est sur le [Google Play Store](https://play.google.com/store/apps/details?id=io.github.laurent67370.prismsmash).

## État

Phase de test, sans compte Apple Developer : GitHub compile un **IPA non signé**, que les testeurs installent avec
**LiveContainer** (ou SideStore / AltStore, qui le signent avec leur propre compte Apple).
La publication sur l'App Store demandera ensuite un compte Apple Developer (99 € par an), la signature et TestFlight.

Version actuelle : **1.33.1**, alignée sur la version web. Les retours du test sur iPad se font dans
l'issue [#2 « iPad test (LiveContainer) »](https://github.com/Laurent-67370/prism-smash-ios/issues/2).

## Versions

| Version | Contenu |
|---|---|
| 1.33.1 | Effets sonores rétablis : ils sont débloqués au relâchement du doigt, comme l'exige iOS (seule la musique jouait). |
| 1.33.0 | Six mondes à thème : tous les dix tableaux, un nouveau paysage (grottes, abysses, désert, ville néon, volcan, nébuleuse) et une nouvelle musique, avec un fondu sans coupure entre deux mondes. |
| 1.31.0 | Pilotage plus confortable : on glisse le doigt dans la zone du bas, il ne cache plus le vaisseau. |
| 1.30.0 | Première version iOS : la version web embarquée avec Capacitor, jouable hors ligne (Défi de Noël, raquettes, ambiance de Noël). |

## Récupérer l'IPA

- **Dernière compilation :** onglet *Actions* → dernière exécution réussie de « iOS (IPA non signé) » → artefact `prism-smash-ios` (un ZIP qui contient l'IPA).
- **Version publiée :** onglet *Releases* → `prism-smash-ios.ipa`, joint automatiquement quand une release `vX.Y.Z` est créée.

## Installer avec SideStore ou AltStore (mises à jour automatiques)

Ajouter cette source dans SideStore ou AltStore (onglet *Sources* → **+**), puis installer Prism Smash depuis la source :

```
https://raw.githubusercontent.com/Laurent-67370/prism-smash-ios/main/source/apps.json
```

Chaque nouvelle release apparaît ensuite comme une mise à jour dans l'app. Avec un compte Apple gratuit,
l'app doit être re-signée tous les 7 jours (SideStore et AltStore le font automatiquement) et 3 apps au plus
peuvent être installées ainsi.

Le fichier `source/apps.json` est régénéré par `scripts/update-source.py` à chaque release (étape de
`.github/workflows/ios.yml`), à partir des releases qui ont un IPA. La description de chaque version vient de
`source/release-notes.json` : ajouter la ligne de la nouvelle version avant de créer la release.

## Installer avec LiveContainer

1. Télécharger `prism-smash-ios.ipa` sur l'iPhone ou l'iPad.
2. Ouvrir LiveContainer → **+** → choisir l'IPA.
3. Lancer **Prism Smash** depuis LiveContainer.

## Mettre à jour le jeu

Le jeu lui-même se modifie dans le dépôt web. Pour embarquer sa dernière version :

```sh
npm ci
bash scripts/sync-web.sh        # ou un commit précis du dépôt web : bash scripts/sync-web.sh 0c98647
```

Le script copie `index.html` et les icônes dans `www/`, reprend le numéro de version du jeu, puis lance `npx cap sync ios`.
Pensez aussi à mettre le même numéro dans `package.json`, puis à créer une release `vX.Y.Z` (en *pre-release* pendant
la phase de test) pour joindre l'IPA.

## Contenu

- `www/` : la version web embarquée (copie, ne pas modifier ici).
- `ios/` : le projet Xcode généré par Capacitor 9 (portrait, plein écran, barre d'état masquée).
- `.github/workflows/ios.yml` : compilation sur un Mac de GitHub, sans signature, à chaque modification.
