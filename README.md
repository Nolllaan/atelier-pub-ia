# Atelier pub IA

Une skill pour **Claude Code** et **Codex** qui t'accompagne pas à pas, en français, pour créer une marque puis sa
publicité vidéo. Elle pose les questions, propose des idées, range tout dans un vrai dossier de projet et tient le temps.

- **Partie 1 · La marque (environ 1 h)** : identité, cible, ton de voix, direction artistique (avec une planche visuelle),
  brief et script de la pub.
- **Partie 2 · La pub (environ 1 h)** : visuels générés par IA, voix off, musique, montage (CapCut, ou HyperFrames pour
  les plus à l'aise), export et démo de 2 minutes.

Marque fictive ou vraie marque (dans ce cas, uniquement des informations publiques).

## Installer (une seule commande)

Ouvre l'appli **Terminal** sur ton Mac, colle cette ligne et appuie sur Entrée :

```bash
curl -fsSL https://raw.githubusercontent.com/Nolllaan/atelier-pub-ia/main/install.sh | bash
```

Elle installe la skill pour Claude Code (`~/.claude/skills/`) et pour Codex (`~/.agents/skills/`). Tu peux aussi
demander directement à Claude Code ou à Codex : « Lance cette commande : » suivi de la ligne ci-dessus.

Autres façons de l'installer :

```bash
# avec Node.js, pour Claude Code et Codex
npx skills add Nolllaan/atelier-pub-ia -a claude-code -a codex -g -y

# comme plugin Claude Code
claude plugin marketplace add Nolllaan/atelier-pub-ia
claude plugin install atelier-pub@atelier-pub-ia
```

## Lancer l'atelier

- **Claude Code** (appli Claude, onglet Code, ou terminal) : tape `/atelier-pub`
- **Codex** (appli ChatGPT ou terminal) : tape `$atelier-pub`, ou écris « lance l'atelier pub »

Pour reprendre plus tard : `/atelier-pub pub` (ou « lance la partie 2 de l'atelier pub »). Le fichier `suivi.md` de ton
projet garde la trace de l'étape où tu t'es arrêtée.

Tes fichiers sont dans `Documents/atelier-pub/<ta-marque>/`.

## Sans Claude Code ni Codex

Avec ChatGPT ou Claude dans le navigateur, c'est possible aussi : copie le texte de [`PROMPT-CHAT.md`](PROMPT-CHAT.md)
dans une nouvelle conversation (idéalement dans un Projet). Tu copieras toi-même les fichiers produits.

## Ce qu'il faut

- Claude Code (abonnement Claude Pro ou plus) ou Codex (avec un compte ChatGPT).
- Pour les visuels : Gemini, ChatGPT ou Canva. Pour la voix : ta voix, ou ElevenLabs (offre gratuite, usage non
  commercial). Pour le montage : CapCut (gratuit), ou HyperFrames (Node.js 22 et FFmpeg).

Licence MIT. Créé par Nolan Brill pour ses ateliers IA.
