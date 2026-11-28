# Contexte projet
MathQuest : jeu web pour enfants qui fait réviser les tables de multiplication, en React 19 + TypeScript 4.9 + MUI 7 sur Create React App (`react-scripts` 5), publié en site statique sur GitHub Pages.

## Commandes de vérification
- Test ciblé : `CI=true npx react-scripts test --watchAll=false src/<Fichier>.test.tsx`
- Suite complète : `CI=true npm test -- --watchAll=false`
- Lint / format : `npx eslint src` (config `react-app` dans `package.json`, pas de formateur)
- Typecheck : `npx tsc --noEmit -p .`

## Règles
- Si le besoin ou un cas limite est ambigu, poser 2 ou 3 questions courtes avant de coder. Sinon, exécuter directement.
- Pour toute nouvelle logique métier ou correction de bug : écrire d'abord un test qui échoue, puis le code minimal qui le fait passer.
- Ne toucher qu'aux fichiers nécessaires. Pas de nouvelle dépendance sans demander.
- Ne jamais lire, afficher ni committer de secrets ou de fichiers `.env`.

## Pièges et décisions non évidentes
- `npm test` seul part en mode watch et ne rend pas la main : toujours `CI=true` et `--watchAll=false`.
- `src/App.test.tsx` est le test de démo CRA (cherche « learn react ») et échoue : la suite est rouge avant tout changement.
- TypeScript reste en 4.9 : `react-scripts` 5 n'accepte pas TypeScript 5 en peer dependency.
- `npm run deploy` (et `deploy.sh`) build puis pousse `build/` sur la branche `gh-pages` : c'est la mise en ligne publique, ne jamais le lancer sans demande explicite. `homepage` dans `package.json` fixe le sous-chemin `/mathquest`.
- `netlify.toml` et `vercel.json` sont des configs alternatives ; la cible réelle est GitHub Pages.

## Définition de fini
Tests ciblés et suite concernée verts, lint et typecheck à 0 erreur, aucun log de debug ni changement hors sujet.
