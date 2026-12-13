% =====================================================================
% Fichier : regles_diagnostic_KEMMISSA_Abdelghani_FADYL_Ismail.pl
% Projet  : Systeme expert de diagnostic phytosanitaire
% Role    : REGLES LOGIQUES UNIQUEMENT (aucun fait agronomique ici)
%
% Dependance : base_connaissances_KEMMISSA_Abdelghani_FADYL_Ismail.pl dans le meme dossier.
% Chargement : consult('regles_diagnostic_KEMMISSA_Abdelghani_FADYL_Ismail.pl').
%
% Le score produit est heuristique. Il ne represente pas une probabilite
% et ne remplace pas une confirmation par un specialiste ou un laboratoire.
% =====================================================================

:- encoding(utf8).
:- use_module(library(lists)).
:- ensure_loaded('base_connaissances_KEMMISSA_Abdelghani_FADYL_Ismail.pl').
:- ensure_loaded('traitements_observations_KEMMISSA_Abdelghani_FADYL_Ismail.pl').

% ---------------------------------------------------------------------
% 1. REGLES DE CONSULTATION DES CONNAISSANCES
% ---------------------------------------------------------------------

% problemes_culture(+Culture, -Problemes)
problemes_culture(Culture, Problemes) :-
    culture(Culture, _),
    findall(P, culture_concernee(P, Culture), Bruts),
    sort(Bruts, Problemes).

% problemes_par_organe(+Culture, +Organe, -Problemes)
problemes_par_organe(Culture, Organe, Problemes) :-
    culture(Culture, _),
    findall(P,
        ( culture_concernee(P, Culture), organe_atteint(P, Organe) ),
        Bruts),
    sort(Bruts, Problemes).

% problemes_par_signe(+Culture, +Signe, -Problemes)
problemes_par_signe(Culture, Signe, Problemes) :-
    culture(Culture, _),
    findall(P,
        ( culture_concernee(P, Culture), signe_orientation(P, Signe) ),
        Bruts),
    sort(Bruts, Problemes).

signes_du_probleme(Probleme, Signes) :-
    findall(S, signe_orientation(Probleme, S), Bruts),
    sort(Bruts, Signes).

conditions_du_probleme(Probleme, Conditions) :-
    findall(C, condition_favorable(Probleme, C), Bruts),
    sort(Bruts, Conditions).

facteurs_risque_du_probleme(Probleme, Facteurs) :-
    findall(F, facteur_risque(Probleme, F), Bruts),
    sort(Bruts, Facteurs).

facteurs_gestion_du_probleme(Probleme, Facteurs) :-
    findall(F, facteur_gestion(Probleme, F), Bruts),
    sort(Bruts, Facteurs).

questions_du_probleme(Probleme, Questions) :-
    findall(question(Code, Texte, Signes),
        ( question_discriminante(Probleme, Code),
          texte_question(Code, Texte),
          question_signes(Code, Signes) ),
        Bruts),
    sort(Bruts, Questions).

recommandations_preventives_du_probleme(Probleme, Recommandations) :-
    findall(R, recommandation_preventive(Probleme, R), Bruts),
    sort(Bruts, Recommandations).

recommandations_correctives_du_probleme(Probleme, Recommandations) :-
    findall(R, recommandation_corrective(Probleme, R), Bruts),
    sort(Bruts, Recommandations).

sources_du_probleme(Probleme, Sources) :-
    findall(source(Code, Organisme, Titre, URL),
        ( source_probleme(Probleme, Code),
          source_documentaire(Code, Organisme, Titre, URL) ),
        Bruts),
    sort(Bruts, Sources).

sources_conditions_du_probleme(Probleme, Sources) :-
    findall(condition_source(Condition, Code, Organisme, Titre, URL),
        ( source_condition_favorable(Probleme, Condition, Code),
          source_documentaire(Code, Organisme, Titre, URL) ),
        Bruts),
    sort(Bruts, Sources).

sources_conseil_du_probleme(Probleme, Sources) :-
    findall(source(Code, Organisme, Titre, URL),
        ( source_conseil(Probleme, Code),
          source_documentaire(Code, Organisme, Titre, URL) ),
        Bruts),
    sort(Bruts, Sources).

% fiche_probleme(+Probleme, -Fiche)
% Regroupe les informations principales en un seul terme.
fiche_probleme(Probleme,
    fiche(Nom, Type, Culture, Agents, Organes, Signes, Conditions,
          FacteursRisque, FacteursGestion, Questions, Statut, Note, Sources)) :-
    nom_probleme(Probleme, Nom),
    probleme(Probleme, Type),
    culture_concernee(Probleme, Culture),
    findall(A, agent_causal(Probleme, A), AgentsRetenusBruts),
    findall(A, agent_causal_possible(Probleme, A), AgentsPossiblesBruts),
    sort(AgentsRetenusBruts, AgentsRetenus),
    sort(AgentsPossiblesBruts, AgentsPossibles),
    Agents = agents(AgentsRetenus, AgentsPossibles),
    findall(O, organe_atteint(Probleme, O), OrganesBruts),
    sort(OrganesBruts, Organes),
    signes_du_probleme(Probleme, Signes),
    conditions_du_probleme(Probleme, Conditions),
    facteurs_risque_du_probleme(Probleme, FacteursRisque),
    facteurs_gestion_du_probleme(Probleme, FacteursGestion),
    questions_du_probleme(Probleme, Questions),
    statut_preuve(Probleme, Statut),
    note_preuve(Probleme, Note),
    sources_du_probleme(Probleme, Sources).

% ---------------------------------------------------------------------
% 2. VALIDATION DES ENTREES
% ---------------------------------------------------------------------

