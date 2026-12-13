% =====================================================================
% Fichier : arbre_decision_KEMMISSA_Abdelghani_FADYL_Ismail.pl
% Projet  : Systeme expert de diagnostic phytosanitaire avec Prolog
% Role    : arbre de decision culture -> organe -> symptome -> candidats
%
% CHANGEMENTS (version corrigee) :
%   - verifier_arbre/0 : calcul dynamique du nombre de problemes atteignables
%   - lire_choix_numerique/2 : rappel "sans point final" dans le prompt
%   - afficher_bilan_arbre/4 : affichage du niveau de confiance (indice %)
%
% UTILISATION
%   ?- verifier_arbre.
%   ?- demarrer_dialogue_arbre.
%   ?- generer_mermaid(tomate).
%   ?- generer_tous_mermaid.
% =====================================================================

:- encoding(utf8).
:- use_module(library(lists)).
:- ensure_loaded('moteur_inference_KEMMISSA_Abdelghani_FADYL_Ismail.pl').

:- discontiguous arbre_organe/3.
:- discontiguous arbre_symptome/5.

% ---------------------------------------------------------------------
% 1. DONNEES DE L'ARBRE (inchange)
% ---------------------------------------------------------------------

% ============================ TOMATE =================================
arbre_organe(tomate, feuilles, 'Feuilles').
arbre_organe(tomate, fruits,   'Fruits').
arbre_organe(tomate, tiges,    'Tiges').
arbre_organe(tomate, racines,  'Racines').

arbre_symptome(tomate, feuilles, galeries,
    'Galeries dans les feuilles', [mineuse_tomate]).
arbre_symptome(tomate, feuilles, taches_huileuses,
    'Taches brunes irregulieres et huileuses', [mildiou_tomate]).
arbre_symptome(tomate, feuilles, duvet_gris,
    'Duvet gris et tissus pourris', [pourriture_grise_tomate]).
arbre_symptome(tomate, feuilles, fletrissement,
    'Fletrissement unilateral', [chancre_bacterien_tomate]).

arbre_symptome(tomate, fruits, galeries_internes,
    'Galeries internes', [mineuse_tomate]).
arbre_symptome(tomate, fruits, lesions_brunatres,
    'Lesions brunatres', [mildiou_tomate, pourriture_grise_tomate]).
arbre_symptome(tomate, fruits, pourriture_duvet,
    'Pourriture et duvet gris', [pourriture_grise_tomate]).
arbre_symptome(tomate, fruits, taches_centre_brun,
    'Petites taches a centre brun', [chancre_bacterien_tomate]).

arbre_symptome(tomate, tiges, lesions_brunatres,
    'Lesions brunatres', [mildiou_tomate, pourriture_grise_tomate]).
arbre_symptome(tomate, tiges, pourriture_duvet,
    'Pourriture et duvet gris', [pourriture_grise_tomate]).
arbre_symptome(tomate, tiges, lesions_tiges,
    'Lesions sur les tiges', [chancre_bacterien_tomate]).

arbre_symptome(tomate, racines, galles,
    'Galles racinaires', [nematodes_galles_tomate]).

% =========================== COURGETTE ===============================
arbre_organe(courgette, feuilles_petioles,  'Feuilles et petioles').
arbre_organe(courgette, graines_plantules,  'Graines et jeunes plantules').

arbre_symptome(courgette, feuilles_petioles, depot_blanc,
    'Depot blanc poudreux', [oidium_courgette]).
arbre_symptome(courgette, feuilles_petioles, ponctuations_toiles,
    'Ponctuations jaunes et fines toiles', [acariens_courgette]).
arbre_symptome(courgette, feuilles_petioles, colonies_enroulement,
    'Colonies d insectes et feuilles enroulees', [pucerons_courgette]).
arbre_symptome(courgette, feuilles_petioles, galeries_sinueuses,
    'Galeries blanches sinueuses', [mouches_mineuses_courgette]).

