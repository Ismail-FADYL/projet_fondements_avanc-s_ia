# SmartPhyto — Système expert de diagnostic phytosanitaire

**SmartPhyto** est un système expert d'aide au prédiagnostic des maladies, ravageurs et désordres physiologiques touchant quatre cultures maraîchères. Il est développé en **SWI-Prolog** et comprend une interface Web, un arbre de décision, un moteur d'inférence et un mécanisme de facteurs de certitude inspiré de MYCIN.

- **Auteurs :** Abdelghani KEMMISSA et Ismail FADYL
- **Encadrement :** Pr. ELALAOUI Hasna
- **Technologie principale :** SWI-Prolog

## 1. Portée de la base de connaissances

- **4** cultures : tomate, courgette, concombre et pomme de terre ;
- **20** problèmes phytosanitaires ;
- **12** organes observables ;
- **29** symptômes ;
- **60** questions discriminantes ;
- **41** conditions favorables ;
- **104** règles de facteurs de certitude (`regle_cf/3`) ;
- **40** entrées de traitement ;
- **48** sources documentaires.

Les problèmes modélisés relèvent notamment des maladies fongiques et bactériennes, des oomycètes, des ravageurs et des désordres associés.

## 2. Prérequis

- SWI-Prolog (version 8.x ou 9.x recommandée), accessible depuis le `PATH` ;
- un navigateur Web récent pour l'interface graphique.

L'interface Web utilise les bibliothèques HTTP fournies avec SWI-Prolog.

## 3. Arborescence du projet

Les noms des six modules Prolog correspondent exactement aux chemins utilisés dans les directives `ensure_loaded/1`. Les suffixes temporaires de version tels que `_4` ou `_5` ne doivent pas être ajoutés aux noms.

```text
SmartPhyto/
├── base_connaissances_KEMMISSA_Abdelghani_FADYL_Ismail.pl
├── regles_diagnostic_KEMMISSA_Abdelghani_FADYL_Ismail.pl
├── moteur_inference_KEMMISSA_Abdelghani_FADYL_Ismail.pl
├── arbre_decision_KEMMISSA_Abdelghani_FADYL_Ismail.pl
├── traitements_observations_KEMMISSA_Abdelghani_FADYL_Ismail.pl
├── web_interface_KEMMISSA_Abdelghani_FADYL_Ismail.pl
├── photos_KEMMISSA_Abdelghani_FADYL_Ismail/
├── Rapport_KEMMISSA_Abdelghani_FADYL_Ismail_corrige.pdf
└── README.md
```

Lancez les commandes depuis le dossier qui contient les six fichiers Prolog et le répertoire `photos_KEMMISSA_Abdelghani_FADYL_Ismail/`.

## 4. Lancement et utilisation

### Interface Web

1. Ouvrez un terminal dans le dossier du projet et chargez le module Web :

   ```bash
   swipl -q -s web_interface_KEMMISSA_Abdelghani_FADYL_Ismail.pl
   ```

2. À l'invite Prolog (`?-`), démarrez le serveur :

   ```prolog
   demarrer_web.
   ```

3. Ouvrez l'adresse locale suivante dans votre navigateur :

   ```text
   http://localhost:8080
   ```

4. Pour arrêter le serveur, revenez à la console Prolog et exécutez :

   ```prolog
   arreter_web.
   ```

### Mode console

Chargez l'arbre de décision :

```bash
swipl -q -s arbre_decision_KEMMISSA_Abdelghani_FADYL_Ismail.pl
```

Puis lancez le dialogue guidé à l'invite Prolog :

```prolog
demarrer_dialogue_arbre.
```

## 5. Architecture logicielle

1. **Base de connaissances** (`base_connaissances_...pl`) : faits sur les cultures, problèmes, agents, organes, signes, questions, conditions et sources.
2. **Règles de diagnostic** (`regles_diagnostic_...pl`) : prédicats de filtrage, règles `regle_cf/3` et combinaisons des facteurs de certitude.
3. **Moteur d'inférence** (`moteur_inference_...pl`) : calcul du score heuristique, calcul des CF et présentation des résultats.
4. **Arbre de décision** (`arbre_decision_...pl`) : dialogue guidé en console.
5. **Traitements et observations complémentaires** (`traitements_observations_...pl`) : mesures préventives et correctives selon le mode de production, ainsi que les observations proposées en cas d'incertitude.
6. **Interface Web** (`web_interface_...pl`) : parcours de diagnostic accessible sur le port `8080`.

Le score heuristique et le facteur de certitude (CF) sont deux indicateurs distincts. Le classement classique du moteur d'inférence repose sur le score heuristique ; les résultats de l'interface Web présentent également les facteurs de certitude.

## 6. Scénarios de validation

Les identifiants ci-dessous sont harmonisés avec le tableau 4.1 du rapport. Le scénario Web est présenté séparément des quatre scénarios ciblés.

| Identifiant | Type | Contexte / observations principales | Résultat attendu |
|---|---|---|---|
| **Web** | Parcours de l'interface Web | Tomate : galeries dans les feuilles, larves visibles et température favorable | Mineuse de la tomate — CF = 0,96 ; score heuristique = 6 |
| **S1** | Validation d'un CF élevé | Tomate : taches brunâtres irrégulières et aspect huileux ; humidité élevée et feuillage mouillé durablement | Mildiou de la tomate — CF = 0,981 |
| **S2** | Validation de l'incertitude | Tomate : seules les lésions brunâtres sont confirmées | Pourriture grise — CF = 0,400 ; observation d'un duvet gris poudreux et, si le doute persiste, analyse en laboratoire |
| **S3** | Diagnostic différentiel | Tomate : signes associés au mildiou et à la pourriture grise | Pourriture grise — CF = 0,900 ; mildiou — CF = 0,600 ; écart = 0,300 |
| **S4** | Validation multi-critères | Pomme de terre : cavités et moisissure sur tubercules ; signe de gale commune nié ; température de stockage élevée | Fusariose des tubercules — CF = 0,940 |

## 7. Cadre d'utilisation

Le facteur de certitude (CF), compris entre −1 et +1, exprime le soutien apporté à une hypothèse par les éléments observés. Il ne constitue pas une probabilité statistique. SmartPhyto est un outil d'aide au prédiagnostic : les cas ambigus ou graves doivent être examinés par un spécialiste ou confirmés par un laboratoire. Toute intervention phytosanitaire doit respecter les usages homologués, les doses et les délais avant récolte indiqués sur l'étiquette du produit.