% signes_reconnus_pour_culture(+Culture, +Saisis, -Reconnus, -Inconnus)
signes_reconnus_pour_culture(Culture, SignesSaisis, Reconnus, Inconnus) :-
    culture(Culture, _),
    is_list(SignesSaisis),
    sort(SignesSaisis, SignesUniques),
    findall(S,
        ( member(S, SignesUniques),
          culture_concernee(P, Culture),
          signe_orientation(P, S) ),
        ReconnusBruts),
    sort(ReconnusBruts, Reconnus),
    subtract(SignesUniques, Reconnus, InconnusBruts),
    sort(InconnusBruts, Inconnus).

% ---------------------------------------------------------------------
% 3. COMPARAISON DES SIGNES ET DES CONDITIONS
% ---------------------------------------------------------------------

signes_correspondants(Probleme, SignesObserves, SignesTrouves) :-
    is_list(SignesObserves),
    signes_du_probleme(Probleme, SignesConnus),
    sort(SignesObserves, SignesUniques),
    intersection(SignesUniques, SignesConnus, SignesTrouves).

conditions_correspondantes(Probleme, ConditionsObservees, ConditionsTrouvees) :-
    is_list(ConditionsObservees),
    conditions_du_probleme(Probleme, ConditionsConnues),
    sort(ConditionsObservees, ConditionsUniques),
    intersection(ConditionsUniques, ConditionsConnues, ConditionsTrouvees).

% evidence_symptomatique(+Probleme, +SignesObserves)
% Vrai si au moins un signe observe correspond au probleme.
% Utilise par le dialogue (filtrage des candidats et des conditions).
evidence_symptomatique(Probleme, SignesObserves) :-
    signes_correspondants(Probleme, SignesObserves, SignesTrouves),
    SignesTrouves \= [].

% ---------------------------------------------------------------------
% 4. REGLE PRINCIPALE : DIAGNOSTIC A PARTIR DES SIGNES
% ---------------------------------------------------------------------

% diagnostic_candidat(+Culture, +Organe, +Signes, +Conditions,
%                     -Probleme, -NbSignes, -SignesMatches,
%                     -NbConditions, -ConditionsMatches)
%
% Un candidat doit concerner la culture, pouvoir toucher l'organe choisi
% et avoir au moins un signe correspondant. Les conditions seules ne
% suffisent jamais a declencher un diagnostic.

diagnostic_candidat(Culture, Organe, SignesObserves, ConditionsObservees,
                    Probleme, NbSignes, SignesMatches,
                    NbConditions, ConditionsMatches) :-
    culture(Culture, _),
    is_list(SignesObserves),
    is_list(ConditionsObservees),
    culture_concernee(Probleme, Culture),
    organe_atteint(Probleme, Organe),
    signes_correspondants(Probleme, SignesObserves, SignesMatches),
    SignesMatches \= [],
    length(SignesMatches, NbSignes),
    conditions_correspondantes(Probleme, ConditionsObservees, ConditionsMatches),
    length(ConditionsMatches, NbConditions).

% diagnostics_candidats(+Culture, +Organe, +Signes, +Conditions, -Resultats)
% Resultat : diagnostic(Code, Nom, Type, Statut, Score, NbSignes,
%                      SignesMatches, NbConditions, ConditionsMatches).
% Classement : score total decroissant, puis nombre de signes, puis code.

diagnostics_candidats(Culture, Organe, SignesObserves, ConditionsObservees,
                      Resultats) :-
    culture(Culture, _),
    is_list(SignesObserves),
    is_list(ConditionsObservees),
    findall(cle(NegScore, NegNbSignes, NegNbConditions, Probleme)-Resultat,
        ( diagnostic_candidat(Culture, Organe, SignesObserves,
                              ConditionsObservees, Probleme,
                              NbSignes, SignesMatches,
                              NbConditions, ConditionsMatches),
          nom_probleme(Probleme, Nom),
          probleme(Probleme, Type),
          statut_preuve(Probleme, Statut),
          Score is NbSignes + NbConditions,
          NegScore is -Score,
          NegNbSignes is -NbSignes,
          NegNbConditions is -NbConditions,
          Resultat = diagnostic(Probleme, Nom, Type, Statut, Score,
                               NbSignes, SignesMatches,
                               NbConditions, ConditionsMatches) ),
        Paires),
    keysort(Paires, PairesTriees),
    extraire_resultats(PairesTriees, Resultats).

extraire_resultats([], []).
extraire_resultats([_-Resultat|Paires], [Resultat|Resultats]) :-
    extraire_resultats(Paires, Resultats).

% Diagnostic sans conditions environnementales.
diagnostics_par_symptomes(Culture, Organe, Signes, Resultats) :-
    diagnostics_candidats(Culture, Organe, Signes, [], Resultats).

% Requete principale, qui retourne les resultats sans les afficher.
diagnostiquer(Culture, Organe, Signes, Conditions, Resultats) :-
    diagnostics_candidats(Culture, Organe, Signes, Conditions, Resultats).

% ---------------------------------------------------------------------
% 5. REGLES POUR LE QUESTIONNAIRE : REPONSES -> SIGNES OBSERVES
% ---------------------------------------------------------------------

% question_valide(+Probleme, +CodeQuestion)
% Verifie que la question a un texte et que ses signes appartiennent
% effectivement au probleme auquel elle est associee.
question_valide(Probleme, Question) :-
    question_discriminante(Probleme, Question),
    texte_question(Question, _),
    question_signes(Question, Signes),
    is_list(Signes),
    Signes \= [],
    forall(member(Signe, Signes), signe_orientation(Probleme, Signe)).

