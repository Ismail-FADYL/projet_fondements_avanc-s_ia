% =====================================================================
% Fichier : moteur_inference_KEMMISSA_Abdelghani_FADYL_Ismail.pl
% Systeme expert de diagnostic phytosanitaire
% 4 cultures - 20 problemes
%
% Role :
%   - Diagnostic classique
%   - Dialogue interactif
%   - Collecte des conditions favorables
%   - Affichage des diagnostics et justifications
%
% Dependances :
%   - regles_diagnostic_KEMMISSA_Abdelghani_FADYL_Ismail.pl
%   - base_connaissances_KEMMISSA_Abdelghani_FADYL_Ismail.pl
%
% Les scores sont heuristiques et ne representent pas des probabilites.
% =====================================================================

:- use_module(library(lists)).
:- ensure_loaded('regles_diagnostic_KEMMISSA_Abdelghani_FADYL_Ismail.pl').

% ---------------------------------------------------------------------
% 1. DIAGNOSTIC CLASSIQUE
% Les signes et conditions correspondants sont definis dans le fichier
% regles_diagnostic_KEMMISSA_Abdelghani_FADYL_Ismail.pl.
% ---------------------------------------------------------------------

probleme_de_la_culture(Probleme, Culture) :-
    culture_concernee(Probleme, Culture).

score_compatibilite(Probleme, SignesObserves, ConditionsObservees,
                    Score, SignesTrouves, ConditionsTrouvees) :-
    signes_correspondants(Probleme, SignesObserves, SignesTrouves),
    conditions_correspondantes(
        Probleme, ConditionsObservees, ConditionsTrouvees
    ),
    length(SignesTrouves, NombreSignes),
    length(ConditionsTrouvees, NombreConditions),
    Score is NombreSignes + NombreConditions.

candidat_diagnostic(Culture, SignesObserves, ConditionsObservees,
                    Score-Probleme) :-
    probleme(Probleme, _),
    probleme_de_la_culture(Probleme, Culture),
    score_compatibilite(
        Probleme,
        SignesObserves,
        ConditionsObservees,
        Score,
        SignesTrouves,
        _
    ),
    SignesTrouves \= [],
    Score > 0.

% Classement par score decroissant.
% En cas d'egalite, classement alphabetique des identifiants.
comparer_resultats(Ordre, Score1-Probleme1, Score2-Probleme2) :-
    ( Score1 > Score2 -> Ordre = '<'
    ; Score1 < Score2 -> Ordre = '>'
    ; compare(Ordre, Probleme1, Probleme2)
    ).

diagnostics_tries(Culture, Signes, Conditions, Resultats) :-
    findall(
        Score-Probleme,
        candidat_diagnostic(
            Culture, Signes, Conditions, Score-Probleme
        ),
        Bruts
    ),
    predsort(comparer_resultats, Bruts, Resultats).

% ---------------------------------------------------------------------
% 2. AFFICHAGE DU DIAGNOSTIC CLASSIQUE
% ---------------------------------------------------------------------

afficher_elements([]) :-
    !,
    writeln('  Aucun element correspondant.').

afficher_elements(Liste) :-
    forall(
        member(Element, Liste),
        (
            texte_lisible(Element, Texte),
            format('  - ~a~n', [Texte])
        )
    ).

afficher_nom_probleme(Probleme) :-
    ( nom_probleme(Probleme, Nom)
    -> format('Probleme : ~a~n', [Nom])
    ;  format('Identifiant du probleme : ~w~n', [Probleme])
    ).

afficher_liste_ou_message([], Message) :-
    !,
    writeln(Message).

afficher_liste_ou_message(Liste, _) :-
    afficher_elements(Liste).

% NOTE :
% afficher_recommandations/1, afficher_sources/1 et texte_lisible/2
% sont reutilises depuis regles_diagnostic_KEMMISSA_Abdelghani_FADYL_Ismail.pl.
% Ils ne doivent pas etre redefinis dans ce fichier.

afficher_preuve(Probleme) :-
    ( statut_preuve(Probleme, Statut)
    ->
        texte_lisible(Statut, StatutTexte),
        format('Statut documentaire : ~a~n', [StatutTexte])
    ; true
    ),
    ( note_preuve(Probleme, Note)
    -> format('Note documentaire : ~a~n', [Note])
    ; true
    ).

