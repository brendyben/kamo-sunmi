# KAMO Sunmi — Terrasse Kanisa Moninga

APK Android pour Sunmi V2s — Ticketing buvette 100% offline.

## Build via GitHub Actions

1. Crée le repo `brendyben/kamo-sunmi` sur GitHub  
2. Push tous ces fichiers sur la branche `main`  
3. GitHub Actions lance automatiquement le build  
4. Onglet **Actions** → run en cours → `KAMO-debug` → **Download artifact**  
5. Tu obtiens `app-debug.apk` → transfère via câble USB sur le V2s → installe

## Installer sur Sunmi V2s

```
adb install app-debug.apk
```
ou via le gestionnaire de fichiers Android (sideloading).

## Fonctionnalités

- 9 boissons : Nkoy, Heineken (G/P), Beaufort, Mutzig (G/P), Turbo King, Tembo, Coca, Fanta, Sprite
- Photo de la bouteille sur chaque touche (`assets/bouteilles`), icône pour les boissons sans photo
- Double impression thermique 58 mm (×2 tickets automatiquement)
- Nom du serveur au démarrage
- Boissons modifiables, ajoutables et supprimables (Réglages, code propriétaire)
- Stock, ravitaillement par casiers, prix d'achat et bénéfice du mois (Achats, code gérant)
- Clôture du soir : argent et bouteilles comptés, écarts, ticket pour le propriétaire
- Deux codes : gérant et propriétaire ; commandes annulées avec motif, jamais effacées
- Journée de travail de 6 h à 6 h
- Dashboard journée + export CSV
- 100% hors ligne — localStorage uniquement