% questions_culture(+Culture, -Questions)
% Renvoie les questions validees des problemes de cette culture.
questions_culture(Culture, Questions) :-
    culture(Culture, _),
    findall(question(Probleme, Code, Texte),
        ( culture_concernee(Probleme, Culture),
          question_valide(Probleme, Code),
          texte_question(Code, Texte) ),
        Bruts),
    sort(Bruts, Questions).

% construire_signes(+Culture, +Reponses, -SignesObserves)
% Reponses est une liste de paires CodeQuestion-Reponse.
% Seules les reponses oui ajoutent les signes associes.
construire_signes(Culture, Reponses, SignesObserves) :-
    culture(Culture, _),
    is_list(Reponses),
    findall(Signe,
        ( member(Code-oui, Reponses),
          culture_concernee(Probleme, Culture),
          question_valide(Probleme, Code),
          question_signes(Code, Signes),
          member(Signe, Signes) ),
        Bruts),
    sort(Bruts, SignesObserves).

% ---------------------------------------------------------------------
% 6. SCORE HEURISTIQUE DES REPONSES INTERACTIVES
% ---------------------------------------------------------------------

% oui = +2 ; non = -1 ; inconnu = 0.
% Ce sont des poids heuristiques, pas des facteurs de certitude MYCIN.
score_reponse(oui, 2).
score_reponse(non, -1).
score_reponse(inconnu, 0).

score_question_valide(Probleme, Question, Reponse, Points) :-
    question_valide(Probleme, Question),
    question_signes(Question, Signes),
    member(Signe, Signes),
    signe_orientation(Probleme, Signe),
    memberchk(Reponse, [oui, non, inconnu]),
    !,
    score_reponse(Reponse, Points).
score_question_valide(_, _, _, 0).

score_questions(Probleme, Reponses, Score) :-
    is_list(Reponses),
    findall(Points,
        ( question_discriminante(Probleme, Question),
          member(Question-Reponse, Reponses),
          score_question_valide(Probleme, Question, Reponse, Points) ),
        ListePoints),
    sum_list(ListePoints, Score).

score_conditions(Probleme, ConditionsObservees, Score) :-
    conditions_correspondantes(Probleme, ConditionsObservees, Trouvees),
    length(Trouvees, Score).

score_total_dialogue(Probleme, Reponses, ConditionsObservees, ScoreTotal) :-
    score_questions(Probleme, Reponses, ScoreQuestions),
    score_conditions(Probleme, ConditionsObservees, ScoreConditions),
    ScoreTotal is ScoreQuestions + ScoreConditions.

% resultats_dialogue(+Culture, +Organe, +Reponses, +Conditions, -Resultats)
% Un candidat doit toujours avoir au moins un signe positif correspondant.
% Le score de dialogue combine les reponses et les conditions concordantes ;
% il sert au classement et n'elimine pas un candidat dont un signe est confirme.
resultats_dialogue(Culture, Organe, Reponses, ConditionsObservees, Resultats) :-
    construire_signes(Culture, Reponses, SignesObserves),
    is_list(ConditionsObservees),
    findall(cle(NegScore, NegNbSignes, NegNbConditions, Probleme)-Resultat,
        ( diagnostic_candidat(Culture, Organe, SignesObserves,
                              ConditionsObservees, Probleme,
                              NbSignes, SignesMatches,
                              NbConditions, ConditionsMatches),
          score_total_dialogue(Probleme, Reponses, ConditionsObservees, Score),
          nom_probleme(Probleme, Nom),
          probleme(Probleme, Type),
          statut_preuve(Probleme, Statut),
          NegScore is -Score,
          NegNbSignes is -NbSignes,
          NegNbConditions is -NbConditions,
          Resultat = diagnostic(Probleme, Nom, Type, Statut, Score,
                               NbSignes, SignesMatches,
                               NbConditions, ConditionsMatches) ),
        Paires),
    keysort(Paires, PairesTriees),
    extraire_resultats(PairesTriees, Resultats).

% diagnostiquer_par_reponses(+Culture, +Organe, +Reponses, +Conditions, -Resultats)
% Point d'entree pour une future interface qui recueille les reponses.
diagnostiquer_par_reponses(Culture, Organe, Reponses, ConditionsObservees, Resultats) :-
    culture(Culture, _),
    is_list(Reponses),
    is_list(ConditionsObservees),
    resultats_dialogue(Culture, Organe, Reponses, ConditionsObservees, Resultats).


% ---------------------------------------------------------------------
% 6bis. SCORE DE CONTEXTE (SAISON + STADE)
% Bonus heuristiques : saison typique = +2 ; stade sensible = +1.
% Jamais suffisants seuls : un candidat sans signe reste exclu.
% ---------------------------------------------------------------------

score_saison(Probleme, Saison, Bonus) :-
    (   saisons_favorables(Probleme, Saisons),
        memberchk(Saison, Saisons)
    ->  Bonus = 2
    ;   Bonus = 0
    ).

score_stade(Probleme, Stade, Bonus) :-
    (   stades_favorables(Probleme, Stades),
        memberchk(Stade, Stades)
    ->  Bonus = 1
    ;   Bonus = 0
    ).

score_contexte(Probleme, Saison, Stade, Bonus) :-
    score_saison(Probleme, Saison, BS),
    score_stade(Probleme, Stade, BSt),
    Bonus is BS + BSt.



% ---------------------------------------------------------------------
% 7. AFFICHAGE LISIBLE DES RESULTATS
% ---------------------------------------------------------------------

texte_lisible(Valeur, Texte) :-
    ( texte_condition(Valeur, Texte) -> true
    ; atom(Valeur) ->
        atomic_list_concat(Mots, '_', Valeur),
        atomic_list_concat(Mots, ' ', Texte)
    ; Texte = Valeur
    ).