arbre_symptome(courgette, graines_plantules, plantules_affaissees,
    'Plantules affaissees ou base de tige brunie', [fonte_semis_courgette]).

% ============================ CONCOMBRE ==============================
arbre_organe(concombre, feuilles,      'Feuilles').
arbre_organe(concombre, fruits_tiges,  'Fruits, tiges ou tissus pourris').
arbre_organe(concombre, racines,       'Racines').

arbre_symptome(concombre, feuilles, taches_angulaires,
    'Taches angulaires limitees par les nervures', [mildiou_concombre]).
arbre_symptome(concombre, feuilles, taches_anneaux,
    'Taches circulaires avec anneaux', [alternariose_concombre]).
arbre_symptome(concombre, feuilles, insectes_blancs,
    'Petits insectes blancs', [aleurodes_concombre]).

arbre_symptome(concombre, fruits_tiges, lesions_moisissure,
    'Lesions aqueuses et moisissure grise', [pourriture_grise_concombre]).

arbre_symptome(concombre, racines, galles,
    'Galles ou renflements racinaires', [nematodes_galles_concombre]).

% ========================== POMME DE TERRE ===========================
arbre_organe(pomme_de_terre, feuilles,                  'Feuilles').
arbre_organe(pomme_de_terre, tubercules,                'Tubercules').
arbre_organe(pomme_de_terre, racines_tiges_souterraines,'Racines et tiges souterraines').

arbre_symptome(pomme_de_terre, feuilles, taches_anneaux,
    'Taches brunes circulaires avec anneaux', [alternariose_pomme_de_terre]).
arbre_symptome(pomme_de_terre, feuilles, taches_irregulieres,
    'Taches irregulieres brunes a olivatres', [mildiou_pomme_de_terre]).

arbre_symptome(pomme_de_terre, tubercules, pourriture_brunatre,
    'Pourriture brunatre', [mildiou_pomme_de_terre]).
arbre_symptome(pomme_de_terre, tubercules, lesions_rugueuses,
    'Lesions rugueuses et liegeuses', [gale_commune_pomme_de_terre]).
arbre_symptome(pomme_de_terre, tubercules, lesions_enfoncees_seche,
    'Lesions enfoncees et pourriture seche', [fusariose_pomme_de_terre]).
arbre_symptome(pomme_de_terre, tubercules, depots_noirs,
    'Depots noirs durs', [rhizoctone_pomme_de_terre]).

arbre_symptome(pomme_de_terre, racines_tiges_souterraines, lesions_levee,
    'Lesions sur tiges souterraines ou levee retardee', [rhizoctone_pomme_de_terre]).

% ---------------------------------------------------------------------
% 2. CANDIDATS ET QUESTIONS (inchange)
% ---------------------------------------------------------------------

candidats_symptome(Culture, Organe, tous, Candidats) :-
    !,
    findall(P,
        ( arbre_symptome(Culture, Organe, _, _, Liste),
          member(P, Liste)
        ),
        Bruts),
    sort(Bruts, Candidats).
candidats_symptome(Culture, Organe, Symptome, Candidats) :-
    arbre_symptome(Culture, Organe, Symptome, _, Candidats),
    !.

question_utilisable(Probleme) :-
    question_discriminante(Probleme, Question),
    texte_question(Question, _),
    question_signes(Question, Signes),
    Signes \= [],
    !.

questions_des_candidats(Candidats, Questions) :-
    findall(Question,
        ( member(Probleme, Candidats),
          question_discriminante(Probleme, Question),
          texte_question(Question, _),
          question_signes(Question, Signes),
          Signes \= []
        ),
        Bruts),
    list_to_set(Bruts, Questions).

% ---------------------------------------------------------------------
% 3. SAISIE (CORRIGE : hint "sans point final")
% ---------------------------------------------------------------------

lire_ligne(Ligne) :-
    read_line_to_string(user_input, Brute),
    (   Brute == end_of_file
    ->  Ligne = end_of_file
    ;   normalize_space(string(Ligne), Brute)
    ).

