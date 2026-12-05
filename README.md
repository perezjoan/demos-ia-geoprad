# Démos IA · Master GEOPRAD

Démonstrations interactives de la journée « L’intelligence artificielle, des neurones aux agents » (Master Ville et Environnement Urbains, parcours GEOPRAD, Université Côte d’Azur, 7 décembre 2026).

Tout tourne dans le navigateur : pas de serveur de calcul, pas de clé d’API, rien à installer.

**En ligne :** https://perezjoan.github.io/demos-ia-geoprad/

## Les démos

| Page | Partie | Ce qu’on y voit |
|---|---|---|
| [ml.html](ml.html) | Matin, partie 1 | Régression, classification (k plus proches voisins) et clustering (k-means), avec des données urbaines inventées |
| [reseau.html](reseau.html) | Matin, partie 1 | Un petit réseau de neurones qui apprend en direct : perceptron, XOR, couche cachée, pas d’apprentissage |
| [llm.html](llm.html) | Matin, partie 2 | Tokens, probabilités du mot suivant, température, et la trace d’un agent (simulation pédagogique) |
| [petit-llm.html](petit-llm.html) | Après-midi, partie 3 | Un vrai petit modèle de langage ouvert dans le navigateur, seul puis branché sur des documents (RAG), avec température, top-k et top-p |
| [petit-vlm.html](petit-vlm.html) | Après-midi, partie 4 | Un petit modèle vision-langage qui regarde des rues : image découpée en tokens, description, « urbain ou rural ? » avec la vraie probabilité, détection d’objets |

Les trois démos du matin fonctionnent hors ligne. Les démos de l’après-midi téléchargent une seule fois leurs modèles depuis Hugging Face (environ 700 Mo pour le petit LLM, 200 à 600 Mo pour le VLM), puis les gardent dans le navigateur : ouvrez-les avant la séance.

## Le petit modèle de l’après-midi

- **Modèle de langage :** Qwen3.5 0,8B (Apache 2.0), ou LFM2.5 350M (LFM Open License v1.0), plus léger.
- **Embeddings du RAG :** EmbeddingGemma 2 (Apache 2.0).
- **Moteur :** Transformers.js, sur la carte graphique (WebGPU) si elle est disponible, sinon sur le processeur.
- **Documents :** deux dossiers dans [`rag/`](rag/), un sur Urban Geo Analytics et un sur le master GEOPRAD, rédigés à partir de sources publiques citées en fin de document. On passe de l’un à l’autre d’un clic. Pour ajouter un document, déposez un fichier Markdown dans un dossier et déclarez-le dans [`rag/index.json`](rag/index.json).

Un ordinateur avec une carte graphique récente donne quelques tokens par seconde avec Qwen ; sur processeur seul, préférez le modèle léger ou le mode pas à pas.

## Le petit VLM de l’après-midi

- **Modèle vision-langage :** SmolVLM 256M Instruct (Apache 2.0), ou SmolVLM 500M, plus juste. Ces modèles comprennent surtout l’anglais : l’interface est en français, et la page montre le prompt anglais réellement envoyé.
- **Détection d’objets :** Florence-2 base (MIT).
- **Photos :** huit photos de rues sous licence libre (Wikimedia Commons), crédits dans [`images-vlm/CREDITS.md`](images-vlm/CREDITS.md). On peut aussi utiliser sa propre image ou la webcam : rien ne quitte la machine.

## En local

Double-cliquez sur `index.html`, ou lancez un petit serveur :

```
python -m http.server 8000
```

puis ouvrez http://localhost:8000.

## Licences et crédits

- **Code des démos :** licence MIT (voir [LICENSE](LICENSE)).
- **Poids des modèles :** téléchargés directement depuis Hugging Face, sous la licence de chaque modèle.
- **Dossier `modeles-wasm/` :** graphes ONNX dérivés des exports onnx-community de Qwen3.5 0,8B, LFM2.5 350M et EmbeddingGemma 2, où un seul opérateur (`GatherBlockQuantized`) a été remplacé par des opérateurs standards pour fonctionner sur processeur. Ils restent soumis aux licences des modèles d’origine (Apache 2.0, LFM Open License v1.0, Apache 2.0).

Joan Perez · [Urban Geo Analytics](https://urbangeoanalytics.com/)