afficher_liste_elements([]) :-
    !,
    writeln('  Aucun element correspondant.').
afficher_liste_elements(Liste) :-
    forall(member(E, Liste),
        ( texte_lisible(E, Texte), format('  - ~a~n', [Texte]) )).

afficher_recommandations(Probleme) :-
    recommandations_preventives_du_probleme(Probleme, Preventives),
    recommandations_correctives_du_probleme(Probleme, Correctives),
    nl, writeln('Recommandations preventives :'),
    afficher_liste_elements(Preventives),
    nl, writeln('Recommandations correctives :'),
    afficher_liste_elements(Correctives).

afficher_sources(Probleme) :-
    sources_du_probleme(Probleme, Sources),
    ( Sources = [] -> writeln('Aucune source associee dans la base.')
    ; writeln('Sources documentaires :'),
      forall(member(source(_, Organisme, Titre, URL), Sources),
          format('  - ~a (~a) : ~a~n', [Titre, Organisme, URL]))
    ).

afficher_diagnostic(Culture, diagnostic(Probleme, Nom, Type, Statut, Score,
                                         NbSignes, Signes, NbConditions, Conditions)) :-
    ( nom_culture(Culture, NomCulture) -> true ; NomCulture = Culture ),
    nl, writeln('--------------------------------------------------'),
    format('Culture : ~a~n', [NomCulture]),
    format('Probleme : ~a~n', [Nom]),
    format('Categorie : ~w~n', [Type]),
    format('Score de concordance : ~w~n', [Score]),
    format('Nombre de signes correspondants : ~w~n', [NbSignes]),
    writeln('Signes correspondants :'),
    afficher_liste_elements(Signes),
    format('Nombre de conditions correspondantes : ~w~n', [NbConditions]),
    writeln('Conditions favorables concordantes :'),
    afficher_liste_elements(Conditions),
    ( statut_preuve(Probleme, StatutPreuve) ->
        format('Statut documentaire : ~w~n', [StatutPreuve])
    ; format('Statut fourni : ~w~n', [Statut]) ),
    ( note_preuve(Probleme, Note) -> format('Note documentaire : ~a~n', [Note]) ; true ),
    ( cycle_maladie(Probleme, Cycle) ->
        nl, writeln('Cycle de la maladie (information pedagogique) :'),
        format('~a~n', [Cycle])
    ; true ),
    afficher_recommandations(Probleme),
    afficher_sources(Probleme),
    writeln('--------------------------------------------------').

afficher_resultats(Culture, []) :-
    !,
    format('Aucun diagnostic compatible pour la culture ~w avec ces observations.~n', [Culture]),
    writeln('Cela ne signifie pas que la culture est saine. Verifiez les observations ou consultez un specialiste.').
afficher_resultats(Culture, Resultats) :-
    writeln('Diagnostics possibles, classes par score :'),
    forall(member(R, Resultats), afficher_diagnostic(Culture, R)),
    writeln('Attention : le score est heuristique et ne represente pas une probabilite.').

afficher_diagnostiquer(Culture, Organe, Signes, Conditions) :-
    diagnostiquer(Culture, Organe, Signes, Conditions, Resultats),
    afficher_resultats(Culture, Resultats).

afficher_diagnostic_par_reponses(Culture, Organe, Reponses, Conditions) :-
    construire_signes(Culture, Reponses, Signes),
    resultats_dialogue(Culture, Organe, Reponses, Conditions, Resultats),
    ( Resultats = [] -> afficher_resultats(Culture, [])
    ; writeln('Signes deduits des reponses positives :'),
      afficher_liste_elements(Signes),
      afficher_resultats(Culture, Resultats) ).

% ---------------------------------------------------------------------
% 8. VERIFICATION STRUCTURELLE ET DES REFERENCES
% ---------------------------------------------------------------------

probleme_complet(Probleme) :-
    nom_probleme(Probleme, _),
    probleme(Probleme, _),
    culture_concernee(Probleme, Culture),
    culture(Culture, _),
    agent_causal(Probleme, _),
    organe_atteint(Probleme, _),
    signe_orientation(Probleme, _),
    question_valide(Probleme, _),
    statut_preuve(Probleme, _),
    note_preuve(Probleme, _),
    source_probleme(Probleme, Code),
    source_documentaire(Code, _, _, _).

question_invalide(Probleme, Question) :-
    question_discriminante(Probleme, Question),
    \+ question_valide(Probleme, Question).

source_probleme_invalide(Probleme, Code) :-
    source_probleme(Probleme, Code),
    \+ source_documentaire(Code, _, _, _).

source_condition_invalide(Probleme, Condition, Code) :-
    source_condition_favorable(Probleme, Condition, Code),
    \+ source_documentaire(Code, _, _, _).

source_conseil_invalide(Probleme, Code) :-
    source_conseil(Probleme, Code),
    \+ source_documentaire(Code, _, _, _).

% Signale une condition favorable qui ne possede aucune reference associee.
condition_sans_source(Probleme, Condition) :-
    condition_favorable(Probleme, Condition),
    \+ source_condition_favorable(Probleme, Condition, _).

% Signale un probleme dont les recommandations n'ont aucune source associee.
conseil_sans_source(Probleme) :-
    ( recommandation_preventive(Probleme, _)
    ; recommandation_corrective(Probleme, _) ),
    \+ source_conseil(Probleme, _).