choisir_dans_menu(Titre, Options, Cle) :-
    nl,
    writeln(Titre),
    forall(nth1(I, Options, _-Texte),
           format('  ~w. ~w~n', [I, Texte])),
    lire_choix_numerique(Options, Cle).

lire_choix_numerique(Options, Cle) :-
    write('Votre choix (numero, sans point final) : '),
    lire_ligne(Ligne),
    (   Ligne == end_of_file
    ->  writeln('Fin de la saisie.'),
        fail
    ;   number_string(N, Ligne),
        integer(N),
        N > 0,
        nth1(N, Options, Cle0-_)
    ->  Cle = Cle0
    ;   writeln('Choix invalide. Tapez uniquement le numero, sans point final.'),
        lire_choix_numerique(Options, Cle)
    ).

reponse_synonyme(oui, oui).
reponse_synonyme(o, oui).
reponse_synonyme(non, non).
reponse_synonyme(n, non).
reponse_synonyme(inconnu, inconnu).
reponse_synonyme(i, inconnu).
reponse_synonyme('?', inconnu).
reponse_synonyme('je ne sais pas', inconnu).

lire_reponse_ligne(Reponse) :-
    write('Votre reponse (oui / non / inconnu, sans point final) : '),
    lire_ligne(Ligne),
    (   Ligne == end_of_file
    ->  writeln('Fin de la saisie.'),
        fail
    ;   string_lower(Ligne, Minuscules),
        atom_string(Atome, Minuscules),
        reponse_synonyme(Atome, R)
    ->  Reponse = R
    ;   writeln('Reponse invalide. Tapez oui, non ou inconnu (sans point).'),
        lire_reponse_ligne(Reponse)
    ).

poser_questions_ligne([], []).
poser_questions_ligne([Question|Reste], [Question-Reponse|Reponses]) :-
    texte_question(Question, Texte),
    nl,
    writeln('----------------------------------------------'),
    format('Question : ~a~n', [Texte]),
    lire_reponse_ligne(Reponse),
    poser_questions_ligne(Reste, Reponses).

poser_conditions_ligne([], []).
poser_conditions_ligne([Condition|Reste], Observees) :-
    texte_lisible(Condition, Texte),
    nl,
    format('Condition : ~a~n', [Texte]),
    lire_reponse_ligne(Reponse),
    (   Reponse == oui
    ->  Observees = [Condition|Autres]
    ;   Observees = Autres
    ),
    poser_conditions_ligne(Reste, Autres).

% ---------------------------------------------------------------------
% 4. MENU CULTURE -> ORGANE -> SYMPTOME (inchange)
% ---------------------------------------------------------------------

menu_arbre(Culture, Organe, Symptome, Candidats) :-
    findall(O-Texte, arbre_organe(Culture, O, Texte), Organes),
    choisir_dans_menu('Quel organe est atteint ?', Organes, Organe),
    findall(S-Texte,
            arbre_symptome(Culture, Organe, S, Texte, _),
            Symptomes0),
    append(Symptomes0,
           [tous-'Autre symptome / je ne sais pas'],
           Symptomes),
    choisir_dans_menu('Quel symptome observez-vous ?', Symptomes, Symptome),
    candidats_symptome(Culture, Organe, Symptome, Candidats).

% ---------------------------------------------------------------------
% 5. CONDITIONS ET RESULTATS (inchange)
% ---------------------------------------------------------------------

collecter_conditions_arbre(Candidats, Signes, Observees) :-
    findall(Condition,
        ( member(Probleme, Candidats),
          evidence_symptomatique(Probleme, Signes),
          condition_favorable(Probleme, Condition)
        ),
        Bruts),
    sort(Bruts, Conditions),
    (   Conditions = []
    ->  Observees = [],
        nl,
        writeln('Aucune condition complementaire a verifier.')
    ;   nl,
        writeln('VERIFICATION DES CONDITIONS FAVORABLES'),
        writeln('Repondez oui seulement si la condition est observee.'),
        poser_conditions_ligne(Conditions, Observees)
    ).

