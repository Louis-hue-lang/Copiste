<p align="center">
  <img src="docs/icon.png" width="128" alt="Icône de Copiste">
</p>

<h1 align="center">Copiste</h1>

<p align="center">
  <b>Votre presse-papier, en mieux.</b><br>
  Un historique de ce que vous copiez et vos textes favoris rangés en dossiers,<br>
  à portée de <kbd>⌥ option</kbd> + clic droit, sur macOS.
</p>

<p align="center">
  <a href="../../releases/latest"><b>⬇️ Télécharger la dernière version</b></a> ·
  <a href="../../releases/latest">Guide d'installation</a> ·
  macOS 14+ · Apple Silicon et Intel · Licence MIT
</p>

---

<p align="center"><img src="docs/reglages.png" width="820" alt="Fenêtre de gestion des pré-copies"></p>

<table>
<tr>
<td align="center" width="50%"><img src="docs/recherche.png" width="400" alt="Panneau de recherche ⌥⌘F"><br><b>Recherche instantanée</b> <kbd>⌥</kbd><kbd>⌘</kbd><kbd>F</kbd><br>historique, épinglés et pré-copies</td>
<td align="center" width="50%"><img src="docs/cycle.png" width="360" alt="Cycle ⌘ maintenu + V"><br><b>Cycle ⌘ maintenu</b> (option)<br>V avance, relâcher ⌘ colle</td>
</tr>
</table>

<sub>Visuels générés avec des données fictives par <code>Copiste --snapshot &lt;dossier&gt;</code>.</sub>

## Fonctionnalités