verifier_base_connaissances :-
    findall(C, culture(C, _), CulturesBrutes),
    sort(CulturesBrutes, Cultures),
    length(Cultures, NbCultures),
    findall(P, probleme(P, _), ProblemesBrutes),
    sort(ProblemesBrutes, Problemes),
    length(Problemes, NbProblemes),
    findall(Q, question_discriminante(_, Q), QuestionsBrutes),
    sort(QuestionsBrutes, Questions),
    length(Questions, NbQuestions),
    findall(P, (member(P, Problemes), \+ probleme_complet(P)), IncompletsBruts),
    sort(IncompletsBruts, Incomplets),
    findall(P-Q, question_invalide(P, Q), QuestionsInvalidesBrutes),
    sort(QuestionsInvalidesBrutes, QuestionsInvalides),
    findall(P-Code, source_probleme_invalide(P, Code), SourcesInvalidesBrutes),
    sort(SourcesInvalidesBrutes, SourcesInvalides),
    findall(P-C-Code, source_condition_invalide(P, C, Code), SourcesConditionsInvalidesBrutes),
    sort(SourcesConditionsInvalidesBrutes, SourcesConditionsInvalides),
    findall(P-C, condition_sans_source(P, C), ConditionsSansSourceBrutes),
    sort(ConditionsSansSourceBrutes, ConditionsSansSource),
    findall(P, conseil_sans_source(P), ConseilsSansSourceBruts),
    sort(ConseilsSansSourceBruts, ConseilsSansSource),
    findall(P-Code, source_conseil_invalide(P, Code), SourcesConseilsInvalidesBrutes),
    sort(SourcesConseilsInvalidesBrutes, SourcesConseilsInvalides),
    findall(P, (member(P, Problemes), \+ saisons_favorables(P, _)), SansSaisonBruts),
    sort(SansSaisonBruts, SansSaison),
    findall(P, (member(P, Problemes), \+ stades_favorables(P, _)), SansStadeBruts),
    sort(SansStadeBruts, SansStade),
    findall(P, (member(P, Problemes), \+ cycle_maladie(P, _)), SansCycleBruts),
    sort(SansCycleBruts, SansCycle),
    format('Cultures uniques : ~w~n', [NbCultures]),
    format('Problemes uniques : ~w~n', [NbProblemes]),
    format('Questions uniques : ~w~n', [NbQuestions]),
    format('Problemes incomplets : ~w~n', [Incomplets]),
    format('Questions invalides : ~w~n', [QuestionsInvalides]),
    format('Sources de problemes invalides : ~w~n', [SourcesInvalides]),
    format('Sources de conditions invalides : ~w~n', [SourcesConditionsInvalides]),
    format('Conditions sans source : ~w~n', [ConditionsSansSource]),
    format('Conseils sans source : ~w~n', [ConseilsSansSource]),
    format('Sources de conseils invalides : ~w~n', [SourcesConseilsInvalides]),
    format('Problemes sans saison : ~w~n', [SansSaison]),
    format('Problemes sans stade : ~w~n', [SansStade]),
    format('Problemes sans cycle : ~w~n', [SansCycle]),
    ( NbCultures =:= 4,
      NbProblemes =:= 20,
      NbQuestions =:= 60,
      Incomplets = [],
      QuestionsInvalides = [],
      SourcesInvalides = [],
      SourcesConditionsInvalides = [],
      ConditionsSansSource = [],
      ConseilsSansSource = [],
      SourcesConseilsInvalides = [],
      SansSaison = [],
      SansStade = [],
      SansCycle = []
    -> writeln('Verification structurelle et des references reussie.')
    ; writeln('ECHEC : verifier les listes signalees ci-dessus.'), fail
    ).

% ---------------------------------------------------------------------
% 9. REQUETES DE TEST
% ---------------------------------------------------------------------
%
% Charger :
% ?- consult('regles_diagnostic.pl').
%
% Verifier la base :
% ?- verifier_base_connaissances.
%
% Lister les problemes de la tomate :
% ?- problemes_culture(tomate, Liste).
%
% Problemes pouvant toucher les feuilles de la tomate :
% ?- problemes_par_organe(tomate, feuilles, Liste).
%
% Diagnostic classique :
% ?- diagnostiquer(tomate, feuilles,
%      [taches_irregulieres_brunatres, aspect_huileux],
%      [humidite_elevee, feuillage_mouille_durablement], Resultats).
%
% Questions de la culture :
% ?- questions_culture(courgette, Questions).
%
% Reponses interactives : les identifiants des questions sont ceux de
% question_discriminante/2. Exemple :
% ?- diagnostiquer_par_reponses(tomate, feuilles,
%      [mildiou_taches_brunatres-oui, mildiou_aspect_huileux-oui],
%      [humidite_elevee], Resultats).
%
% Afficher un diagnostic au lieu de retourner seulement Resultats :
% ?- afficher_diagnostiquer(tomate, feuilles,
%      [taches_irregulieres_brunatres, aspect_huileux],
%      [humidite_elevee, feuillage_mouille_durablement]).


% ==========================================
% RECOMMANDATIONS SELON LE MODE DE PRODUCTION
% ==========================================

mode_production(conventionnel).
mode_production(biologique).

recommandations_selon_mode(Probleme, Mode) :-
    probleme(Probleme, _),
    mode_production(Mode),

    nom_probleme(Probleme, Nom),

    nl,
    writeln('===== RECOMMANDATIONS PHYTOSANITAIRES ====='),
    format('Probleme : ~w~n', [Nom]),
    format('Mode de production : ~w~n', [Mode]),

    nl,
    writeln('Mesures preventives :'),
    forall(
    recommandation_preventive(Probleme, R),
        (
            texte_recommandation(R, Texte),
            format('- ~w~n', [Texte])
        )
    ),

    nl,
    writeln('Mesures correctives :'),
    forall(
    recommandation_corrective(Probleme, R),
    (
        texte_recommandation(R, Texte),
        format('- ~w~n', [Texte])
    )
    ),

    nl,
    recommandations_specifiques_mode(Mode),
    afficher_traitement(Probleme, Mode),

    writeln('==========================================').