resultats_candidats(Candidats, Reponses, Signes, Conditions,
                    Saison, Stade, Resultats) :-
    findall(CF-Score-Probleme,
        ( member(Probleme, Candidats),
          probleme(Probleme, _),
          evidence_symptomatique(Probleme, Signes),
          score_total_dialogue(Probleme, Reponses, Conditions, ScoreBase),
          score_saison(Probleme, Saison, BonusSaison),
          score_stade(Probleme, Stade, BonusStade),
          Score is ScoreBase + BonusSaison + BonusStade,
          calculer_cf_probleme(Probleme, Reponses, Conditions, CF, _)
        ),
        Bruts),
    predsort(comparer_cf, Bruts, Tries),
    findall(Score-Probleme, member(_-Score-Probleme, Tries), Resultats).

% Classement : CF decroissant, puis score, puis identifiant.
comparer_cf(Ordre, CF1-S1-P1, CF2-S2-P2) :-
    (   CF1 > CF2 -> Ordre = '<'
    ;   CF1 < CF2 -> Ordre = '>'
    ;   S1 > S2   -> Ordre = '<'
    ;   S1 < S2   -> Ordre = '>'
    ;   compare(Ordre, P1, P2)
    ).


% ---------------------------------------------------------------------
% 6. DIALOGUE COMPLET (inchange)
% ---------------------------------------------------------------------

demarrer_dialogue_arbre :-
    (   executer_dialogue_arbre
    ->  demander_nouveau_diagnostic
    ;   nl,
        writeln('Dialogue interrompu.')
    ).

demander_nouveau_diagnostic :-
    nl,
    choisir_dans_menu(
        'Souhaitez-vous effectuer un autre diagnostic ?',
        [ oui-'Oui, nouveau diagnostic',
          non-'Non, terminer' ],
        Choix
    ),
    (   Choix == oui
    ->  demarrer_dialogue_arbre
    ;   nl,
        writeln('Merci d avoir utilise le systeme expert.'),
        writeln('Fin du diagnostic phytosanitaire.')
    ).

executer_dialogue_arbre :-
    nl,
    writeln('=============================================='),
    writeln(' DIAGNOSTIC PHYTOSANITAIRE GUIDE PAR L ARBRE'),
    writeln('=============================================='),
    findall(C-Nom, ( culture(C, _), nom_culture(C, Nom) ), Cultures),
    choisir_dans_menu('Quelle culture est concernee ?', Cultures, Culture),
    demander_saison(Saison),
    demander_stade(Stade),
    menu_arbre(Culture, _Organe, _Symptome, Candidats),
    afficher_candidats_arbre(Candidats),
    questions_des_candidats(Candidats, Questions),
    (   Questions = []
    ->  writeln('Aucune question disponible pour ces candidats.')
    ;   nl,
        writeln('Repondez par oui, non ou inconnu (sans point final).'),
        writeln('Certaines questions peuvent concerner d autres organes'),
        writeln('de la plante afin de mieux differencier les maladies.'),
        poser_questions_ligne(Questions, Reponses),
        construire_signes(Reponses, Signes),
        collecter_conditions_arbre(Candidats, Signes, Conditions),
        resultats_candidats(Candidats, Reponses, Signes, Conditions,
                            Saison, Stade, Resultats),
        afficher_bilan_arbre(Culture, Saison, Stade, Reponses,
                             Signes, Conditions, Resultats),
        proposer_recommandations_arbre(Resultats)
    ).

demander_saison(Saison) :-
    findall(S-Texte, saison(S, Texte), Options),
    choisir_dans_menu('A quelle saison sommes-nous ?', Options, Saison).

demander_stade(Stade) :-
    findall(St-Texte, stade_culture(St, Texte), Options),
    choisir_dans_menu('A quel stade est la culture ?', Options, Stade).