afficher_diagnostic(Culture, Signes, Conditions, Score-Probleme) :-
    nl,
    writeln('--------------------------------------------------'),

    ( nom_culture(Culture, NomCulture)
    -> format('Culture : ~a~n', [NomCulture])
    ;  format('Culture : ~w~n', [Culture])
    ),

    afficher_nom_probleme(Probleme),
    format('Score de compatibilite : ~w~n', [Score]),

    signes_correspondants(Probleme, Signes, SignesTrouves),
    writeln('Signes correspondants :'),
    afficher_elements(SignesTrouves),

    conditions_correspondantes(
        Probleme, Conditions, ConditionsTrouvees
    ),
    writeln('Conditions favorables confirmees :'),
    afficher_elements(ConditionsTrouvees),
    
    (   cycle_maladie(Probleme, Cycle)
    ->  nl,
        writeln('Cycle de la maladie (information pedagogique) :'),
        format('~a~n', [Cycle])
    ;   true
    ),
    afficher_preuve(Probleme),
    afficher_sources(Probleme),

    writeln('--------------------------------------------------').

afficher_resultats(_, _, _, []) :-
    !,
    nl,
    writeln('Aucun diagnostic compatible trouve.'),
    writeln('Aucun signe correspondant n a ete confirme.'),
    writeln('Cela ne prouve pas que la culture est saine.').

afficher_resultats(Culture, Signes, Conditions, Resultats) :-
    nl,
    writeln('Diagnostics possibles, classes par score heuristique decroissant :'),
    forall(
        member(Resultat, Resultats),
        afficher_diagnostic(Culture, Signes, Conditions, Resultat)
    ),
    nl,
    writeln(
        'Attention : le score est heuristique et ne represente pas une probabilite.'
    ).

% Point d'entree du diagnostic classique avec affichage.
% Ce predicat est diagnostiquer/3 ; le fichier des regles utilise
% diagnostiquer/5 pour retourner les resultats structures.
diagnostiquer(Culture, Signes, Conditions) :-
    (
        culture(Culture, _)
    ->
        diagnostics_tries(Culture, Signes, Conditions, Resultats),
        afficher_resultats(
            Culture, Signes, Conditions, Resultats
        )
    ;
        format('Erreur : culture inconnue : ~w~n', [Culture]),
        fail
    ).

% ---------------------------------------------------------------------
% 3. DIALOGUE INTERACTIF
% ---------------------------------------------------------------------

demarrer_dialogue :-
    nl,
    writeln('=============================================='),
    writeln(' DIAGNOSTIC PHYTOSANITAIRE INTERACTIF'),
    writeln('=============================================='),
    writeln(
        'Cultures disponibles : tomate, courgette, concombre, pomme_de_terre.'
    ),
    lire_culture(Culture),
    lancer_dialogue(Culture).

lire_culture(Culture) :-
    write('Choisissez une culture (terminez par un point) : '),
    read(Saisie),
    (
        culture(Saisie, _)
    ->
        Culture = Saisie
    ;
        writeln(
            'Culture inconnue. Choisissez une culture de la liste.'
        ),
        lire_culture(Culture)
    ).

lancer_dialogue(Culture) :-
    findall(
        Question,
        (
            culture_concernee(Probleme, Culture),
            question_discriminante(Probleme, Question),
            texte_question(Question, _),
            question_signes(Question, Signes),
            Signes \= []
        ),
        QuestionsBrutes
    ),
    list_to_set(QuestionsBrutes, Questions),

    (
        Questions = []
    ->
        writeln(
            'Aucune question de diagnostic valide pour cette culture.'
        )
    ;
        format('~nDebut du diagnostic pour : ~w~n', [Culture]),
        writeln('Repondez par oui, non ou inconnu.'),
        writeln(
            'Chaque saisie Prolog doit se terminer par un point.'
        ),
        poser_questions(Questions, Reponses),
        construire_signes(Reponses, SignesObserves),
        collecter_conditions(
            Culture, SignesObserves, ConditionsObservees
        ),
        afficher_diagnostic_interactif(
            Culture,
            Reponses,
            SignesObserves,
            ConditionsObservees
        )
    ).

poser_questions([], []).

poser_questions(
    [Question|Reste],
    [Question-Reponse|Reponses]
) :-
    texte_question(Question, Texte),
    nl,
    writeln('----------------------------------------------'),
    format('Question : ~a~n', [Texte]),
    lire_reponse(Reponse),
    poser_questions(Reste, Reponses).

lire_reponse(Reponse) :-
    write('Votre reponse (oui./non./inconnu.) : '),
    read(Saisie),
    (
        memberchk(Saisie, [oui, non, inconnu])
    ->
        Reponse = Saisie
    ;
        writeln(
            'Reponse invalide. Saisissez oui., non. ou inconnu.'
        ),
        lire_reponse(Reponse)
    ).

% ---------------------------------------------------------------------
% 4. REPONSES POSITIVES -> SIGNES OBSERVES
%
% Cette version construire_signes/2 est propre au dialogue interactif.
% construire_signes/3 reste defini dans le fichier des regles.
% ---------------------------------------------------------------------