recommandations_specifiques_mode(conventionnel) :-
    writeln('Mode conventionnel :'),
    writeln('- Privilegier les mesures agronomiques et la lutte integree.'),
    writeln('- Si un traitement est necessaire, verifier son homologation ONSSA.'),
    writeln('- Respecter les doses, precautions et delais avant recolte de l etiquette.').

recommandations_specifiques_mode(biologique) :-
    writeln('Mode biologique :'),
    writeln('- Privilegier les methodes culturales, physiques et biologiques.'),
    writeln('- Verifier que tout intrant est autorise en agriculture biologique.'),
    writeln('- Respecter les exigences de certification et la reglementation locale.').


% ==========================================
% AFFICHAGE LISIBLE DES RECOMMANDATIONS
% ==========================================

texte_recommandation(Code, Texte) :-
    atom_string(Code, Chaine),
    split_string(Chaine, "_", "", Mots),
    atomic_list_concat(Mots, ' ', Phrase),
    atom_string(Phrase, Texte).


% =====================================================================
% MODULE MYCIN — FACTEURS DE CERTITUDE
%
% S'inspire directement du systeme expert MYCIN (Shortliffe, Stanford, 1976).
% S'AJOUTE au score heuristique existant, sans le remplacer.
%
% regle_cf(+Probleme, +Element, +CF)
%   Element = signe(Code) | condition(Code)
%   CF ∈ [-1.0, +1.0]
%
% Signification des coefficients :
%   +0.9 : signe quasi pathognomonique (quasi certain)
%   +0.7 : signe fortement orientant
%   +0.4 : signe faiblement orientant
%   -0.3 : signe qui devrait etre absent (exclusion)
%   condition : +0.6 si tres favorable, +0.4 sinon
% =====================================================================

% --- TOMATE ---
regle_cf(mineuse_tomate, signe(galeries_dans_les_feuilles), 0.9).
regle_cf(mineuse_tomate, signe(degats_internes_sur_les_fruits), 0.8).
regle_cf(mineuse_tomate, signe(larves_parfois_visibles), 0.5).
regle_cf(mineuse_tomate, condition(temperature_superieure_au_seuil_minimal_de_developpement_de_tuta_absoluta), 0.4).

regle_cf(mildiou_tomate, signe(taches_irregulieres_brunatres), 0.6).
regle_cf(mildiou_tomate, signe(aspect_huileux), 0.7).
regle_cf(mildiou_tomate, signe(progression_rapide_possible), 0.5).
regle_cf(mildiou_tomate, condition(humidite_elevee), 0.6).
regle_cf(mildiou_tomate, condition(feuillage_mouille_durablement), 0.6).
regle_cf(mildiou_tomate, condition(temperatures_fraiches_a_moderees), 0.5).

regle_cf(pourriture_grise_tomate, signe(lesions_brunatres), 0.4).
regle_cf(pourriture_grise_tomate, signe(tissus_qui_pourrissent), 0.6).
regle_cf(pourriture_grise_tomate, signe(duvet_grisatre_possible), 0.9).
regle_cf(pourriture_grise_tomate, condition(humidite_elevee), 0.6).
regle_cf(pourriture_grise_tomate, condition(temperatures_fraiches_a_moderees), 0.5).
regle_cf(pourriture_grise_tomate, condition(feuillage_mouille_durablement), 0.5).

regle_cf(chancre_bacterien_tomate, signe(fletrissement_parfois_unilateral), 0.8).
regle_cf(chancre_bacterien_tomate, signe(lesions_sur_les_tiges), 0.5).
regle_cf(chancre_bacterien_tomate, signe(petites_taches_sur_les_fruits), 0.6).
regle_cf(chancre_bacterien_tomate, signe(centre_brun_sur_les_taches), 0.7).
regle_cf(chancre_bacterien_tomate, condition(temperatures_chaudes), 0.5).
regle_cf(chancre_bacterien_tomate, condition(humidite_elevee), 0.4).

regle_cf(nematodes_galles_tomate, signe(galles_racinaires), 0.9).
regle_cf(nematodes_galles_tomate, signe(croissance_ralentie), 0.4).
regle_cf(nematodes_galles_tomate, signe(jaunissement), 0.3).
regle_cf(nematodes_galles_tomate, signe(fletrissement_si_atteinte_importante), 0.4).
regle_cf(nematodes_galles_tomate, condition(temperature_du_sol_superieure_a_environ_18_c), 0.5).
regle_cf(nematodes_galles_tomate, condition(humidite_du_sol_suffisante_pour_eclosion_des_juveniles), 0.4).

% --- COURGETTE ---
regle_cf(oidium_courgette, signe(depots_blancs_poudreux), 0.9).
regle_cf(oidium_courgette, signe(jaunissement), 0.3).
regle_cf(oidium_courgette, signe(dessechement_si_atteinte_progresse), 0.4).
regle_cf(oidium_courgette, condition(temperatures_moderees_a_chaudes), 0.5).
regle_cf(oidium_courgette, condition(humidite_relative_moderee_a_elevee), 0.4).
regle_cf(oidium_courgette, condition(feuillage_dense_et_faible_lumiere), 0.4).

