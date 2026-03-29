# 🎮 Morpion en Ruby

Un jeu de morpion en ligne de commande, développé en Ruby avec une approche 100% Orientée Objet.

---

## 👥 Joueurs

2 joueurs humains, pas d'intelligence artificielle.

---

## 🕹️ Comment jouer

- Les cases sont désignées par leur position : lettre (A, B ou C) + chiffre (1, 2 ou 3)
- Exemples : A1 (haut gauche), B2 (milieu), C3 (bas droite)
- Les joueurs jouent à tour de rôle en tapant la position souhaitée
- Le premier à aligner 3 symboles (ligne, colonne ou diagonale) gagne !

---

## 🚀 Comment lancer le jeu

### Prérequis
- Ruby installé sur votre machine
- Bundler installé (`gem install bundler`)

### Installation

1. Clone le projet :
git clone <lien_de_ton_repo>
cd morpion


2. Installe les dépendances :
bundle install


3. Lance le jeu :
bundle exec ruby morpion.rb


---

## 🏗️ Architecture du projet
```
morpion/
├── morpion.rb          ← point d'entrée du programme
├── Gemfile             ← dépendances
├── README.md           ← ce fichier
├── lib/
│   ├── application.rb  ← gère la boucle de parties
│   ├── game.rb         ← gère une partie complète
│   ├── player.rb       ← un joueur
│   ├── board.rb        ← le plateau de jeu
│   ├── board_case.rb   ← une case du plateau
│   └── show.rb         ← affichage dans le terminal
└── tests/
    ├── test_board_case.rb
    ├── test_board.rb
    ├── test_player.rb
    ├── test_show.rb
    └── test_game.rb
```

## 🧱 Les classes

- **Application** : point d'entrée, gère la boucle "rejouer une partie"
- **Game** : orchestre une partie complète (tours, victoire, nul)
- **Player** : représente un joueur (nom + symbole X ou O)
- **Board** : le plateau, contient les 9 cases et détecte victoire/nul
- **BoardCase** : une case du plateau (position + contenu)
- **Show** : gère tout l'affichage dans le terminal

---

## 💎 Gems utilisées

- [colorize](https://github.com/fazibear/colorize) : pour les couleurs dans le terminal
```

Sauvegarde avec `Ctrl+S`.

---

## 🎉 Félicitations !

Ton projet est **complet** ! Voilà ce que tu as construit :
```
✅ BoardCase  → une case du plateau
✅ Board      → le plateau avec les 9 cases
✅ Player     → un joueur
✅ Show       → l'affichage
✅ Game       → le cœur du jeu
✅ Application → le point d'entrée
✅ README     → la présentation du projet