construire_signes(Reponses, SignesObserves) :-
    findall(
        Signe,
        (
            member(Question-oui, Reponses),
            question_signes(Question, Signes),
            member(Signe, Signes)
        ),
        Bruts
    ),
    sort(Bruts, SignesObserves).

% ---------------------------------------------------------------------
% 5. COLLECTE DES CONDITIONS FAVORABLES
% Ne demander que les conditions liees aux problemes symptomatiques.
% evidence_symptomatique/2 et conditions_correspondantes/3 sont
% reutilises depuis regles_diagnostic_KEMMISSA_Abdelghani_FADYL_Ismail.pl.
% ---------------------------------------------------------------------

collecter_conditions(Culture, SignesObserves, ConditionsObservees) :-
    findall(
        Condition,
        (
            culture_concernee(Probleme, Culture),
            evidence_symptomatique(Probleme, SignesObserves),
            condition_favorable(Probleme, Condition)
        ),
        Bruts
    ),
    sort(Bruts, Conditions),

    (
        Conditions = []
    ->
        ConditionsObservees = [],
        nl,
        writeln(
            'Aucune condition complementaire a verifier pour les signes saisis.'
        )
    ;
        nl,
        writeln('VERIFICATION DES CONDITIONS FAVORABLES'),
        writeln(
            'Repondez oui seulement si la condition est observee.'
        ),
        poser_conditions(Conditions, ConditionsObservees)
    ).

poser_conditions([], []).

poser_conditions(
    [Condition|Reste],
    ConditionsObservees
) :-
    nl,
    (
        texte_condition(Condition, Texte)
    ->
        format('Condition : ~a~n', [Texte])
    ;
        texte_lisible(Condition, Texte),
        format('Condition : ~a~n', [Texte])
    ),
    lire_reponse(Reponse),
    (
        Reponse = oui
    ->
        ConditionsObservees = [Condition|Autres]
    ;
        ConditionsObservees = Autres
    ),
    poser_conditions(Reste, Autres).

% ---------------------------------------------------------------------
% 6. RESULTATS DU DIALOGUE INTERACTIF
%
% Les scores et les predicats communs sont definis dans le fichier
% regles_diagnostic_KEMMISSA_Abdelghani_FADYL_Ismail.pl.
% ---------------------------------------------------------------------

resultats_questions(
    Culture,
    Reponses,
    SignesObserves,
    ConditionsObservees,
    Resultats
) :-
    findall(
        Score-Probleme,
        (
            probleme(Probleme, _),
            culture_concernee(Probleme, Culture),
            evidence_symptomatique(Probleme, SignesObserves),
            score_total_dialogue(
                Probleme,
                Reponses,
                ConditionsObservees,
                Score
            )
        ),
        Bruts
    ),
    predsort(comparer_resultats, Bruts, Resultats).

% ---------------------------------------------------------------------
% 7. AFFICHAGE DU RESULTAT INTERACTIF
% ---------------------------------------------------------------------

afficher_diagnostic_interactif(
    Culture,
    Reponses,
    Signes,
    Conditions
) :-
    resultats_questions(
        Culture, Reponses, Signes, Conditions, Resultats
    ),

    nl,
    writeln('=============================================='),
    writeln(' RESULTATS DU DIAGNOSTIC'),
    writeln('=============================================='),

    (
        nom_culture(Culture, NomCulture)
    ->
        format('Culture : ~a~n', [NomCulture])
    ;
        format('Culture : ~w~n', [Culture])
    ),

    nl,
    writeln('Signes confirmes par les reponses positives :'),
    afficher_elements(Signes),

    nl,
    writeln('Conditions favorables confirmees :'),
    afficher_elements(Conditions),

    (
        Resultats = []
    ->
        nl,
        writeln(
            'Aucune hypothese ne satisfait les criteres actuels.'
        ),
        writeln('Cela ne signifie pas que la culture est saine.'),
        writeln(
            'Verifiez les observations ou consultez un specialiste.'
        )
    ;
        afficher_resultats(
            Culture, Signes, Conditions, Resultats
        )
    ),

    nl,
    writeln(
        'Les resultats sont des hypotheses a verifier ; le score n est pas une probabilite.'
    ).

% ---------------------------------------------------------------------
% 8. COMPATIBILITE AVEC L'ANCIEN NOM DE VALIDATION
% Le controle complet est celui de regles_diagnostic_KEMMISSA_Abdelghani_FADYL_Ismail.pl.
% ---------------------------------------------------------------------

verifier_base :-
    verifier_base_connaissances.

% =====================================================================
% FIN DU FICHIER moteur_inference.pl
% =====================================================================