regle_cf(fonte_semis_courgette, signe(graines_qui_pourrissent), 0.7).
regle_cf(fonte_semis_courgette, signe(base_de_tige_brunie_et_aqueuse), 0.8).
regle_cf(fonte_semis_courgette, signe(plantules_qui_s_affaissent_pres_du_sol), 0.8).
regle_cf(fonte_semis_courgette, condition(substrat_trop_humide), 0.6).
regle_cf(fonte_semis_courgette, condition(temperatures_fraiches_du_sol), 0.6).
regle_cf(fonte_semis_courgette, condition(croissance_lente_des_plantules), 0.4).

regle_cf(acariens_courgette, signe(petites_ponctuations_jaunatres), 0.6).
regle_cf(acariens_courgette, signe(feuillage_pale), 0.4).
regle_cf(acariens_courgette, signe(fines_toiles_possibles), 0.9).
regle_cf(acariens_courgette, condition(temps_chaud_et_sec), 0.6).

regle_cf(pucerons_courgette, signe(colonies_de_petits_insectes), 0.8).
regle_cf(pucerons_courgette, signe(enroulement_des_feuilles), 0.6).
regle_cf(pucerons_courgette, signe(miellat_collant_possible), 0.7).
regle_cf(pucerons_courgette, condition(abondance_de_jeunes_pousses_tendres), 0.5).

regle_cf(mouches_mineuses_courgette, signe(galeries_sinueuses_blanchatres), 0.9).
regle_cf(mouches_mineuses_courgette, signe(larves_visibles_dans_les_galeries), 0.8).
regle_cf(mouches_mineuses_courgette, condition(temperatures_chaudes_accelerent_le_developpement_des_mouches_mineuses), 0.4).

% --- CONCOMBRE ---
regle_cf(mildiou_concombre, signe(taches_jaune_pale_angulaires), 0.8).
regle_cf(mildiou_concombre, signe(taches_limitees_par_les_nervures), 0.7).
regle_cf(mildiou_concombre, signe(duvet_grisatre_a_violace_possible_sous_les_feuilles), 0.8).
regle_cf(mildiou_concombre, condition(humidite_elevee), 0.6).
regle_cf(mildiou_concombre, condition(feuillage_mouille_durablement), 0.6).
regle_cf(mildiou_concombre, condition(temperatures_fraiches_a_moderees), 0.5).

regle_cf(alternariose_concombre, signe(taches_circulaires_jaunatres_a_brunes), 0.7).
regle_cf(alternariose_concombre, signe(taches_pouvant_s_agrandir), 0.5).
regle_cf(alternariose_concombre, signe(anneaux_concentriques_possibles), 0.9).
regle_cf(alternariose_concombre, condition(humidite_elevee), 0.5).
regle_cf(alternariose_concombre, condition(feuillage_mouille_durablement), 0.5).
regle_cf(alternariose_concombre, condition(temperatures_chaudes), 0.4).

regle_cf(pourriture_grise_concombre, signe(lesions_aqueuses), 0.6).
regle_cf(pourriture_grise_concombre, signe(pourriture_molle), 0.7).
regle_cf(pourriture_grise_concombre, signe(moisissure_grise_possible), 0.9).
regle_cf(pourriture_grise_concombre, condition(humidite_elevee), 0.6).
regle_cf(pourriture_grise_concombre, condition(temperatures_fraiches_a_moderees), 0.5).
regle_cf(pourriture_grise_concombre, condition(humidite_libre_ou_condensation_prolongee), 0.6).

regle_cf(aleurodes_concombre, signe(petits_insectes_blancs_sous_les_feuilles), 0.8).
regle_cf(aleurodes_concombre, signe(envol_quand_on_secoue_le_feuillage), 0.9).
regle_cf(aleurodes_concombre, signe(miellat_possible), 0.5).
regle_cf(aleurodes_concombre, signe(fumagine_possible), 0.6).
regle_cf(aleurodes_concombre, condition(temps_chaud_favorable_aux_aleurodes), 0.5).

regle_cf(nematodes_galles_concombre, signe(galles_ou_renflements_racinaires), 0.9).
regle_cf(nematodes_galles_concombre, signe(croissance_inegale), 0.5).
regle_cf(nematodes_galles_concombre, signe(jaunissement), 0.3).
regle_cf(nematodes_galles_concombre, signe(fletrissement), 0.4).
regle_cf(nematodes_galles_concombre, condition(temperature_du_sol_superieure_a_environ_18_c), 0.5).
regle_cf(nematodes_galles_concombre, condition(humidite_du_sol_suffisante_pour_eclosion_des_juveniles), 0.4).

% --- POMME DE TERRE ---
regle_cf(mildiou_pomme_de_terre, signe(taches_irregulieres_brunatres_a_olivatres), 0.8).
regle_cf(mildiou_pomme_de_terre, signe(sporulation_blanchatre_possible), 0.9).
regle_cf(mildiou_pomme_de_terre, signe(pourriture_des_tubercules), 0.7).
regle_cf(mildiou_pomme_de_terre, condition(humidite_elevee), 0.6).
regle_cf(mildiou_pomme_de_terre, condition(feuillage_mouille_durablement), 0.6).
regle_cf(mildiou_pomme_de_terre, condition(temperatures_fraiches_a_moderees), 0.5).

regle_cf(alternariose_pomme_de_terre, signe(taches_brunes_circulaires), 0.7).
regle_cf(alternariose_pomme_de_terre, signe(anneaux_concentriques), 0.9).
regle_cf(alternariose_pomme_de_terre, condition(alternance_de_periodes_humides_et_seches), 0.5).
regle_cf(alternariose_pomme_de_terre, condition(temps_chaud_et_humide), 0.5).