afficher_candidats_arbre(Candidats) :-
    nl,
    writeln('Problemes possibles selon l arbre de decision :'),
    forall(member(P, Candidats),
        (   nom_probleme(P, Nom)
        ->  format('  - ~a~n', [Nom])
        ;   format('  - ~w~n', [P])
        )).

% CORRIGE : afficher_bilan_arbre/5 recoit Reponses pour calculer
% l'indice de concordance (niveau de confiance en %).

afficher_bilan_arbre(Culture, Saison, Stade, Reponses, Signes, Conditions, Resultats) :-
    nl,
    writeln('=============================================='),
    writeln(' RESULTATS DU DIAGNOSTIC'),
    writeln('=============================================='),
    (   nom_culture(Culture, NomCulture)
    ->  format('Culture : ~a~n', [NomCulture])
    ;   format('Culture : ~w~n', [Culture])
    ),
    (   saison(Saison, TexteSaison)
    ->  format('Saison : ~a~n', [TexteSaison])
    ;   true
    ),
    (   stade_culture(Stade, TexteStade)
    ->  format('Stade : ~a~n', [TexteStade])
    ;   true
    ),
    nl,
    writeln('Signes confirmes par les reponses positives :'),
    afficher_elements(Signes),
    nl,
    writeln('Conditions favorables confirmees :'),
    afficher_elements(Conditions),
    afficher_resultats(Culture, Signes, Conditions, Resultats),
    (   Resultats = [_|_]
    ->  nl,
        writeln('NIVEAU DE CONFIANCE (facteur de certitude MYCIN) :'),
        forall(member(_-Probleme, Resultats),
            (   nom_probleme(Probleme, Nom),
                calculer_cf_probleme(Probleme, Reponses, Conditions, CF, _),
                cf_vers_pourcentage(CF, Pct),
                etiquette_cf(CF, Etiquette),
                format('  - ~a : CF = ~2f (~w%) - ~a~n', [Nom, CF, Pct, Etiquette])
            ))
    ;   true
    ),
    afficher_pistes(Resultats, Reponses, Conditions).

    

% ---------------------------------------------------------------------
% 7. VERIFICATION (CORRIGE : calcul dynamique)
% ---------------------------------------------------------------------

verifier_arbre :-
    findall(M, erreur_arbre(M), Brutes),
    sort(Brutes, Erreurs),
    findall(x, arbre_organe(_, _, _), LO),
    findall(x, arbre_symptome(_, _, _, _, _), LS),
    length(LO, NO),
    length(LS, NS),
    % CORRIGE : comptage dynamique des problemes atteignables
    findall(P,
        ( probleme(P, _),
          arbre_symptome(_, _, _, _, L),
          memberchk(P, L)
        ),
        Atteignables),
    sort(Atteignables, AtteignablesUniques),
    length(AtteignablesUniques, NAtteignables),
    format('Organes dans l arbre   : ~w~n', [NO]),
    format('Symptomes dans l arbre : ~w~n', [NS]),
    format('Problemes atteignables : ~w~n', [NAtteignables]),
    (   Erreurs = []
    ->  format('Arbre coherent : les ~w problemes sont atteignables.~n',
               [NAtteignables])
    ;   writeln('Erreurs detectees :'),
        forall(member(E, Erreurs), format('  - ~w~n', [E]))
    ).

erreur_arbre(M) :-
    arbre_symptome(C, _, S, _, L),
    member(P, L),
    \+ culture_concernee(P, C),
    format(atom(M), 'Symptome ~w (~w) : ~w n appartient pas a cette culture',
           [S, C, P]).
erreur_arbre(M) :-
    arbre_symptome(C, O, S, _, _),
    \+ arbre_organe(C, O, _),
    format(atom(M), 'Symptome ~w (~w) : organe ~w non declare', [S, C, O]).
erreur_arbre(M) :-
    arbre_organe(C, O, _),
    \+ arbre_symptome(C, O, _, _, _),
    format(atom(M), 'Organe ~w (~w) sans aucun symptome', [O, C]).
