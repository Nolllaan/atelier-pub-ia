# Partie 2 · La pub (environ 55 minutes)

À la fin, elle a une publicité vidéo verticale de 20 à 30 secondes, fidèle à sa charte, exportée dans `livrables/`, et
une démo de 2 minutes prête à présenter.

Au début : lis `AGENTS.md`, `suivi.md`, `marque/DA.md`, `campagne/script.md` et `campagne/storyboard.md`, puis
résume en 3 lignes la pub qu'on va fabriquer. Si la partie 1 n'est pas faite, propose une version express (10 min : nom,
cible, 5 couleurs, script de 5 plans) avant de continuer.

Les durées sont des repères pour toi : ne les annonce pas. Note l'heure de début de la partie 2 dans `suivi.md` et
regarde l'heure à la fin de chaque étape (voir SKILL.md).

**Un échange par étape** (voir SKILL.md) : donne tout ce qu'il faut pour l'étape en un seul message (toutes les consignes
d'image, toute la marche à suivre dans CapCut), puis laisse-la travailler. Elle revient quand c'est fait ou quand elle
bloque.

| Étape | Repère | Ce qui sort |
|---|---|---|
| 1. Le choix du montage | 3 min | la voie choisie dans `suivi.md` |
| 2. Les visuels | 15 min | `assets/plans/plan-01.png`… |
| 3. La voix off et la musique | 8 min | `assets/son/voix.mp3` (ou .wav), `assets/son/musique.mp3` |
| 4. Le montage | 20 min | le projet de montage |
| 5. L'export et la vérification | 5 min | `livrables/pub-<marque>.mp4` |
| 6. La démo | 4 min | `livrables/demo.md` |

## 1. Le choix du montage (3 min)

Présente les deux voies en 2 lignes chacune, et fais-la choisir :
- **CapCut** (par défaut, conseillé) : tu prépares tout ici (visuels, voix, plan de montage précis), elle monte dans
  CapCut, gratuit, sur Mac. Rien de technique à installer.
- **HyperFrames** (pour celles qui sont à l'aise) : c'est toi qui montes la vidéo en motion design, avec du code
  (HyperFrames, outil libre de HeyGen). Plus spectaculaire, mais il faut Node.js 22 ou plus et FFmpeg sur le Mac.
  Vérifie avant de partir dessus : `node -v` et `ffmpeg -version`. S'il en manque un et que Homebrew est installé
  (`brew -v`), propose `brew install node ffmpeg` ; sinon, conseille CapCut : on n'a pas le temps d'installer pendant
  l'atelier.

## 2. Les visuels (15 min)

1. Donne en un seul message les consignes (prompts) de tous les plans du storyboard, prêtes à coller, numérotées.
   Outils conseillés, au choix :
   **Gemini** (génération d'images intégrée), **ChatGPT** (images), ou **Canva** (Magic Media). Format vertical 9:16.
2. Elle génère, choisit, et enregistre chaque image dans `assets/plans/` sous le nom `plan-01.png`, `plan-02.png`…
   (dis-lui exactement où cliquer pour enregistrer, et vérifie avec `ls` que les fichiers sont là).
3. Si une image ne colle pas à la charte, réécris la consigne (plus précise sur la lumière, les couleurs, le cadrage)
   plutôt que de recommencer au hasard.
4. Option, si elle a accès à un générateur vidéo (par exemple Veo dans Gemini) : animer 1 ou 2 plans en courtes vidéos
   de 4 à 8 secondes. Pas plus : le temps file.
5. Règles : pas de vraie personne identifiable (célébrité, collègue), pas de logo d'une autre marque. Si un visage
   généré par IA apparaît et que la pub sert à une influence commerciale, il faudra la mention « Image virtuelle »
   (loi française de 2023 sur l'influence).

## 3. La voix off et la musique (8 min)

- Voix off, au choix :
  - sa propre voix : elle lit le texte du script avec l'appli Dictaphone ou QuickTime (Fichier > Nouvel enregistrement
    audio), dans un endroit calme, et l'enregistre dans `assets/son/` ;
  - une voix de synthèse : **ElevenLabs** (offre gratuite, voix au choix, elle colle le texte du script). Rappelle que
    l'offre gratuite ne permet pas un usage commercial : très bien pour l'atelier, à revoir pour une vraie campagne.
- Musique : une piste libre de droits (bibliothèque de CapCut, ou YouTube Audio Library), dans `assets/son/`. L'ambiance
  doit coller aux 3 mots de la direction artistique.
- Pas de voix off ? C'est possible : textes à l'écran plus forts, musique plus présente.

## 4. Le montage (20 min)

### Voie CapCut

1. Écris `campagne/plan-de-montage.md` : un tableau, une ligne par plan, avec le temps de début et de fin, le fichier
   à placer, le mouvement (zoom lent, glissé…), le texte à l'écran (police et couleur de la charte, position), la
   transition, et ce que fait le son (voix, musique plus forte ou plus basse).
2. Donne-lui en un seul message toute la marche à suivre dans CapCut, en liste numérotée ; elle revient quand c'est
   fait ou dès qu'elle bloque (en disant à quel numéro) :
   nouveau projet au format 9:16 ; importer `assets/plans` et `assets/son` ; poser les plans dans l'ordre et régler leur
   durée ; ajouter la voix off puis la musique (musique baissée sous la voix) ; ajouter les textes avec les couleurs de
   la charte (donne les codes hex) ; sous-titres automatiques si voix off ; logo ou nom de la marque à la fin avec l'appel
   à l'action.
3. Si elle bloque sur un réglage, explique où cliquer en une phrase ; si l'interface ne correspond pas, demande-lui une
   capture d'écran.

### Voie HyperFrames

1. Installe les skills HyperFrames pour l'outil utilisé : `npx hyperframes skills update` (installe le jeu de base,
   sans questions). Si les nouvelles skills ne sont pas vues tout de suite, il faut relancer la session (dans Codex,
   relancer Codex) : dis-le, puis reprends avec `/atelier-pub pub`, `suivi.md` sait où on en est.
2. Dans `livrables/`, crée le projet : `npx hyperframes init pub-video`, puis suis les skills HyperFrames pour
   construire une composition verticale 1080 × 1920 de la durée du script : les images de `assets/plans/`, la voix et
   la musique de `assets/son/`, les textes du script en motion design, les couleurs et polices exactes de la charte,
   une fin avec le nom de la marque et l'appel à l'action.
3. Lance l'aperçu (`npx hyperframes preview`), ouvre-le, demande ce qu'elle veut changer, fais une passe de corrections.
4. Rends la vidéo (`npx hyperframes render`) seulement quand elle valide.
5. Si une erreur bloque plus de 5 minutes, propose de basculer sur CapCut avec les mêmes fichiers : rien n'est perdu.

## 5. L'export et la vérification (5 min)

- Export en 1080 × 1920, MP4, dans `livrables/pub-<marque>.mp4`.
- Vérifie avec elle, point par point : les 2 premières secondes accrochent ; le message unique est clair sans le son ;
  les textes sont lisibles sur un téléphone ; couleurs et polices de la charte ; appel à l'action à la fin ; pas de
  vraie personne ni de marque tierce ; mention « Image virtuelle » si nécessaire ; musique libre de droits ; aucune
  information confidentielle.
- Mets `suivi.md` à jour.

## Missions bonus (si la pub est exportée avant 45 minutes)

1. **La version 15 secondes** : on garde les meilleurs plans, pour un format plus court.
2. **Les sous-titres** : sous-titres lisibles sans le son, aux couleurs de la DA.
3. **L'affiche** : une image fixe tirée de la pub, au format story, avec l'accroche et l'appel à l'action.
4. **La critique** : tu joues une directrice marketing exigeante et tu donnes 3 retours précis ; elle en applique un.

## 6. La démo (4 min)

Aide-la à préparer 2 minutes de présentation, comme à un collègue lundi matin. Écris `livrables/demo.md` :
1. La marque et la cible en une phrase.
2. L'idée de la pub et pourquoi elle marche pour cette cible.
3. Comment l'IA l'a aidée (ce qu'elle a fait elle-même, ce que l'IA a fait).
4. Ce qu'elle améliorerait avec une heure de plus.
5. Ce qu'elle réutilisera dès lundi dans son travail.
Puis félicite-la, et rappelle où sont ses fichiers : tout le dossier est à elle, elle peut le reprendre à tout moment.