- 🕘 **Historique du presse-papier** : les 30 derniers textes copiés, collés d'un clic ou avec les touches <kbd>1</kbd> à <kbd>9</kbd>.
- 📁 **Pré-copies rangées en dossiers** : signatures, réponses types, adresses… créées une fois, réutilisées partout.
- ✍️ **Mise en forme** : gras, italique et souligné, conservés au collage (Mail, Pages, Word, Notes, navigateurs…).
- 📌 **Épingles** : épinglez une copie pour qu'elle reste en tête, même après redémarrage (seuls les éléments épinglés sont enregistrés sur disque).
- 🪄 **Transformations locales** : majuscules, une seule ligne, tri, lien sans suivi, couleur hex → RGB… appliquées à la dernière copie, sans IA.
- 🎯 **Coller seulement un champ** : montant, date, e-mail, IBAN (contrôlé), téléphone ou lien repéré dans la dernière copie, collé seul (« Coller seulement… »).
- 🔎 **Recherche instantanée** : <kbd>⌥</kbd><kbd>⌘</kbd><kbd>F</kbd> ouvre un panneau qui filtre l'historique, les épinglés et les pré-copies ; Entrée colle le résultat.
- ⌘ **Cycle ⌘ maintenu** (option, désactivée par défaut) : maintiens ⌘V un instant, un panneau s'ouvre, V parcourt l'historique, relâche ⌘ pour coller. Un ⌘V rapide reste un collage normal.
- 🖱️ **Menu sous la souris** : <kbd>⌥</kbd> + clic droit dans n'importe quelle application, ou <kbd>⌥</kbd><kbd>⌘</kbd><kbd>V</kbd> au clavier. Le texte choisi est collé directement.
- 🔎 **Recherche, glisser-déposer, déplacement entre dossiers** dans une interface entièrement en français.
- 🧩 **Extension AlyNotch** : si AlyNotch (0.8.0 ou plus) est lancé, Copiste apparaît dans le notch en deux colonnes : vos pré-copies rangées par dossier à gauche, l'historique du presse-papier à droite (épinglés en tête) ; un clic copie, un clic droit épingle ou retire. Avec AlyNotch 0.11.0 ou plus, chaque colonne défile seule et « Gérer » / « Vider » restent en haut. Facultatif, désactivable dans Réglages › Général.
- 🖼️ **Images** : les 10 dernières images copiées (captures d'écran comprises) sont gardées en vignettes dans le sous-menu « Images » et se collent d'un clic.
- 🔐 **Historique conservé, chiffré (option)** : Réglages › Général › « Conserver l'historique entre deux lancements ». Fichier chiffré en AES-256, clé dans votre Trousseau ; désactivé par défaut.
- 🔒 **Respect de la vie privée** : rien ne quitte votre Mac. L'historique reste en mémoire et les mots de passe des gestionnaires (1Password, Bitwarden…) sont ignorés.
- 🪶 **Léger** : environ 1 Mo, aucune dépendance, une simple icône dans la barre des menus.

## Installation

Téléchargez l'un des fichiers de la [dernière version](../../releases/latest) :

| Fichier | Pour qui |
|---|---|
| `Copiste-x.y.z.pkg` | Le plus simple : un assistant d'installation vous guide. |
| `Copiste-x.y.z.dmg` | Glissez Copiste dans le dossier Applications. |
| `Copiste-x.y.z.zip` | L'installeur .pkg et le guide, à envoyer par e-mail. |

<p align="center"><img src="docs/installation-dmg.png" width="560" alt="Fenêtre d'installation du .dmg"></p>

> [!IMPORTANT]
> Copiste n'est pas encore notarisé par Apple. Au premier lancement, macOS peut afficher *« Apple n'a pas pu confirmer que “Copiste” ne contenait pas de logiciel malveillant »*. Cliquez sur **Terminé**, puis allez dans **Réglages Système › Confidentialité et sécurité** et cliquez sur **Ouvrir quand même**. Cette étape n'est nécessaire qu'une seule fois.

Ensuite, autorisez Copiste dans **Réglages Système › Confidentialité et sécurité › Contrôle de l'appareil** (« Accessibilité » sur les versions plus anciennes de macOS). Sans cette autorisation, Copiste ne peut pas coller à votre place.

Le [guide d'installation complet](../../releases/latest) (fichier `Guide d'installation.html`) détaille chaque étape, ainsi que le dépannage et la désinstallation. Il est aussi fourni dans le .dmg et le .zip.

## Utilisation

| Action | Raccourci |
|---|---|
| Ouvrir le menu sous la souris | <kbd>⌥ option</kbd> + clic droit |
| Ouvrir le menu au clavier | <kbd>⌥</kbd> <kbd>⌘</kbd> <kbd>V</kbd> |
| Coller l'un des 9 derniers éléments (menu ouvert) | <kbd>1</kbd> … <kbd>9</kbd> |
| Épingler / désépingler un élément de l'historique | <kbd>⇧</kbd> + clic dans le menu |
| Supprimer un élément de l'historique | <kbd>⌘</kbd> + clic dans le menu |
| Transformer la dernière copie | Menu › Transformer la dernière copie |
| Coller un seul champ de la dernière copie | Menu › Coller seulement… |
| Rechercher dans tout | <kbd>⌥</kbd> <kbd>⌘</kbd> <kbd>F</kbd> (↑ ↓ pour choisir, Entrée pour coller, Échap pour fermer) |
| Cycle (si activé dans Réglages › Général) | Maintenir <kbd>⌘</kbd><kbd>V</kbd>, puis <kbd>V</kbd> (suivant), <kbd>⇧</kbd><kbd>V</kbd> (précédent), <kbd>⌫</kbd> (supprimer), <kbd>Échap</kbd> (annuler), relâcher <kbd>⌘</kbd> (coller) |
| Coller une image copiée | Menu › Images › clic (⌘ + clic pour la supprimer) |
| Gérer les pré-copies | Icône de la barre des menus › Gérer les pré-copies… |
| Gras, italique, souligné (éditeur) | <kbd>⌘</kbd><kbd>B</kbd>, <kbd>⌘</kbd><kbd>I</kbd>, <kbd>⌘</kbd><kbd>U</kbd> |

Les pré-copies sont enregistrées dans `~/Library/Application Support/Copiste/snippets.json`.

## Compiler depuis les sources

Seuls les outils en ligne de commande d'Apple sont nécessaires (`xcode-select --install`), pas Xcode.

```bash
./build.sh              # → build/Copiste.app (universel arm64 + x86_64)
./scripts/package.sh    # → dist/ : .pkg, .dmg, .zip et SHA256SUMS.txt
```

`build.sh` signe l'app avec votre certificat « Apple Development » s'il en trouve un, sinon avec une signature ad hoc. Avec une signature ad hoc, macOS retire l'autorisation « Contrôle de l'appareil » à chaque recompilation.

### Organisation du code

| Fichier | Rôle |
|---|---|
| `Sources/Copiste/AppDelegate.swift` | Démarrage, icône de la barre des menus, raccourcis |
| `Sources/Copiste/ClipboardHistory.swift` | Surveillance du presse-papier, épingles |
| `Sources/Copiste/Snapshot.swift` | Export des visuels du README (données fictives) |
| `Sources/Copiste/HoldCycle.swift` | Cycle ⌘ maintenu + V et son panneau |
| `Sources/Copiste/SearchPanel.swift` | Panneau de recherche ⌥⌘F |
| `Sources/Copiste/FieldExtractor.swift` | Détection des champs (montant, date, IBAN…) |
| `Sources/Copiste/HistoryVault.swift` | Chiffrement AES-GCM de l'historique, clé dans le Trousseau |
| `Sources/Copiste/ClipKind.swift` | Type d'un texte copié (icône) et transformations |
| `Sources/Copiste/SnippetStore.swift` | Dossiers et pré-copies, enregistrés en JSON |
| `Sources/Copiste/RichText.swift` | Éditeur gras / italique / souligné, export RTF et HTML |
| `Sources/Copiste/SnippetMenu.swift` | Construction du menu et collage |
| `Sources/Copiste/RightClickTap.swift` | Interception du <kbd>⌥</kbd> + clic droit |
| `Sources/Copiste/HotKey.swift` | Raccourci global <kbd>⌥</kbd><kbd>⌘</kbd><kbd>V</kbd> |
| `Sources/Copiste/NotchBridge.swift` | Panneau et événements de l'extension AlyNotch |
| `Sources/Copiste/AlyNotchExtension.swift` | Client du protocole d'extensions AlyNotch |
| `Sources/Copiste/Paster.swift` | Simulation de <kbd>⌘</kbd><kbd>V</kbd> |
| `Sources/Copiste/SettingsView.swift` | Fenêtre de réglages (SwiftUI) |
| `installer/` | Écrans de l'installeur, fond du .dmg et guide |
| `scripts/` | Génération de l'icône et des visuels, empaquetage |

## Feuille de route

- Raccourcis personnalisables
- Historique des fichiers copiés, aperçu des images
- Import et export des pré-copies
- Notarisation Apple

## Licence

[MIT](LICENSE) © 2026 Louis Clauzier