erreur_arbre(M) :-
    culture(C, _),
    \+ arbre_organe(C, _, _),
    format(atom(M), 'Culture ~w sans organe dans l arbre', [C]).
erreur_arbre(M) :-
    arbre_symptome(_, _, S, _, L),
    member(P, L),
    \+ probleme(P, _),
    format(atom(M), 'Symptome ~w : probleme inconnu ~w', [S, P]).
erreur_arbre(M) :-
    probleme(P, _),
    \+ ( arbre_symptome(_, _, _, _, L), memberchk(P, L) ),
    format(atom(M), 'Probleme ~w inatteignable depuis l arbre', [P]).
erreur_arbre(M) :-
    arbre_symptome(_, _, S, _, L),
    member(P, L),
    \+ question_utilisable(P),
    format(atom(M), 'Symptome ~w : ~w n a aucune question exploitable', [S, P]).
erreur_arbre(M) :-
    arbre_organe(C, O, _),
    findall(x, arbre_organe(C, O, _), L),
    length(L, N),
    N > 1,
    format(atom(M), 'Organe ~w (~w) declare ~w fois', [O, C, N]).
erreur_arbre(M) :-
    arbre_symptome(C, O, S, _, _),
    findall(x, arbre_symptome(C, O, S, _, _), L),
    length(L, N),
    N > 1,
    format(atom(M), 'Symptome ~w (~w/~w) declare ~w fois', [S, C, O, N]).
erreur_arbre(M) :-
    arbre_symptome(C, O, tous, _, _),
    format(atom(M), 'Code "tous" reserve utilise dans ~w/~w', [C, O]).

% ---------------------------------------------------------------------
% 8. EXPORT MERMAID (inchange)
% ---------------------------------------------------------------------

generer_mermaid(Culture) :-
    culture(Culture, _),
    nom_culture(Culture, NomCulture),
    nl,
    writeln('flowchart TD'),
    format('  racine["~w"]~n', [NomCulture]),
    forall(arbre_organe(Culture, O, TexteOrgane),
        format('  racine --> o_~w["~w"]~n', [O, TexteOrgane])),
    forall(arbre_symptome(Culture, O, S, TexteSymptome, Candidats),
        (   format('  o_~w --> s_~w_~w["~w"]~n', [O, O, S, TexteSymptome]),
            forall(member(P, Candidats),
                (   nom_probleme(P, NomProbleme),
                    format('  s_~w_~w --> p_~w["~w"]~n', [O, S, P, NomProbleme])
                ))
        )).

generer_tous_mermaid :-
    forall(culture(C, _),
        (   nl,
            format('%% ===== ~w =====~n', [C]),
            generer_mermaid(C)
        )).

% ---------------------------------------------------------------------
% 9. RECOMMANDATIONS APRES LE DIAGNOSTIC (inchange)
% ---------------------------------------------------------------------

proposer_recommandations_arbre([]) :-
    nl,
    writeln('Aucun diagnostic suffisamment etaye.'),
    writeln('Aucune recommandation specifique proposee.'),
    writeln('Effectuez des observations complementaires.').


proposer_recommandations_arbre([Score-Probleme | Autres]) :-
    nl,
    (   Autres = []
    ->  true
    ;   writeln('ATTENTION : plusieurs hypotheses sont possibles.'),
        writeln('Les recommandations concernent uniquement'),
        writeln('la premiere hypothese du classement.'),
        writeln('Confirmez le diagnostic avant toute intervention.')
    ),
    nom_probleme(Probleme, Nom),
    format('Hypothese principale : ~w~n', [Nom]),
    format('Score : ~w points~n', [Score]),
    
    choisir_dans_menu(
        'Quel est votre mode de production ?',
        [ conventionnel-'Agriculture conventionnelle',
          biologique-'Agriculture biologique' ],
        Mode
    ),
    recommandations_selon_mode(Probleme, Mode).

% ---------------------------------------------------------------------
% FIN DU FICHIER arbre_decision.pl
% ---------------------------------------------------------------------