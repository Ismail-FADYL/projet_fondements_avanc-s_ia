% =====================================================================
% Fichier : traitements_observations_KEMMISSA_Abdelghani_FADYL_Ismail.pl
% Role    : plan d'action par mode de production (A1) et observations
%           complementaires en cas de diagnostic incertain (A2).
% IMPORTANT : verifier les homologations dans l'index phytosanitaire ONSSA.
%             Ne jamais inventer un delai avant recolte : il est propre
%             a chaque produit et figure sur son etiquette.
% =====================================================================
:- encoding(utf8).

% traitement(Probleme, Mode, Mesures, DelaiAvantRecolte).
traitement(mildiou_tomate, conventionnel,
    [ 'fongicide homologue ONSSA sur tomate contre le mildiou (verifier le catalogue des usages)',
      'alterner les modes d action pour limiter les resistances',
      'traiter de facon preventive avant les periodes fraiches et humides' ],
    'a lire sur l etiquette du produit choisi (propre a chaque produit)').
traitement(mildiou_tomate, biologique,
    [ 'cuivre (bouillie bordelaise) si autorise par votre organisme de certification',
      'eliminer et detruire les feuilles atteintes',
      'ameliorer l aeration et irriguer sans mouiller le feuillage' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(nematodes_galles_tomate, conventionnel,
    [ 'rotation avec des cultures non hotes',
      'porte-greffes ou varietes resistantes',
      'nematicide homologue ONSSA uniquement s il existe pour cet usage' ],
    'a lire sur l etiquette du produit (sans objet pour les mesures culturales)').
traitement(nematodes_galles_tomate, biologique,
    [ 'rotation avec des cultures non hotes',
      'solarisation du sol en periode chaude',
      'porte-greffes ou varietes resistantes' ],
    'sans objet pour les mesures culturales').

traitement(mineuse_tomate, conventionnel,
    [ 'piegeage massif et suivi par pieges a pheromones',
      'insecticide homologue ONSSA sur tomate contre Tuta absoluta',
      'alterner les modes d action' ],
    'a lire sur l etiquette du produit choisi (propre a chaque produit)').
traitement(mineuse_tomate, biologique,
    [ 'piegeage massif et pieges a pheromones',
      'auxiliaires de lutte biologique (punaises predatrices)',
      'bio-insecticide autorise en agriculture biologique',
      'eliminer les feuilles et fruits attaques' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(pourriture_grise_tomate, conventionnel,
    [ 'retirer les tissus et fruits pourris',
      'nettoyer les outils et eviter de blesser les plantes',
      'reduire l humidite et ameliorer la ventilation',
      'consulter l index phytosanitaire ONSSA pour un fongicide homologue sur cet usage si necessaire' ],
    'a lire sur l etiquette du produit choisi').
traitement(pourriture_grise_tomate, biologique,
    [ 'retirer les tissus et fruits pourris',
      'nettoyer les outils et eviter de blesser les plantes',
      'reduire l humidite et ameliorer la ventilation',
      'consulter le cahier des charges de certification pour un intrant autorise en agriculture biologique' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(chancre_bacterien_tomate, conventionnel,
    [ 'isoler les plantes suspectes et limiter leur manipulation',
      'retirer les plantes confirmees selon les conseils phytosanitaires',
      'desinfecter les outils et ne pas reutiliser les debris contamines',
      'consulter l index phytosanitaire ONSSA pour tout produit autorise sur cet usage' ],
    'a lire sur l etiquette du produit choisi (sans objet pour l arrachage)').
traitement(chancre_bacterien_tomate, biologique,
    [ 'isoler les plantes suspectes et limiter leur manipulation',
      'retirer les plantes confirmees selon les conseils phytosanitaires',
      'desinfecter les outils et ne pas reutiliser les debris contamines',
      'consulter le cahier des charges de certification pour un intrant autorise en agriculture biologique' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio (sans objet pour l arrachage)').

traitement(oidium_courgette, conventionnel,
    [ 'retirer les feuilles tres atteintes si la culture le permet',
      'ameliorer l aeration et eviter les exces d engrais azote',
      'confirmer le diagnostic et evaluer la necessite d une intervention',
      'consulter l index phytosanitaire ONSSA pour un fongicide anti-oidium homologue sur courgette' ],
    'a lire sur l etiquette du produit choisi').
traitement(oidium_courgette, biologique,
    [ 'retirer les feuilles tres atteintes si la culture le permet',
      'ameliorer l aeration et eviter les exces d engrais azote',
      'confirmer le diagnostic et evaluer la necessite d une intervention',
      'consulter le cahier des charges de certification pour un intrant autorise (ex. soufre selon homologation)' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(fonte_semis_courgette, conventionnel,
    [ 'retirer les plantules effondrees et le substrat contamine',
      'reduire l arrosage excessif et corriger le drainage',
      'nettoyer les contenants et resemer dans un substrat sain si necessaire',
      'consulter l index phytosanitaire ONSSA pour un produit homologue sur cet usage si necessaire' ],
    'sans objet en pepiniere (ou a lire sur l etiquette du produit choisi)').
traitement(fonte_semis_courgette, biologique,
    [ 'retirer les plantules effondrees et le substrat contamine',
      'reduire l arrosage excessif et corriger le drainage',
      'nettoyer les contenants et resemer dans un substrat sain si necessaire',
      'consulter le cahier des charges de certification pour un intrant autorise en agriculture biologique' ],
    'sans objet en pepiniere (ou a lire dans le cahier des charges bio)').

traitement(acariens_courgette, conventionnel,
    [ 'examiner le dessous des feuilles pour confirmer les acariens',
      'eliminer les feuilles tres atteintes si approprie',
      'preserver les acariens predateurs et privilegier une intervention selective',
      'consulter l index phytosanitaire ONSSA pour un acaricide homologue sur courgette' ],
    'a lire sur l etiquette du produit choisi').
traitement(acariens_courgette, biologique,
    [ 'examiner le dessous des feuilles pour confirmer les acariens',
      'eliminer les feuilles tres atteintes si approprie',
      'preserver les acariens predateurs et privilegier une intervention selective',
      'consulter le cahier des charges de certification pour un intrant autorise en agriculture biologique' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(pucerons_courgette, conventionnel,
    [ 'retirer les pousses fortement colonisees si approprie',
      'surveiller les colonies et la presence d auxiliaires',
      'privilegier une methode de lutte selective adaptee a la culture',
      'consulter l index phytosanitaire ONSSA pour un aphicide homologue sur courgette' ],
    'a lire sur l etiquette du produit choisi').
traitement(pucerons_courgette, biologique,
    [ 'retirer les pousses fortement colonisees si approprie',
      'surveiller les colonies et la presence d auxiliaires',
      'privilegier une methode de lutte selective adaptee a la culture',
      'consulter le cahier des charges de certification pour un intrant autorise en agriculture biologique' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(mouches_mineuses_courgette, conventionnel,
    [ 'retirer les feuilles tres minees si approprie',
      'verifier la presence de larves dans les galeries',
      'preserver les parasitoides et eviter les traitements non justifies',
      'consulter l index phytosanitaire ONSSA pour un insecticide homologue sur cet usage' ],
    'a lire sur l etiquette du produit choisi').
traitement(mouches_mineuses_courgette, biologique,
    [ 'retirer les feuilles tres minees si approprie',
      'verifier la presence de larves dans les galeries',
      'preserver les parasitoides et eviter les traitements non justifies',
      'consulter le cahier des charges de certification pour un intrant autorise en agriculture biologique' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(mildiou_concombre, conventionnel,
    [ 'retirer les feuilles tres atteintes si cela est faisable',
      'limiter l humectation du feuillage et ameliorer l aeration',
      'faire confirmer la maladie et evaluer rapidement son extension',
      'consulter l index phytosanitaire ONSSA pour un fongicide homologue contre le mildiou du concombre' ],
    'a lire sur l etiquette du produit choisi').
traitement(mildiou_concombre, biologique,
    [ 'retirer les feuilles tres atteintes si cela est faisable',
      'limiter l humectation du feuillage et ameliorer l aeration',
      'faire confirmer la maladie et evaluer rapidement son extension',
      'consulter le cahier des charges de certification pour un intrant autorise (ex. cuivre selon homologation)' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(alternariose_concombre, conventionnel,
    [ 'retirer les feuilles tres atteintes',
      'eliminer les debris infectes et desinfecter les outils',
      'corriger les conditions d humidite et surveiller la culture',
      'consulter l index phytosanitaire ONSSA pour un fongicide homologue sur cet usage' ],
    'a lire sur l etiquette du produit choisi').
traitement(alternariose_concombre, biologique,
    [ 'retirer les feuilles tres atteintes',
      'eliminer les debris infectes et desinfecter les outils',
      'corriger les conditions d humidite et surveiller la culture',
      'consulter le cahier des charges de certification pour un intrant autorise en agriculture biologique' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(pourriture_grise_concombre, conventionnel,
    [ 'retirer les fruits et tissus pourris',
      'assainir les outils et eviter les blessures supplementaires',
      'ameliorer la ventilation et reduire l humidite persistante',
      'consulter l index phytosanitaire ONSSA pour un fongicide homologue sur cet usage' ],
    'a lire sur l etiquette du produit choisi').
traitement(pourriture_grise_concombre, biologique,
    [ 'retirer les fruits et tissus pourris',
      'assainir les outils et eviter les blessures supplementaires',
      'ameliorer la ventilation et reduire l humidite persistante',
      'consulter le cahier des charges de certification pour un intrant autorise en agriculture biologique' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(aleurodes_concombre, conventionnel,
    [ 'verifier les feuilles et estimer l importance de l infestation',
      'retirer les feuilles tres colonisees si approprie',
      'privilegier les methodes selectives et preserver les auxiliaires',
      'consulter l index phytosanitaire ONSSA pour un insecticide homologue contre les aleurodes du concombre' ],
    'a lire sur l etiquette du produit choisi').
traitement(aleurodes_concombre, biologique,
    [ 'verifier les feuilles et estimer l importance de l infestation',
      'retirer les feuilles tres colonisees si approprie',
      'privilegier les methodes selectives et preserver les auxiliaires',
      'consulter le cahier des charges de certification pour un intrant autorise ou lacher d auxiliaires' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(nematodes_galles_concombre, conventionnel,
    [ 'verifier les racines et confirmer les galles',
      'retirer les residus racinaires atteints et eviter le deplacement de sol',
      'adapter la rotation et demander un conseil pour la gestion du sol',
      'consulter l index phytosanitaire ONSSA pour un nematicide homologue uniquement si necessaire' ],
    'a lire sur l etiquette du produit (sans objet pour les mesures culturales)').
traitement(nematodes_galles_concombre, biologique,
    [ 'verifier les racines et confirmer les galles',
      'retirer les residus racinaires atteints et eviter le deplacement de sol',
      'adapter la rotation et envisager la solarisation du sol en periode chaude',
      'consulter le cahier des charges de certification pour tout amendement ou intrant autorise' ],
    'sans objet pour les mesures culturales').

traitement(mildiou_pomme_de_terre, conventionnel,
    [ 'retirer les parties aeriennes tres atteintes selon la situation',
      'inspecter les tubercules et ecarter ceux qui presentent des symptomes',
      'demander rapidement un avis technique en cas de progression rapide',
      'consulter l index phytosanitaire ONSSA pour un fongicide homologue contre le mildiou de la pomme de terre' ],
    'a lire sur l etiquette du produit choisi').
traitement(mildiou_pomme_de_terre, biologique,
    [ 'retirer les parties aeriennes tres atteintes selon la situation',
      'inspecter les tubercules et ecarter ceux qui presentent des symptomes',
      'demander rapidement un avis technique en cas de progression rapide',
      'consulter le cahier des charges de certification pour un intrant cuprique autorise' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(alternariose_pomme_de_terre, conventionnel,
    [ 'retirer les residus vegetaux infectes',
      'verifier les symptomes foliaires et suivre leur evolution',
      'evaluer le stress des plantes et corriger la gestion de la culture',
      'consulter l index phytosanitaire ONSSA pour un fongicide homologue sur cet usage' ],
    'a lire sur l etiquette du produit choisi').
traitement(alternariose_pomme_de_terre, biologique,
    [ 'retirer les residus vegetaux infectes',
      'verifier les symptomes foliaires et suivre leur evolution',
      'evaluer le stress des plantes et corriger la gestion de la culture',
      'consulter le cahier des charges de certification pour un intrant autorise en agriculture biologique' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement(rhizoctone_pomme_de_terre, conventionnel,
    [ 'trier les tubercules et ecarter ceux qui sont fortement atteints',
      'verifier les plants et les tiges souterraines pour evaluer les degats',
      'ameliorer les conditions de levee et prevoir du materiel sain pour la prochaine culture',
      'consulter l index phytosanitaire ONSSA pour un traitement des plants homologue sur cet usage' ],
    'a lire sur l etiquette du produit choisi (traitement de plantation)').
traitement(rhizoctone_pomme_de_terre, biologique,
    [ 'trier les tubercules et ecarter ceux qui sont fortement atteints',
      'verifier les plants et les tiges souterraines pour evaluer les degats',
      'ameliorer les conditions de levee et utiliser des plants certifies sains',
      'consulter le cahier des charges de certification pour un intrant de biocontrole autorise' ],
    'sans objet pour les mesures culturales (ou selon etiquette de l intrant bio)').

traitement(gale_commune_pomme_de_terre, conventionnel,
    [ 'trier les tubercules et evaluer les degats commerciaux',
      'eviter de conserver les tubercules tres atteints comme semences',
      'ajuster la gestion de l eau et la rotation pour les cultures suivantes',
      'consulter l index phytosanitaire ONSSA pour verifier les mesures ou produits autorises' ],
    'sans objet en cours de conservation (gestion preventive au champ)').
traitement(gale_commune_pomme_de_terre, biologique,
    [ 'trier les tubercules et evaluer les degats commerciaux',
      'eviter de conserver les tubercules tres atteints comme semences',
      'ajuster la gestion de l eau pendant la tuberisation et la rotation culturale',
      'consulter le cahier des charges de certification pour tout amendement autorise' ],
    'sans objet en cours de conservation (gestion preventive au champ)').

traitement(fusariose_pomme_de_terre, conventionnel,
    [ 'retirer les tubercules pourris et les separer des lots sains',
      'nettoyer et assainir les surfaces et materiels de stockage',
      'ameliorer le sechage, la ventilation et la gestion des blessures',
      'consulter l index phytosanitaire ONSSA pour un traitement de conservation homologue si necessaire' ],
    'a lire sur l etiquette du produit choisi (delai de mise en marche)').
traitement(fusariose_pomme_de_terre, biologique,
    [ 'retirer les tubercules pourris et les separer des lots sains',
      'nettoyer et assainir les surfaces et materiels de stockage',
      'ameliorer le sechage, la ventilation et la gestion des blessures',
      'consulter le cahier des charges de certification pour un produit de desinfection autorise des locaux' ],
    'sans objet pour les mesures physiques (ou selon cahier des charges bio)').

% Valeur par defaut si aucun traitement n est saisi pour ce couple.
defaut_traitement(conventionnel,
    [ 'produit homologue ONSSA pour cet usage (consulter le catalogue des usages)',
      'alterner les modes d action' ],
    'a lire sur l etiquette du produit choisi').
defaut_traitement(biologique,
    [ 'mesures culturales, physiques et biologiques',
      'intrant autorise en agriculture biologique uniquement' ],
    'a lire sur l etiquette du produit et dans le cahier des charges bio').

traitement_ou_defaut(P, Mode, Mesures, Delai) :-
    (   traitement(P, Mode, Mesures0, Delai0)
    ->  Mesures = Mesures0, Delai = Delai0
    ;   defaut_traitement(Mode, Mesures, Delai)
    ).

precaution(conventionnel, 'porter gants, masque et combinaison de protection').
precaution(conventionnel, 'respecter la dose et le nombre maximal d applications de l etiquette').
precaution(conventionnel, 'respecter le delai avant recolte et le delai de reentree').
precaution(conventionnel, 'ne pas traiter par vent fort, pluie ou pleine floraison (abeilles)').
precaution(biologique, 'verifier l autorisation de l intrant aupres de l organisme de certification').
precaution(biologique, 'respecter les plafonds annuels d apports des intrants autorises').
precaution(biologique, 'noter chaque intervention dans le registre de l exploitation').
precaution(biologique, 'respecter les delais avant recolte de l etiquette').

traitements_manquants :-
    findall(P-M, ( probleme(P, _), mode_production(M),
                   \+ traitement(P, M, _, _) ), L),
    length(L, N),
    format('Couples (probleme-mode) sans traitement saisi : ~w~n', [N]),
    forall(member(X, L), format('  ~w~n', [X])).

afficher_traitement(P, Mode) :-
    traitement_ou_defaut(P, Mode, Mesures, Delai),
    nl, format('Plan de traitement (mode ~w) :~n', [Mode]),
    forall(member(M, Mesures), format('- ~w~n', [M])),
    format('Delai avant recolte : ~w~n', [Delai]),
    nl, writeln('Precautions d emploi :'),
    forall(precaution(Mode, Pr), format('- ~w~n', [Pr])).

% ---------------------------------------------------------------------
% A2 : observations complementaires (departager les hypotheses)
% ---------------------------------------------------------------------
observation_complementaire(mineuse_tomate, 'ouvrir une galerie a la loupe : chenille et crottes noires visibles').
observation_complementaire(mildiou_tomate, 'observer a la loupe le dessous des feuilles au matin humide : duvet blanc en bordure des taches').
observation_complementaire(pourriture_grise_tomate, 'chercher un duvet gris poudreux qui s envole au toucher, souvent sur fleurs fanees ou plaies').
observation_complementaire(chancre_bacterien_tomate, 'couper la tige en long : brunissement des vaisseaux ; envoyer un echantillon au laboratoire').
observation_complementaire(nematodes_galles_tomate, 'deraciner et laver les racines : les galles ne se detachent pas en frottant').
observation_complementaire(oidium_courgette, 'frotter le depot : poudre blanche qui s enleve au doigt, sur les deux faces').
observation_complementaire(fonte_semis_courgette, 'deterrer des plantules : base de tige brune et aqueuse ; verifier le drainage du substrat').
observation_complementaire(acariens_courgette, 'loupe x10 sous la feuille : points mobiles et toiles ; secouer la feuille sur papier blanc').
observation_complementaire(pucerons_courgette, 'loupe : colonies, peaux blanches (exuvies) et miellat collant').
observation_complementaire(mouches_mineuses_courgette, 'regarder la feuille a contre-jour : larve au bout de la galerie').
observation_complementaire(mildiou_concombre, 'loupe sous la feuille au matin : duvet gris-violace ; taches limitees par les nervures').
observation_complementaire(alternariose_concombre, 'loupe : anneaux concentriques dans les taches, surtout sur les feuilles agees').
observation_complementaire(pourriture_grise_concombre, 'chercher la moisissure grise sur fruits, tiges et plaies de taille').
observation_complementaire(aleurodes_concombre, 'secouer le feuillage : envol de petits insectes blancs ; poser des pieges jaunes').
observation_complementaire(nematodes_galles_concombre, 'deraciner et laver les racines : galles non detachables en frottant').
observation_complementaire(mildiou_pomme_de_terre, 'couper un tubercule : pourriture seche brun-rouille ; loupe sous les feuilles : sporulation').
observation_complementaire(alternariose_pomme_de_terre, 'loupe : anneaux concentriques, surtout sur les feuilles agees').
observation_complementaire(rhizoctone_pomme_de_terre, 'gratter les depots noirs sur le tubercule ; examiner les tiges souterraines').
observation_complementaire(gale_commune_pomme_de_terre, 'les lesions liegeuses sont superficielles ; verifier le pH du sol et l humidite pendant la tuberisation').
observation_complementaire(fusariose_pomme_de_terre, 'couper un tubercule stocke : cavites avec moisissure blanche ou rosatre').

cf_classes(Resultats, Reponses, Conditions, Liste) :-
    findall(CF-P,
        ( member(_-P, Resultats),
          calculer_cf_probleme(P, Reponses, Conditions, CF, _) ),
        Liste).

% Incertain : aucun resultat, meilleur CF < 0.6, ou ecart des 2 premiers < 0.15.
diagnostic_incertain([]).
diagnostic_incertain([CF-_|_]) :- CF < 0.6.
diagnostic_incertain([CF1-_, CF2-_|_]) :- CF1 - CF2 < 0.15.

% Reussit seulement si le diagnostic est incertain.
pistes_observations(Resultats, Reponses, Conditions, Pistes) :-
    cf_classes(Resultats, Reponses, Conditions, Liste),
    diagnostic_incertain(Liste),
    findall(Nom-Obs,
        ( nth0(I, Resultats, _-P), I < 3,
          nom_probleme(P, Nom),
          findall(O, observation_complementaire(P, O), Obs) ),
        Pistes).

afficher_pistes(Resultats, Reponses, Conditions) :-
    (   pistes_observations(Resultats, Reponses, Conditions, Pistes)
    ->  nl, writeln('DIAGNOSTIC INCERTAIN - observations complementaires :'),
        forall(member(Nom-Obs, Pistes),
            ( format('~n  ~a :~n', [Nom]),
              forall(member(O, Obs), format('   - ~w~n', [O])) )),
        nl,
        writeln('En cas de doute persistant : envoyez un echantillon a un laboratoire de phytopathologie.')
    ;   nl,
        writeln('Diagnostic assez net : confirmez-le tout de meme par une observation de terrain.')
    ).