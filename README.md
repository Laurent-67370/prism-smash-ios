# Prism Smash pour iPhone et iPad

Version iOS de **Prism Smash**, le casse-briques rétro. L'app embarque la [version web](https://laurent-67370.github.io/crystal-hammer/)
(dépôt [crystal-hammer](https://github.com/Laurent-67370/crystal-hammer)) avec [Capacitor](https://capacitorjs.com) :
le jeu est dans l'app et se joue hors ligne, sans rien charger depuis internet.

La version Android est sur le [Google Play Store](https://play.google.com/store/apps/details?id=io.github.laurent67370.prismsmash).

## État

Phase de test, sans compte Apple Developer : GitHub compile un **IPA non signé**, que les testeurs installent avec
**LiveContainer** (ou SideStore / AltStore, qui le signent avec leur propre compte Apple).
La publication sur l'App Store demandera ensuite un compte Apple Developer (99 € par an), la signature et TestFlight.

## Récupérer l'IPA

- **Dernière compilation :** onglet *Actions* → dernière exécution réussie de « iOS (IPA non signé) » → artefact `prism-smash-ios` (un ZIP qui contient l'IPA).
- **Version publiée :** onglet *Releases* → `prism-smash-ios.ipa`, joint automatiquement quand une release `vX.Y.Z` est créée.

## Installer avec LiveContainer

1. Télécharger `prism-smash-ios.ipa` sur l'iPhone ou l'iPad.
2. Ouvrir LiveContainer → **+** → choisir l'IPA.
3. Lancer **Prism Smash** depuis LiveContainer.

## Mettre à jour le jeu

Le jeu lui-même se modifie dans le dépôt web. Pour embarquer sa dernière version :

```sh
npm ci
bash scripts/sync-web.sh        # ou : bash scripts/sync-web.sh v1.30.0
```

Le script copie `index.html` et les icônes dans `www/`, reprend le numéro de version du jeu, puis lance `npx cap sync ios`.

## Contenu

- `www/` : la version web embarquée (copie, ne pas modifier ici).
- `ios/` : le projet Xcode généré par Capacitor 9 (portrait, plein écran, barre d'état masquée).
- `.github/workflows/ios.yml` : compilation sur un Mac de GitHub, sans signature, à chaque modification.