regle_cf(rhizoctone_pomme_de_terre, signe(depots_noirs_durs_sur_tubercules), 0.9).
regle_cf(rhizoctone_pomme_de_terre, signe(levee_retardee), 0.5).
regle_cf(rhizoctone_pomme_de_terre, signe(lesions_sur_tiges_souterraines), 0.7).
regle_cf(rhizoctone_pomme_de_terre, condition(sol_froid_et_humide_au_moment_de_la_levee), 0.7).

regle_cf(gale_commune_pomme_de_terre, signe(lesions_brunes_rugueuses_et_liegeuses), 0.9).
regle_cf(gale_commune_pomme_de_terre, signe(lesions_parfois_surelevees), 0.6).
regle_cf(gale_commune_pomme_de_terre, signe(lesions_parfois_enfoncees), 0.5).
regle_cf(gale_commune_pomme_de_terre, condition(sol_sec_pendant_la_tuberisation), 0.7).
regle_cf(gale_commune_pomme_de_terre, condition(sol_neutre_ou_alcalin), 0.5).

regle_cf(fusariose_pomme_de_terre, signe(lesions_sombres_enfoncees), 0.8).
regle_cf(fusariose_pomme_de_terre, signe(tissus_secs), 0.6).
regle_cf(fusariose_pomme_de_terre, signe(cavites), 0.5).
regle_cf(fusariose_pomme_de_terre, signe(moisissure_blanche_ou_rosatre_possible), 0.7).
regle_cf(fusariose_pomme_de_terre, condition(temperature_de_stockage_elevee_accelerant_la_pourriture_seche), 0.6).

% ---------------------------------------------------------------------
% COMBINAISON MYCIN OFFICIELLE (Shortliffe, 1976)
%
% combiner_cf(+CF1, +CF2, -CF) :
%    deux CF positifs  : CF1 + CF2 * (1 - CF1)
%    deux CF negatifs  : CF1 + CF2 * (1 + CF1)
%    signes opposes    : (CF1 + CF2) / (1 - min(|CF1|, |CF2|))
% ---------------------------------------------------------------------

combiner_cf(CF1, CF2, CF) :-
    (   CF1 >= 0, CF2 >= 0
    ->  CF is CF1 + CF2 * (1 - CF1)
    ;   CF1 =< 0, CF2 =< 0
    ->  CF is CF1 + CF2 * (1 + CF1)
    ;   Min is min(abs(CF1), abs(CF2)),
        ( Min >= 1.0 -> CF = 0.0 ; CF is (CF1 + CF2) / (1 - Min) )
    ).

% CF par defaut si un signe/condition n'a pas de regle_cf explicite.
cf_defaut_signe(0.5).
cf_defaut_condition(0.3).

% cf_effectif(+Probleme, +Element, -CF)
cf_effectif(Probleme, Element, CF) :-
    (   regle_cf(Probleme, Element, CF0)
    ->  CF = CF0
    ;   Element = signe(_) -> cf_defaut_signe(CF)
    ;   cf_defaut_condition(CF)
    ).

% calculer_cf_probleme(+Probleme, +Reponses, +Conditions, -CF, -Detail)
% Reponses  : liste Code-oui/non/inconnu
% Conditions: liste de conditions observees (oui)
% CF        : resultat final ∈ [-1.0, +1.0]
% Detail    : liste d'elements utilises (pour transparence)
calculer_cf_probleme(Probleme, Reponses, Conditions, CF, Detail) :-
    findall(element(Element, CFx, Reponse),
        (   (   member(Q-Rep, Reponses),
                question_discriminante(Probleme, Q),
                question_signes(Q, Signes),
                member(Signe, Signes),
                Element = signe(Signe),
                cf_effectif(Probleme, Element, CFx0),
                cf_ajuster_par_reponse(CFx0, Rep, CFx),
                Reponse = Q-Rep
            )
        ;   (   member(Cond, Conditions),
                condition_favorable(Probleme, Cond),
                Element = condition(Cond),
                cf_effectif(Probleme, Element, CFx),
                Reponse = condition(Cond)
            )
        ),
        Detail),
    findall(CFi, member(element(_, CFi, _), Detail), CFs),
    foldl(combiner_cf, CFs, 0.0, CFBrut),
    CF is max(-1.0, min(1.0, CFBrut)).

% Un CF positif ne s'applique que si la reponse est oui.
% Un non inverse le signe (exclusion) ; inconnu met a 0.
cf_ajuster_par_reponse(CF0, oui,     CF) :- CF is CF0.
cf_ajuster_par_reponse(CF0, non,     CF) :- CF is -abs(CF0) * 0.3.
cf_ajuster_par_reponse(_,   inconnu, 0.0).

% cf_vers_pourcentage(+CF, -Pct) : CF <= 0 -> 0 %, CF = 1 -> 100 %.
cf_vers_pourcentage(CF, Pct) :- Pct is round(max(0.0, CF) * 100).

% etiquette_cf(+CF, -Texte) : interpretation pedagogique.
etiquette_cf(CF, 'Tres fortement confirme (CF > 0.8)') :- CF > 0.8, !.
etiquette_cf(CF, 'Fortement confirme (0.6 < CF <= 0.8)') :- CF > 0.6, !.
etiquette_cf(CF, 'Moderement confirme (0.4 < CF <= 0.6)') :- CF > 0.4, !.
etiquette_cf(CF, 'Faiblement confirme (0.2 < CF <= 0.4)') :- CF > 0.2, !.
etiquette_cf(CF, 'Peu concluant (0 < CF <= 0.2)') :- CF > 0.0, !.
etiquette_cf(0.0, 'Indetermine (CF = 0)') :- !.
etiquette_cf(_, 'Infirme (CF < 0)').