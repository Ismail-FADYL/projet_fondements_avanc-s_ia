# SmartPhyto : système expert de diagnostic des maladies des plantes cultivées

Système expert écrit en **Prolog (SWI-Prolog)** qui aide un agriculteur à identifier la cause probable d'un problème sur ses cultures maraîchères, avec un **niveau de confiance** (facteurs de certitude **MYCIN**), puis lui propose un **plan d'action** adapté à son mode de production (conventionnel ou biologique).

> Mini-projet du module **Fondements avancés de l'intelligence artificielle** : Master Intelligence Artificielle, semestre 1, Faculté des Sciences Semlalia de Marrakech, Université Cadi Ayyad, année universitaire 2026/2027.

Le système est un **outil d'aide à la décision de premier niveau**. Il ne remplace ni un ingénieur agronome ni une analyse de laboratoire.

---

## Sommaire

1. [Fonctionnalités](#1-fonctionnalités)
2. [Cultures et problèmes couverts](#2-cultures-et-problèmes-couverts)
3. [Prérequis](#3-prérequis)
4. [Structure du projet](#4-structure-du-projet)
5. [Démarrage rapide](#5-démarrage-rapide)
6. [Utilisation de la console](#6-utilisation-de-la-console)
7. [Utilisation de l'interface web](#7-utilisation-de-linterface-web)
8. [Comment fonctionne le système](#8-comment-fonctionne-le-système)
9. [La base de connaissances](#9-la-base-de-connaissances)
10. [Validation et tests](#10-validation-et-tests)
11. [Export de l'arbre de décision (Mermaid)](#11-export-de-larbre-de-décision-mermaid)
12. [Dépannage](#12-dépannage)
13. [Limites et perspectives](#13-limites-et-perspectives)
14. [Équipe et encadrement](#14-équipe-et-encadrement)
15. [Références](#15-références)

---

## 1. Fonctionnalités

- **Dialogue guidé** : choix de la culture, de la saison et du stade, puis de l'organe atteint (feuilles, fruits, tiges, racines…) et du symptôme principal (arbre de décision).
- **60 questions discriminantes** (réponses *oui*, *non* ou *inconnu*) pour départager les hypothèses.
- **Conditions climatiques favorables** (humidité, température, feuillage mouillé…) posées **seulement** pour les problèmes dont au moins un signe a été confirmé.
- **Niveau de confiance** de chaque hypothèse, calculé avec les **facteurs de certitude MYCIN**, avec une étiquette d'interprétation (de « Très fortement confirmé » à « Infirmé »).
- **Plan d'action par mode de production** (conventionnel ou biologique) : mesures de lutte, précautions d'emploi, délai avant récolte (renvoyé à l'étiquette du produit).
- **Gestion de l'incertitude** : si le diagnostic est incertain, le système propose des **observations complémentaires** (examen à la loupe, coupe de tige, lavage des racines…) et recommande l'envoi d'un **échantillon à un laboratoire**.
- **Explication du « pourquoi »** : signes concordants, conditions confirmées, cycle de la maladie, statut documentaire et sources.
- **Deux interfaces** : application **console** et **interface web** (serveur HTTP de SWI-Prolog) en deux étapes, avec export PDF depuis le navigateur.
- **Contrôles automatiques** de la cohérence de la base de connaissances et de l'arbre de décision.

---

## 2. Cultures et problèmes couverts

4 cultures maraîchères, **20 problèmes** (maladies, ravageurs, troubles du sol).

| Culture | Problème | Type | Identifiant |
|---|---|---|---|
| Tomate | Mineuse de la tomate | Ravageur (insecte) | `mineuse_tomate` |
| Tomate | Mildiou | Oomycète | `mildiou_tomate` |
| Tomate | Pourriture grise | Champignon | `pourriture_grise_tomate` |
| Tomate | Chancre bactérien | Bactérie | `chancre_bacterien_tomate` |
| Tomate | Nématodes à galles | Ravageur du sol | `nematodes_galles_tomate` |
| Courgette | Oïdium | Champignon | `oidium_courgette` |
| Courgette | Fonte des semis | Complexe de maladies du sol | `fonte_semis_courgette` |
| Courgette | Acariens phytophages | Acarien | `acariens_courgette` |
| Courgette | Pucerons | Ravageur (insecte) | `pucerons_courgette` |
| Courgette | Mouches mineuses | Ravageur (insecte) | `mouches_mineuses_courgette` |
| Concombre | Mildiou | Oomycète | `mildiou_concombre` |
| Concombre | Alternariose | Champignon | `alternariose_concombre` |
| Concombre | Pourriture grise | Champignon | `pourriture_grise_concombre` |
| Concombre | Mouches blanches (aleurodes) | Ravageur (insecte) | `aleurodes_concombre` |
| Concombre | Nématodes à galles | Ravageur du sol | `nematodes_galles_concombre` |
| Pomme de terre | Mildiou | Oomycète | `mildiou_pomme_de_terre` |
| Pomme de terre | Alternariose | Champignon | `alternariose_pomme_de_terre` |
| Pomme de terre | Rhizoctone brun | Champignon | `rhizoctone_pomme_de_terre` |
| Pomme de terre | Gale commune | Bactérie | `gale_commune_pomme_de_terre` |
| Pomme de terre | Fusariose des tubercules | Champignon | `fusariose_pomme_de_terre` |

**Contexte pris en compte :** 4 saisons (printemps, été, automne, hiver) et 6 stades de culture (semis et plantule, croissance végétative, floraison, fructification, maturation et récolte, stockage).

---

## 3. Prérequis

- **SWI-Prolog 9.x** (testé avec la version 9.0.4) : <https://www.swi-prolog.org/Download.html>
- Pour l'interface web : un **navigateur web** récent.
- Aucune base de données ni dépendance externe.

Vérifier l'installation :

```bash
swipl --version
```

---

## 4. Structure du projet

```text
projet/
├── base_connaissances.pl          # Base de faits (signes, conditions, questions, sources…)
├── regles_diagnostic.pl           # Règles, score, facteurs de certitude, validation de la base
├── traitements_observations.pl    # Traitements par mode, précautions, observations, incertitude
├── moteur_inference.pl            # Diagnostic classique, dialogue de base, affichage
├── arbre_decision.pl              # Arbre de décision et dialogue console guidé
├── web_interface.pl               # Interface web (SmartPhyto)
├── photos/                        # (optionnel) photos des symptômes, voir section 7
└── README.md
```

> Les six fichiers `.pl` doivent rester **dans le même dossier** : ils se chargent mutuellement par leur nom (`ensure_loaded`). Si vous renommez un fichier, mettez à jour les lignes `ensure_loaded` correspondantes.

| Fichier | Rôle | Lignes |
|---|---|---:|
| `base_connaissances.pl` | Base de faits : cultures, problèmes, signes, conditions, questions, recommandations, sources | 1184 |
| `regles_diagnostic.pl` | Règles de correspondance, score, facteurs de certitude, validation de la base | 880 |
| `traitements_observations.pl` | Plans de traitement par mode, précautions, observations complémentaires, règle d'incertitude | 361 |
| `moteur_inference.pl` | Diagnostic classique, dialogue de base, affichage des résultats | 461 |
| `arbre_decision.pl` | Arbre de décision, dialogue console guidé, bilan, export Mermaid | 548 |
| `web_interface.pl` | Interface web en deux étapes | 1117 |
| **Total** | | **4551** |

### Dépendances entre fichiers

```mermaid
flowchart BT
    base[base_connaissances.pl]
    trait[traitements_observations.pl]
    regles[regles_diagnostic.pl]
    moteur[moteur_inference.pl]
    arbre[arbre_decision.pl]
    web[web_interface.pl]
    regles --> base
    regles --> trait
    moteur --> regles
    arbre --> moteur
    web --> moteur
    web --> arbre
```

---

## 5. Démarrage rapide

Placez-vous dans le dossier du projet, puis :

```bash
# 1. Vérifier que tout est cohérent
swipl web_interface.pl
?- verifier_base_connaissances.
?- verifier_arbre.
?- traitements_manquants.
?- halt.

# 2. Lancer la console guidée
swipl arbre_decision.pl
?- demarrer_dialogue_arbre.

# 3. Ou lancer l'interface web
swipl web_interface.pl
?- demarrer_web.
# puis ouvrir http://localhost:8080
```

---

## 6. Utilisation de la console

### Lancement

```bash
swipl arbre_decision.pl
?- demarrer_dialogue_arbre.
```

C'est le **point d'entrée recommandé**.

### Déroulement

1. **Culture**, **saison** et **stade** : menus numérotés.
2. **Organe atteint**, puis **symptôme principal** : menus numérotés (l'option « tous » regroupe les symptômes d'un organe).
3. **Questions discriminantes** : répondez `oui`, `non` ou `inconnu`.
4. **Conditions favorables** : posées seulement pour les problèmes ayant un signe confirmé.
5. **Résultats** : hypothèses classées par niveau de confiance, avec l'explication de chacune.
6. **Mode de production** : conventionnel ou biologique, puis plan de traitement et précautions.

### Format des réponses

| Saisie | Format |
|---|---|
| Menus numérotés | un numéro, **sans point final** |
| Questions | `oui`, `non` ou `inconnu`, **sans point final** |

Toute saisie invalide est refusée et la question est reposée.

> Le dialogue de base de `moteur_inference.pl` (`?- demarrer_dialogue.`) est conservé comme interface simplifiée sans arbre. Il utilise la syntaxe Prolog standard (réponses **avec** point final : `oui.`) et classe les hypothèses par score et non par niveau de confiance. Utilisez de préférence `demarrer_dialogue_arbre`.

### Extrait d'une session

```text
 RESULTATS DU DIAGNOSTIC
==============================================
Culture : Tomate
...
NIVEAU DE CONFIANCE (facteur de certitude MYCIN) :
  - Pourriture grise de la tomate : CF = 0.93 (93%)
        - Tres fortement confirme (CF > 0.8)
  - Chancre bacterien de la tomate : CF = 0.69 (69%)
        - Fortement confirme (0.6 < CF <= 0.8)
  - Mildiou de la tomate : CF = 0.37 (37%)
        - Faiblement confirme (0.2 < CF <= 0.4)
```

---

## 7. Utilisation de l'interface web

### Lancement

```bash
swipl web_interface.pl
?- demarrer_web.
```

Ouvrez ensuite **<http://localhost:8080>** dans un navigateur. Gardez le terminal ouvert tant que vous utilisez le site.

### Parcours en deux étapes

```mermaid
flowchart LR
    A["/ : culture, saison, stade"] --> B["/organe"]
    B --> C["/symptome"]
    C --> D["/questions : étape 1, symptômes"]
    D --> E["/conditions : étape 2, conditions + mode"]
    E --> F["/resultat"]
```

| Route | Rôle |
|---|---|
| `/` | Choix de la culture, de la saison et du stade |
| `/organe` | Choix de l'organe atteint |
| `/symptome` | Choix du symptôme principal |
| `/questions` | **Étape 1** : questions sur les symptômes |
| `/conditions` | **Étape 2** : conditions favorables (filtrées par les signes confirmés) et mode de production |
| `/resultat` | Hypothèses classées par CF, explication, plan de traitement, pistes si incertain |

### Page de résultat

Pour chaque hypothèse : rang, niveau de confiance (CF, étiquette, barre de progression), signes concordants, conditions confirmées, cycle de la maladie, recommandations préventives et correctives, **plan de traitement du mode choisi** (précautions et délai avant récolte), sources documentaires. Si le diagnostic est incertain, un bloc propose les **observations complémentaires** et la recommandation de laboratoire.

### Export PDF

La page de résultat possède une feuille de style d'impression : utilisez la fonction **Imprimer** du navigateur puis « Enregistrer au format PDF ».

### Photos des symptômes (optionnel)

Le site affiche des photos lorsqu'elles existent dans le dossier `photos/` (au même niveau que `web_interface.pl`). Sans photo, il affiche « Photos non disponibles pour ce problème ».

| Fichier | Contenu |
|---|---|
| `photos/<identifiant>.jpg` ou `.png` | Photo principale du problème (identifiants de la section 2) |
| `photos/<identifiant>_1.jpg` / `_2.jpg` (ou `.png`) | Photos supplémentaires |
| `photos/signature.png` ou `.jpg` | Cachet affiché en bas du rapport |

Exemple : `photos/mildiou_tomate.jpg`.

### Robustesse

Les paramètres des pages sont validés. Une culture, une saison ou un stade inconnu renvoie une **erreur HTTP 400** avec un message explicite.

---

## 8. Comment fonctionne le système

### 8.1 Vue d'ensemble

```mermaid
flowchart TD
    A[Culture, saison, stade] --> B[Organe, puis symptôme principal]
    B --> C[Hypothèses candidates : arbre de décision]
    C --> D[Questions discriminantes : oui / non / inconnu]
    D --> E[Signes confirmés : problèmes plausibles]
    E --> F[Conditions favorables des problèmes plausibles]
    F --> G[Calcul du CF MYCIN et du score, classement]
    G --> H{Diagnostic incertain ?}
    H -- oui --> I[Observations complémentaires et laboratoire]
    H -- non --> J[Mode de production]
    I --> J
    J --> K[Plan d'action : traitement, précautions, délai]
```

Le raisonnement est un **chaînage avant dirigé par les observations** : les réponses confirment des signes, qui sélectionnent des problèmes candidats, dont on évalue ensuite la plausibilité.

### 8.2 Arbre de décision

L'arbre part de l'**organe atteint** puis du **symptôme principal** et donne une liste de **problèmes candidats**. Il contient 12 organes et 29 symptômes ; `verifier_arbre` confirme que les 20 problèmes sont atteignables.

### 8.3 Sélection des hypothèses

Un problème n'est retenu que s'il a **au moins un signe confirmé** (`evidence_symptomatique/2`). Un problème sans preuve symptomatique n'apparaît jamais, et ses conditions climatiques ne sont pas posées.

### 8.4 Score heuristique (départage)

| Élément | Points |
|---|---:|
| Réponse « oui » à une question du problème | +2 |
| Réponse « non » | −1 |
| Réponse « inconnu » | 0 |
| Condition favorable confirmée | +1 par condition |
| Saison favorable au problème | +2 |
| Stade favorable au problème | +1 |

Le score **n'est pas une probabilité**. Le classement final se fait par **CF décroissant**, puis par score, puis par ordre alphabétique des identifiants.

### 8.5 Niveau de confiance : facteurs de certitude MYCIN

Un **CF** est un nombre dans [−1, +1] : +1 confirmation totale, 0 aucune information, −1 infirmation totale. Chaque signe et chaque condition d'un problème a un coefficient `regle_cf(Problème, Élément, CF)` (104 règles). Valeurs par défaut : 0,5 pour un signe, 0,3 pour une condition.

**Effet de la réponse :**

| Réponse | Coefficient utilisé |
|---|---|
| oui | CF conservé |
| non | −0,3 × \|CF\| |
| inconnu | 0 |
| condition non observée | non prise en compte |

**Combinaison de deux coefficients x et y :**

| Cas | Formule |
|---|---|
| x ≥ 0 et y ≥ 0 | x + y(1 − x) |
| x ≤ 0 et y ≤ 0 | x + y(1 + x) |
| signes opposés | (x + y) / (1 − min(\|x\|, \|y\|)) |

**Exemple (mildiou de la tomate) :** taches brunâtres (oui, 0,60) → aspect huileux (oui, 0,70) → progression rapide (non, −0,15) → humidité élevée (observée, 0,60) → feuillage mouillé (observée, 0,60).

`0,600 → 0,880 → 0,859 → 0,944 → 0,977`

**Étiquettes d'interprétation :**

| Intervalle | Étiquette |
|---|---|
| CF > 0,8 | Très fortement confirmé |
| 0,6 < CF ≤ 0,8 | Fortement confirmé |
| 0,4 < CF ≤ 0,6 | Modérément confirmé |
| 0,2 < CF ≤ 0,4 | Faiblement confirmé |
| 0 < CF ≤ 0,2 | Peu concluant |
| CF = 0 | Indéterminé |
| CF < 0 | Infirmé |

Le pourcentage affiché est max(0, CF) × 100.

### 8.6 Diagnostic incertain

Le diagnostic est jugé **incertain** si :

1. aucune hypothèse n'a de signe confirmé, **ou**
2. le meilleur CF est **inférieur à 0,6**, **ou**
3. l'écart entre les deux meilleurs CF est **inférieur à 0,15**.

Le système affiche alors, pour les trois meilleures hypothèses, des **observations complémentaires** (20 observations dans la base) et recommande l'envoi d'un échantillon à un laboratoire de phytopathologie. Les seuils 0,6 et 0,15 sont des choix de conception.

### 8.7 Plan d'action par mode de production

La base contient **40 plans de traitement** (20 problèmes × 2 modes) et des **précautions d'emploi** par mode. Le plan s'ajoute aux recommandations préventives et correctives du problème.

> **Délai avant récolte :** il dépend de chaque produit homologué. Le système ne l'invente pas : il le renvoie à l'**étiquette du produit** et au catalogue des usages de l'ONSSA. Le système ne propose ni dose ni nom de produit commercial.

---

## 9. La base de connaissances

### 9.1 Contenu

| Prédicat | Rôle | Faits |
|---|---|---:|
| `culture/2` | Cultures et nom scientifique | 4 |
| `probleme/2` | Problèmes et leur type | 20 |
| `signe_orientation/2` | Signes observables d'un problème | 63 |
| `condition_favorable/2` | Conditions favorisant un problème | 41 |
| `question_discriminante/2`, `texte_question/2`, `question_signes/2` | Questions, leur texte, les signes qu'un « oui » confirme | 60 |
| `recommandation_preventive/2`, `recommandation_corrective/2` | Mesures de prévention et correctives | 60 + 60 |
| `source_documentaire/4` | Références documentaires | 48 |
| `regle_cf/3` | Coefficient de certitude d'un signe ou d'une condition | 104 |
| `traitement/4` | Mesures par mode et délai avant récolte | 40 |
| `observation_complementaire/2` | Observations pour départager des hypothèses | 20 |
| `cycle_maladie/2` | Cycle de la maladie (information pédagogique) | 20 |

### 9.2 Sources

48 références documentaires : UC IPM (14), EPPO (9), **INRA Maroc (5)**, **ONSSA (5)**, Université du Minnesota (5), Cornell (2) et 8 autres organismes (1 chacun).

Chaque problème porte un **statut documentaire** (et une note) qui indique le niveau de confirmation de sa présence ou de sa description au Maroc.

> **Limite assumée :** 10 références sur 48 sont marocaines. Plusieurs problèmes reposent sur des sources internationales reconnues. L'homologation des produits doit toujours être vérifiée dans le **catalogue des usages de l'ONSSA**.

### 9.3 Ajouter ou modifier des connaissances

Pour ajouter un **problème**, il faut renseigner, dans `base_connaissances.pl` :

- `probleme/2`, `nom_probleme/2`, `culture_concernee/2`, `agent_causal/2`, `organe_atteint/2` ;
- `signe_orientation/2` et `condition_favorable/2` ;
- les saisons et stades favorables (`saisons_favorables/2`, `stades_favorables/2`), le cycle (`cycle_maladie/2`), le statut documentaire (`statut_preuve/2`, `note_preuve/2`) ;
- au moins une question (`question_discriminante/2`, `texte_question/2`, `question_signes/2`) ;
- les recommandations préventives et correctives, et leurs sources (`source_probleme/2`, `source_conseil/2`) ;
- les coefficients (`regle_cf/3`) dans `regles_diagnostic.pl` ;
- l'entrée dans l'arbre (`arbre_symptome/5`) dans `arbre_decision.pl` ;
- ses deux plans (`traitement/4`) et son observation (`observation_complementaire/2`) dans `traitements_observations.pl`.

> **Attention :** `verifier_base_connaissances` compare les effectifs à des valeurs **codées en dur** (4 cultures, 20 problèmes, 60 questions), dans `regles_diagnostic.pl` (lignes 540 à 542 environ : `NbCultures =:= 4`, `NbProblemes =:= 20`, `NbQuestions =:= 60`). Après tout ajout, mettez ces valeurs à jour, sinon la vérification affichera « ECHEC » même si toutes les listes sont vides. Pensez aussi à lancer `?- traitements_manquants.` pour lister les couples (problème, mode) sans plan de traitement.

---

## 10. Validation et tests

### 10.1 Contrôles automatiques

```prolog
?- verifier_base_connaissances.   % cohérence de la base
?- verifier_arbre.                % 20 problèmes atteignables depuis l'arbre
?- traitements_manquants.         % doit afficher 0 couple manquant
```

Sortie attendue de `verifier_base_connaissances` :

```text
Cultures uniques : 4
Problemes uniques : 20
Questions uniques : 60
Problemes incomplets : []
...
Verification structurelle et des references reussie.
```

### 10.2 Scénarios de test

Exécutés avec les prédicats réels du système (réponses non citées : « inconnu »).

| N° | Contexte | Observations | Résultat |
|---|---|---|---|
| S1 | Tomate, feuilles, été, floraison | Oui : taches brunâtres irrégulières, aspect huileux ; conditions : humidité élevée, feuillage mouillé durablement | Mildiou, CF = 0,981 : net |
| S2 | Tomate, racines, printemps, croissance | Oui : galles sur racines, croissance ralentie et jaunissement | Nématodes à galles, CF = 0,958 : net |
| S3 | Tomate, feuilles, été, floraison | Oui : lésions brunâtres uniquement | Pourriture grise, CF = 0,400 : **incertain** |
| S4 | Tomate, feuilles, été, floraison | Oui : taches brunâtres (mildiou), moisissure grise | Pourriture grise 0,900, mildiou 0,600 : écart 0,30, net |
| S5 | Concombre, feuilles, été, floraison | Oui : petits insectes blancs, envol, miellat ; condition : temps chaud | Mouches blanches, CF = 0,995 : net |
| S6 | Pomme de terre, tubercules, automne, stockage | Oui : cavités, moisissure ; non : lésions enfoncées ; condition : température de stockage élevée | Fusariose, CF = 0,940 : net |

### 10.3 Tests de l'interface web

| Requête | Code |
|---|---:|
| `/` | 200 |
| `/organe`, `/symptome`, `/questions`, `/conditions`, `/resultat` (paramètres valides) | 200 |
| `/organe` avec une culture inconnue | 400 |

Pour la tomate (feuilles, tous symptômes) : sans aucun signe confirmé, l'étape 2 ne demande aucune condition ; avec les taches brunâtres du mildiou confirmées, elle ne demande que les trois conditions du mildiou.

> Ces tests vérifient la **cohérence interne** du système. Ils ne constituent pas une validation agronomique sur des cas de terrain.

---

## 11. Export de l'arbre de décision (Mermaid)

L'arbre peut être exporté en code **Mermaid** pour être visualisé (par exemple sur <https://mermaid.live>) :

```prolog
?- generer_mermaid(tomate).      % arbre d'une culture
?- generer_tous_mermaid.         % arbres des 4 cultures
```

Le code s'affiche dans la console : copiez-le dans un éditeur Mermaid.

---

## 12. Dépannage

| Problème | Cause probable | Solution |
|---|---|---|
| `Reponse invalide` en console guidée | Saisie avec un point final ou mot différent de `oui` / `non` / `inconnu` | Tapez le mot **sans point** |
| `?- verifier_base_connaissances.` affiche **ECHEC** alors que toutes les listes sont vides | Les effectifs codés en dur (4, 20, 60) ne correspondent plus après un ajout | Mettre à jour les lignes 540 à 542 de `regles_diagnostic.pl` |
| `source_sink does not exist` ou `file not found` au chargement | Un fichier `.pl` manque ou a été renommé | Vérifier que les six fichiers sont dans le même dossier avec leurs noms d'origine |
| Le site ne s'ouvre pas sur le port 8080 | Port déjà utilisé, ou serveur non démarré | Fermer l'autre programme, ou relancer `?- demarrer_web.` ; vérifier que le terminal reste ouvert |
| « Photos non disponibles pour ce problème » | Dossier `photos/` absent ou fichier mal nommé | Créer `photos/` à côté de `web_interface.pl` et nommer les fichiers `<identifiant>.jpg` ou `.png` |
| Erreur HTTP 400 sur le site | Paramètre d'URL invalide (culture, saison ou stade) | Repartir de la page d'accueil `/` |
| Accents mal affichés dans le terminal (Windows) | Encodage de la console | Utiliser un terminal UTF-8, ou lancer `chcp 65001` avant `swipl` |

---

## 13. Limites et perspectives

### Limites

- **Sources marocaines limitées** : 10 références sur 48 (INRA Maroc, ONSSA) ; les autres sont internationales.
- **Coefficients fixés par expertise** : les 104 coefficients `regle_cf`, le facteur 0,3 des réponses « non », les valeurs par défaut (0,5 et 0,3) et les seuils d'incertitude (0,6 et 0,15) sont des choix de conception, non calibrés sur des données de terrain.
- **Pas de validation agronomique** sur des cas réels annotés par un phytopathologiste.
- **Produits phytosanitaires** : ni dose ni nom commercial ; délai avant récolte renvoyé à l'étiquette.
- **Périmètre** : 4 cultures, 20 problèmes ; pas de virus, de carences ni de stress hydrique ; un seul problème dominant est supposé.
- **Météo saisie manuellement** par l'utilisateur.
- **Interface web locale** : le serveur tourne sur le port 8080, il n'est pas durci pour un déploiement public.

### Perspectives

- Calibrer les facteurs de certitude à partir de cas annotés par des experts.
- Ajouter d'autres cultures (agrumes, olivier, céréales) et des troubles physiologiques.
- Connecter une source météorologique pour renseigner automatiquement les conditions.
- Reconnaître les symptômes à partir de photos.
- Compléter les sources marocaines (fiches ONSSA, publications INRA Maroc, IAV Hassan II).
- Conserver un historique des diagnostics.

---

## 14. Équipe et encadrement

| Rôle | Nom |
|---|---|
| Réalisé par | Ismail FADYL |
| Réalisé par | Abdelghani KEMMISSA |
| Encadrante et responsable du module | Pr. Hasna ELALAOUI |

Faculté des Sciences Semlalia de Marrakech, Université Cadi Ayyad. Master Intelligence Artificielle, semestre 1, année universitaire 2026/2027.

---

## 15. Références

- E. H. Shortliffe et B. G. Buchanan, « A model of inexact reasoning in medicine », *Mathematical Biosciences*, 23(3-4):351-379, 1975.
- J. Wielemaker, T. Schrijvers, M. Triska et T. Lager, « SWI-Prolog », *Theory and Practice of Logic Programming*, 12(1-2):67-96, 2012.
- ONSSA, *Catalogue des usages agricoles au Maroc* : <https://www.onssa.gov.ma/wp-content/uploads/2021/11/catalogue-des-usages-agricoles-au-maroc-du-04062015.pdf>
- ONSSA, *Fiches sur les organismes nuisibles* : <https://www.onssa.gov.ma/sante-vegetale-dsa/fiches-sur-les-organismes-nuisibles/>
- INRA Maroc, *Fiche technique tomate* : <https://www.inra.org.ma/sites/default/files/publications/fichetechniques/tomate.pdf>
- EPPO Global Database : <https://gd.eppo.int>
- UC IPM, University of California, *Pest Management Guidelines* : <https://ipm.ucanr.edu>
- Documentation SWI-Prolog : <https://www.swi-prolog.org/pldoc/doc_for?object=manual>