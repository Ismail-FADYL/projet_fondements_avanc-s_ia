% =====================================================================
% Fichier : base_connaissances_KEMMISSA_Abdelghani_FADYL_Ismail.pl
% Projet  : Systeme expert de diagnostic phytosanitaire avec Prolog
% Module  : Fondements avances de l'intelligence artificielle
% Version : base corrigee pour 4 cultures et 20 problemes
%
% IMPORTANT : ce fichier est une base de faits. Il ne contient pas encore le
% moteur d'inference. Les traitements chimiques ne sont pas recommandes ici.
% Verifier les sources et les usages homologues au Maroc avant toute action.
% =====================================================================

:- encoding(utf8).

% ---------------------------------------------------------------------
% 1. CULTURES
% culture(CodeCulture, NomScientifique).
% categorie_culture(CodeCulture, Categorie).
% nom_culture(CodeCulture, NomAffichable).
% ---------------------------------------------------------------------

culture(tomate, solanum_lycopersicum).
culture(courgette, cucurbita_pepo).
culture(concombre, cucumis_sativus).
culture(pomme_de_terre, solanum_tuberosum).

nom_culture(tomate, 'Tomate').
nom_culture(courgette, 'Courgette').
nom_culture(concombre, 'Concombre').
nom_culture(pomme_de_terre, 'Pomme de terre').

categorie_culture(tomate, maraichage).
categorie_culture(courgette, maraichage).
categorie_culture(concombre, maraichage).
categorie_culture(pomme_de_terre, maraichage).

% ---------------------------------------------------------------------
% 2. TYPES DE PROBLEMES
% probleme(CodeProbleme, Type).
% nom_probleme(CodeProbleme, NomAffichable).
% ---------------------------------------------------------------------

probleme(mineuse_tomate, ravageur_insecte).
probleme(mildiou_tomate, maladie_oomycete).
probleme(pourriture_grise_tomate, maladie_fongique).
probleme(chancre_bacterien_tomate, maladie_bacterienne).
probleme(nematodes_galles_tomate, ravageur_du_sol).
probleme(oidium_courgette, maladie_fongique).
probleme(fonte_semis_courgette, complexe_maladies_du_sol).
probleme(acariens_courgette, ravageur).
probleme(pucerons_courgette, ravageur_insecte).
probleme(mouches_mineuses_courgette, ravageur_insecte).
probleme(mildiou_concombre, maladie_oomycete).
probleme(alternariose_concombre, maladie_fongique).
probleme(pourriture_grise_concombre, maladie_fongique).
probleme(aleurodes_concombre, ravageur_insecte).
probleme(nematodes_galles_concombre, ravageur_du_sol).
probleme(mildiou_pomme_de_terre, maladie_oomycete).
probleme(alternariose_pomme_de_terre, maladie_fongique).
probleme(rhizoctone_pomme_de_terre, maladie_fongique).
probleme(gale_commune_pomme_de_terre, maladie_bacterienne).
probleme(fusariose_pomme_de_terre, maladie_fongique).

nom_probleme(mineuse_tomate, 'Mineuse de la tomate').
nom_probleme(mildiou_tomate, 'Mildiou de la tomate').
nom_probleme(pourriture_grise_tomate, 'Pourriture grise de la tomate').
nom_probleme(chancre_bacterien_tomate, 'Chancre bacterien de la tomate').
nom_probleme(nematodes_galles_tomate, 'Nematodes a galles de la tomate').
nom_probleme(oidium_courgette, 'Oidium de la courgette').
nom_probleme(fonte_semis_courgette, 'Fonte des semis de la courgette').
nom_probleme(acariens_courgette, 'Acariens phytophages de la courgette').
nom_probleme(pucerons_courgette, 'Pucerons de la courgette').
nom_probleme(mouches_mineuses_courgette, 'Mouches mineuses de la courgette').
nom_probleme(mildiou_concombre, 'Mildiou du concombre').
nom_probleme(alternariose_concombre, 'Alternariose du concombre').
nom_probleme(pourriture_grise_concombre, 'Pourriture grise du concombre').
nom_probleme(aleurodes_concombre, 'Mouches blanches du concombre').
nom_probleme(nematodes_galles_concombre, 'Nematodes a galles du concombre').
nom_probleme(mildiou_pomme_de_terre, 'Mildiou de la pomme de terre').
nom_probleme(alternariose_pomme_de_terre, 'Alternariose de la pomme de terre').
nom_probleme(rhizoctone_pomme_de_terre, 'Rhizoctone brun de la pomme de terre').
nom_probleme(gale_commune_pomme_de_terre, 'Gale commune de la pomme de terre').
nom_probleme(fusariose_pomme_de_terre, 'Fusariose des tubercules de pomme de terre').

% ---------------------------------------------------------------------
% 3. CULTURE CONCERNEE PAR CHAQUE PROBLEME
% ---------------------------------------------------------------------

culture_concernee(mineuse_tomate, tomate).
culture_concernee(mildiou_tomate, tomate).
culture_concernee(pourriture_grise_tomate, tomate).
culture_concernee(chancre_bacterien_tomate, tomate).
culture_concernee(nematodes_galles_tomate, tomate).
culture_concernee(oidium_courgette, courgette).
culture_concernee(fonte_semis_courgette, courgette).
culture_concernee(acariens_courgette, courgette).
culture_concernee(pucerons_courgette, courgette).
culture_concernee(mouches_mineuses_courgette, courgette).
culture_concernee(mildiou_concombre, concombre).
culture_concernee(alternariose_concombre, concombre).
culture_concernee(pourriture_grise_concombre, concombre).
culture_concernee(aleurodes_concombre, concombre).
culture_concernee(nematodes_galles_concombre, concombre).
culture_concernee(mildiou_pomme_de_terre, pomme_de_terre).
culture_concernee(alternariose_pomme_de_terre, pomme_de_terre).
culture_concernee(rhizoctone_pomme_de_terre, pomme_de_terre).
culture_concernee(gale_commune_pomme_de_terre, pomme_de_terre).
culture_concernee(fusariose_pomme_de_terre, pomme_de_terre).

% ---------------------------------------------------------------------
% 4. AGENTS CAUSAUX
% ---------------------------------------------------------------------

agent_causal(mineuse_tomate, tuta_absoluta).
agent_causal(mildiou_tomate, phytophthora_infestans).
agent_causal(pourriture_grise_tomate, botrytis_cinerea).
agent_causal(chancre_bacterien_tomate, clavibacter_michiganensis).
agent_causal(nematodes_galles_tomate, meloidogyne_spp).
agent_causal(oidium_courgette, agent_oidium_non_identifie).
agent_causal(fonte_semis_courgette, agents_du_sol_multiples).
agent_causal(acariens_courgette, acariens_phytophages_non_identifies).
agent_causal(pucerons_courgette, aphididae).
agent_causal(mouches_mineuses_courgette, mouches_mineuses_non_identifiees).
agent_causal(mildiou_concombre, pseudoperonospora_cubensis).
agent_causal(alternariose_concombre, alternaria_cucumerina).
agent_causal(pourriture_grise_concombre, agent_pourriture_grise_a_confirmer).
agent_causal(aleurodes_concombre, aleyrodidae).
agent_causal(nematodes_galles_concombre, nematodes_non_identifies).
agent_causal(mildiou_pomme_de_terre, phytophthora_infestans).
agent_causal(alternariose_pomme_de_terre, alternaria_solani).
agent_causal(alternariose_pomme_de_terre, alternaria_alternata).
agent_causal(rhizoctone_pomme_de_terre, rhizoctonia_solani).
agent_causal(gale_commune_pomme_de_terre, streptomyces_spp).
agent_causal(fusariose_pomme_de_terre, fusarium_spp).

agent_causal_possible(oidium_courgette, podosphaera_xanthii).
agent_causal_possible(oidium_courgette, sphaerotheca_fuliginea).
agent_causal_possible(acariens_courgette, tetranychus_urticae).
agent_causal_possible(mouches_mineuses_courgette, liriomyza_spp).
agent_causal_possible(pourriture_grise_concombre, botrytis_cinerea).
agent_causal_possible(nematodes_galles_concombre, meloidogyne_spp).
agent_causal_possible(gale_commune_pomme_de_terre, streptomyces_scabiei).

synonyme_taxonomique(clavibacter_michiganensis,
                     clavibacter_michiganensis_subsp_michiganensis).

% ---------------------------------------------------------------------
% 5. ORGANES ATTEINTS
% ---------------------------------------------------------------------

organe_atteint(mineuse_tomate, feuilles).
organe_atteint(mineuse_tomate, fruits).
organe_atteint(mildiou_tomate, feuilles).
organe_atteint(mildiou_tomate, tiges).
organe_atteint(mildiou_tomate, fruits).
organe_atteint(pourriture_grise_tomate, tiges).
organe_atteint(pourriture_grise_tomate, feuilles).
organe_atteint(pourriture_grise_tomate, fleurs).
organe_atteint(pourriture_grise_tomate, fruits).
organe_atteint(chancre_bacterien_tomate, feuilles).
organe_atteint(chancre_bacterien_tomate, tiges).
organe_atteint(chancre_bacterien_tomate, fruits).
organe_atteint(nematodes_galles_tomate, racines).
organe_atteint(oidium_courgette, feuilles).
organe_atteint(oidium_courgette, petioles).
organe_atteint(fonte_semis_courgette, graines).
organe_atteint(fonte_semis_courgette, racines).
organe_atteint(fonte_semis_courgette, base_des_tiges_des_plantules).
organe_atteint(acariens_courgette, feuilles).
organe_atteint(pucerons_courgette, jeunes_pousses).
organe_atteint(pucerons_courgette, feuilles).
organe_atteint(mouches_mineuses_courgette, feuilles).
organe_atteint(mildiou_concombre, feuilles).
organe_atteint(alternariose_concombre, feuilles).
organe_atteint(pourriture_grise_concombre, fruits).
organe_atteint(pourriture_grise_concombre, tiges).
organe_atteint(pourriture_grise_concombre, tissus_sensibles).
organe_atteint(aleurodes_concombre, feuilles).
organe_atteint(nematodes_galles_concombre, racines).
organe_atteint(mildiou_pomme_de_terre, feuilles).
organe_atteint(mildiou_pomme_de_terre, tiges).
organe_atteint(mildiou_pomme_de_terre, tubercules).
organe_atteint(alternariose_pomme_de_terre, feuilles).
organe_atteint(rhizoctone_pomme_de_terre, tubercules).
organe_atteint(rhizoctone_pomme_de_terre, tiges_souterraines).
organe_atteint(rhizoctone_pomme_de_terre, racines).
organe_atteint(gale_commune_pomme_de_terre, tubercules).
organe_atteint(fusariose_pomme_de_terre, tubercules).

% ---------------------------------------------------------------------
% 6. SIGNES D'ORIENTATION
% ---------------------------------------------------------------------

signe_orientation(mineuse_tomate, galeries_dans_les_feuilles).
signe_orientation(mineuse_tomate, degats_internes_sur_les_fruits).
signe_orientation(mineuse_tomate, larves_parfois_visibles).
signe_orientation(mildiou_tomate, taches_irregulieres_brunatres).
signe_orientation(mildiou_tomate, aspect_huileux).
signe_orientation(mildiou_tomate, progression_rapide_possible).
signe_orientation(pourriture_grise_tomate, lesions_brunatres).
signe_orientation(pourriture_grise_tomate, tissus_qui_pourrissent).
signe_orientation(pourriture_grise_tomate, duvet_grisatre_possible).
signe_orientation(chancre_bacterien_tomate, fletrissement_parfois_unilateral).
signe_orientation(chancre_bacterien_tomate, lesions_sur_les_tiges).
signe_orientation(chancre_bacterien_tomate, petites_taches_sur_les_fruits).
signe_orientation(chancre_bacterien_tomate, centre_brun_sur_les_taches).
signe_orientation(nematodes_galles_tomate, galles_racinaires).
signe_orientation(nematodes_galles_tomate, croissance_ralentie).
signe_orientation(nematodes_galles_tomate, jaunissement).
signe_orientation(nematodes_galles_tomate, fletrissement_si_atteinte_importante).
signe_orientation(oidium_courgette, depots_blancs_poudreux).
signe_orientation(oidium_courgette, jaunissement).
signe_orientation(oidium_courgette, dessechement_si_atteinte_progresse).
signe_orientation(fonte_semis_courgette, graines_qui_pourrissent).
signe_orientation(fonte_semis_courgette, base_de_tige_brunie_et_aqueuse).
signe_orientation(fonte_semis_courgette, plantules_qui_s_affaissent_pres_du_sol).
signe_orientation(acariens_courgette, petites_ponctuations_jaunatres).
signe_orientation(acariens_courgette, feuillage_pale).
signe_orientation(acariens_courgette, fines_toiles_possibles).
signe_orientation(pucerons_courgette, colonies_de_petits_insectes).
signe_orientation(pucerons_courgette, enroulement_des_feuilles).
signe_orientation(pucerons_courgette, miellat_collant_possible).
signe_orientation(mouches_mineuses_courgette, galeries_sinueuses_blanchatres).
signe_orientation(mouches_mineuses_courgette, larves_visibles_dans_les_galeries).
signe_orientation(mildiou_concombre, taches_jaune_pale_angulaires).
signe_orientation(mildiou_concombre, taches_limitees_par_les_nervures).
signe_orientation(mildiou_concombre, duvet_grisatre_a_violace_possible_sous_les_feuilles).
signe_orientation(alternariose_concombre, taches_circulaires_jaunatres_a_brunes).
signe_orientation(alternariose_concombre, taches_pouvant_s_agrandir).
signe_orientation(alternariose_concombre, anneaux_concentriques_possibles).
signe_orientation(pourriture_grise_concombre, lesions_aqueuses).
signe_orientation(pourriture_grise_concombre, pourriture_molle).
signe_orientation(pourriture_grise_concombre, moisissure_grise_possible).
signe_orientation(aleurodes_concombre, petits_insectes_blancs_sous_les_feuilles).
signe_orientation(aleurodes_concombre, envol_quand_on_secoue_le_feuillage).
signe_orientation(aleurodes_concombre, miellat_possible).
signe_orientation(aleurodes_concombre, fumagine_possible).
signe_orientation(nematodes_galles_concombre, galles_ou_renflements_racinaires).
signe_orientation(nematodes_galles_concombre, croissance_inegale).
signe_orientation(nematodes_galles_concombre, jaunissement).
signe_orientation(nematodes_galles_concombre, fletrissement).
signe_orientation(mildiou_pomme_de_terre, taches_irregulieres_brunatres_a_olivatres).
signe_orientation(mildiou_pomme_de_terre, sporulation_blanchatre_possible).
signe_orientation(mildiou_pomme_de_terre, pourriture_des_tubercules).
signe_orientation(alternariose_pomme_de_terre, taches_brunes_circulaires).
signe_orientation(alternariose_pomme_de_terre, anneaux_concentriques).
signe_orientation(rhizoctone_pomme_de_terre, depots_noirs_durs_sur_tubercules).
signe_orientation(rhizoctone_pomme_de_terre, levee_retardee).
signe_orientation(rhizoctone_pomme_de_terre, lesions_sur_tiges_souterraines).
signe_orientation(gale_commune_pomme_de_terre, lesions_brunes_rugueuses_et_liegeuses).
signe_orientation(gale_commune_pomme_de_terre, lesions_parfois_surelevees).
signe_orientation(gale_commune_pomme_de_terre, lesions_parfois_enfoncees).
signe_orientation(fusariose_pomme_de_terre, lesions_sombres_enfoncees).
signe_orientation(fusariose_pomme_de_terre, tissus_secs).
signe_orientation(fusariose_pomme_de_terre, cavites).
signe_orientation(fusariose_pomme_de_terre, moisissure_blanche_ou_rosatre_possible).

% ---------------------------------------------------------------------
% 7. QUESTIONS DISCRIMINANTES ET LIEN VERS LES SIGNES
% ---------------------------------------------------------------------

question_discriminante(mineuse_tomate, mineuse_galeries_feuilles).
question_discriminante(mineuse_tomate, mineuse_degats_internes_fruits).
question_discriminante(mildiou_tomate, mildiou_taches_brunatres).
question_discriminante(mildiou_tomate, mildiou_aspect_huileux).
question_discriminante(pourriture_grise_tomate, pourriture_grise_moisissure).
question_discriminante(pourriture_grise_tomate, pourriture_grise_tissus_pourris).
question_discriminante(pourriture_grise_tomate, pourriture_grise_lesions_brunatres).
question_discriminante(chancre_bacterien_tomate, chancre_fletrissement_unilateral).
question_discriminante(chancre_bacterien_tomate, chancre_taches_fruits_centre_brun).
question_discriminante(chancre_bacterien_tomate, chancre_lesions_tiges).
question_discriminante(nematodes_galles_tomate, nematodes_galles_racines).
question_discriminante(nematodes_galles_tomate, nematodes_croissance_jaunissement).
question_discriminante(oidium_courgette, oidium_poudre_blanche).
question_discriminante(oidium_courgette, oidium_jaunissement).
question_discriminante(fonte_semis_courgette, fonte_plantules_affaissees).
question_discriminante(fonte_semis_courgette, fonte_base_tige_brunie).
question_discriminante(acariens_courgette, acariens_ponctuations_jaunes).
question_discriminante(acariens_courgette, acariens_fines_toiles).
question_discriminante(pucerons_courgette, pucerons_colonies).
question_discriminante(pucerons_courgette, pucerons_feuilles_enroulees).
question_discriminante(mouches_mineuses_courgette, mineuses_galeries_sinueuses).
question_discriminante(mouches_mineuses_courgette, mineuses_larves_visibles).
question_discriminante(mildiou_concombre, mildiou_concombre_taches_angulaires).
question_discriminante(mildiou_concombre, mildiou_concombre_duvet).
question_discriminante(alternariose_concombre, alternariose_taches_circulaires).
question_discriminante(alternariose_concombre, alternariose_anneaux).
question_discriminante(pourriture_grise_concombre, pourriture_grise_concombre_moisissure).
question_discriminante(pourriture_grise_concombre, pourriture_grise_concombre_lesions_aqueuses).
question_discriminante(aleurodes_concombre, aleurodes_petits_insectes_blancs).
question_discriminante(aleurodes_concombre, aleurodes_envol).
question_discriminante(nematodes_galles_concombre, nematodes_concombre_galles).
question_discriminante(nematodes_galles_concombre, nematodes_concombre_croissance_inegale).
question_discriminante(mildiou_pomme_de_terre, mildiou_pdt_taches).
question_discriminante(mildiou_pomme_de_terre, mildiou_pdt_sporulation).
question_discriminante(mildiou_pomme_de_terre, mildiou_pdt_tubercules).
question_discriminante(alternariose_pomme_de_terre, alternariose_pdt_taches_circulaires).
question_discriminante(alternariose_pomme_de_terre, alternariose_pdt_anneaux).
question_discriminante(rhizoctone_pomme_de_terre, rhizoctone_depots_noirs).
question_discriminante(rhizoctone_pomme_de_terre, rhizoctone_levee_retardee).
question_discriminante(rhizoctone_pomme_de_terre, rhizoctone_lesions_tiges_souterraines).
question_discriminante(gale_commune_pomme_de_terre, gale_lesions_rugueuses).
question_discriminante(gale_commune_pomme_de_terre, gale_lesions_surelevees).
question_discriminante(fusariose_pomme_de_terre, fusariose_lesions_sombres).
question_discriminante(fusariose_pomme_de_terre, fusariose_tissus_secs).
question_discriminante(mineuse_tomate, mineuse_larves_visibles).
question_discriminante(mildiou_tomate, mildiou_progression_rapide).
question_discriminante(nematodes_galles_tomate, nematodes_fletrissement).
question_discriminante(oidium_courgette, oidium_dessechement).
question_discriminante(fonte_semis_courgette, fonte_graines_pourrissent).
question_discriminante(acariens_courgette, acariens_feuillage_pale).
question_discriminante(pucerons_courgette, pucerons_miellat).
question_discriminante(alternariose_concombre, alternariose_taches_s_agrandissent).
question_discriminante(pourriture_grise_concombre, pourriture_grise_concombre_tissus_mous).
question_discriminante(aleurodes_concombre, aleurodes_miellat).
question_discriminante(aleurodes_concombre, aleurodes_fumagine).
question_discriminante(nematodes_galles_concombre, nematodes_concombre_jaunissement).
question_discriminante(nematodes_galles_concombre, nematodes_concombre_fletrissement).
question_discriminante(gale_commune_pomme_de_terre, gale_lesions_enfoncees).
question_discriminante(fusariose_pomme_de_terre, fusariose_cavites).
question_discriminante(fusariose_pomme_de_terre, fusariose_moisissure).

texte_question(mineuse_galeries_feuilles, 'Observe-t-on des galeries a l interieur des feuilles ?').
texte_question(mineuse_degats_internes_fruits, 'Observe-t-on des degats internes dans les fruits ?').
texte_question(mildiou_taches_brunatres, 'Les feuilles presentent-elles des taches irregulieres brunatres ?').
texte_question(mildiou_aspect_huileux, 'Les taches ont-elles un aspect huileux ?').
texte_question(pourriture_grise_moisissure, 'Un duvet grisatre est-il visible sur les tissus atteints ?').
texte_question(pourriture_grise_tissus_pourris, 'Les tissus atteints sont-ils en train de pourrir ?').
texte_question(pourriture_grise_lesions_brunatres, 'Observe-t-on des lesions brunatres sur les tissus atteints ?').
texte_question(chancre_fletrissement_unilateral, 'Le fletrissement semble-t-il commencer d un seul cote ?').
texte_question(chancre_taches_fruits_centre_brun, 'Les fruits portent-ils de petites taches avec un centre brun ?').
texte_question(chancre_lesions_tiges, 'Observe-t-on des lesions sur les tiges ?').
texte_question(nematodes_galles_racines, 'Les racines presentent-elles des galles ou des renflements ?').
texte_question(nematodes_croissance_jaunissement, 'La croissance est-elle ralentie et les feuilles jaunissent-elles ?').
texte_question(oidium_poudre_blanche, 'Observe-t-on un depot blanc poudreux sur les feuilles ?').
texte_question(oidium_jaunissement, 'Les feuilles jaunissent-elles ?').
texte_question(fonte_plantules_affaissees, 'Les jeunes plantules s affaissent-elles pres du sol ?').
texte_question(fonte_base_tige_brunie, 'La base des tiges est-elle brunie et aqueuse ?').
texte_question(acariens_ponctuations_jaunes, 'Les feuilles presentent-elles de petites ponctuations jaunatres ?').
texte_question(acariens_fines_toiles, 'Observe-t-on de fines toiles sous les feuilles ?').
texte_question(pucerons_colonies, 'De petits insectes sont-ils regroupes sur les jeunes pousses ?').
texte_question(pucerons_feuilles_enroulees, 'Les feuilles sont-elles enroulees ou deformees ?').
texte_question(mineuses_galeries_sinueuses, 'Les feuilles presentent-elles des galeries blanches sinueuses ?').
texte_question(mineuses_larves_visibles, 'Observe-t-on des larves dans les galeries ?').
texte_question(mildiou_concombre_taches_angulaires, 'Les taches sont-elles jaunes, angulaires et limitees par les nervures ?').
texte_question(mildiou_concombre_duvet, 'Observe-t-on un duvet grisatre ou violace sous les feuilles ?').
texte_question(alternariose_taches_circulaires, 'Les feuilles presentent-elles des taches circulaires jaunatres ou brunes ?').
texte_question(alternariose_anneaux, 'Les taches presentent-elles des anneaux concentriques ?').
texte_question(pourriture_grise_concombre_moisissure, 'Une moisissure grise est-elle visible sur une zone qui pourrit ?').
texte_question(pourriture_grise_concombre_lesions_aqueuses, 'Les tissus atteints presentent-ils des lesions aqueuses ?').
texte_question(aleurodes_petits_insectes_blancs, 'Observe-t-on de petits insectes blancs sous les feuilles ?').
texte_question(aleurodes_envol, 'De petits insectes blancs s envolent-ils quand on secoue le feuillage ?').
texte_question(nematodes_concombre_galles, 'Les racines presentent-elles des galles ou des renflements ?').
texte_question(nematodes_concombre_croissance_inegale, 'La croissance des plants est-elle inegale ?').
texte_question(mildiou_pdt_taches, 'Les feuilles presentent-elles des taches irregulieres brunes a olivatres ?').
texte_question(mildiou_pdt_sporulation, 'Un duvet blanchatre est-il visible sous les feuilles par temps humide ?').
texte_question(mildiou_pdt_tubercules, 'Les tubercules presentent-ils une pourriture brunatre ?').
texte_question(alternariose_pdt_taches_circulaires, 'Les feuilles presentent-elles des taches brunes circulaires ?').
texte_question(alternariose_pdt_anneaux, 'Les taches presentent-elles des anneaux concentriques ?').
texte_question(rhizoctone_depots_noirs, 'Les tubercules portent-ils des depots noirs durs ?').
texte_question(rhizoctone_levee_retardee, 'La levee des plants a-t-elle ete retardee ?').
texte_question(rhizoctone_lesions_tiges_souterraines, 'Les tiges souterraines presentent-elles des lesions ?').
texte_question(gale_lesions_rugueuses, 'La peau des tubercules presente-t-elle des lesions brunes rugueuses et liegeuses ?').
texte_question(gale_lesions_surelevees, 'Certaines lesions sont-elles surelevees ?').
texte_question(fusariose_lesions_sombres, 'Les tubercules presentent-ils des lesions sombres et enfoncees ?').
texte_question(fusariose_tissus_secs, 'Les tissus du tubercule sont-ils secs et pourris ?').
texte_question(mineuse_larves_visibles, 'Voit-on des larves (petites chenilles) dans les galeries ou les fruits ?').
texte_question(mildiou_progression_rapide, 'Les taches s etendent-elles rapidement en quelques jours ?').
texte_question(nematodes_fletrissement, 'Les plantes se fletrissent-elles lorsque l attaque est importante ?').
texte_question(oidium_dessechement, 'Les feuilles se dessechent-elles lorsque l attaque progresse ?').
texte_question(fonte_graines_pourrissent, 'Des graines pourrissent-elles dans le sol avant de lever ?').
texte_question(acariens_feuillage_pale, 'Le feuillage est-il pale ou decolore ?').
texte_question(pucerons_miellat, 'Les feuilles sont-elles collantes (miellat) ?').
texte_question(alternariose_taches_s_agrandissent, 'Les taches s agrandissent-elles avec le temps ?').
texte_question(pourriture_grise_concombre_tissus_mous, 'Les tissus atteints sont-ils mous et pourris ?').
texte_question(aleurodes_miellat, 'Les feuilles ou les fruits sont-ils couverts d un miellat collant ?').
texte_question(aleurodes_fumagine, 'Observe-t-on un depot noiratre (fumagine) sur les feuilles ?').
texte_question(nematodes_concombre_jaunissement, 'Les feuilles jaunissent-elles ?').
texte_question(nematodes_concombre_fletrissement, 'Observe-t-on un fletrissement des plantes ?').
texte_question(gale_lesions_enfoncees, 'Certaines lesions sont-elles enfoncees dans le tubercule ?').
texte_question(fusariose_cavites, 'Observe-t-on des cavites a l interieur des tubercules ?').
texte_question(fusariose_moisissure, 'Voit-on une moisissure blanche ou rosatre sur les tubercules atteints ?').

question_signes(mineuse_galeries_feuilles, [galeries_dans_les_feuilles]).
question_signes(mineuse_degats_internes_fruits, [degats_internes_sur_les_fruits]).
question_signes(mildiou_taches_brunatres, [taches_irregulieres_brunatres]).
question_signes(mildiou_aspect_huileux, [aspect_huileux]).
question_signes(pourriture_grise_moisissure, [duvet_grisatre_possible]).
question_signes(pourriture_grise_tissus_pourris, [tissus_qui_pourrissent]).
question_signes(pourriture_grise_lesions_brunatres, [lesions_brunatres]).
question_signes(chancre_fletrissement_unilateral, [fletrissement_parfois_unilateral]).
question_signes(chancre_taches_fruits_centre_brun, [petites_taches_sur_les_fruits, centre_brun_sur_les_taches]).
question_signes(chancre_lesions_tiges, [lesions_sur_les_tiges]).
question_signes(nematodes_galles_racines, [galles_racinaires]).
question_signes(nematodes_croissance_jaunissement, [croissance_ralentie, jaunissement]).
question_signes(oidium_poudre_blanche, [depots_blancs_poudreux]).
question_signes(oidium_jaunissement, [jaunissement]).
question_signes(fonte_plantules_affaissees, [plantules_qui_s_affaissent_pres_du_sol]).
question_signes(fonte_base_tige_brunie, [base_de_tige_brunie_et_aqueuse]).
question_signes(acariens_ponctuations_jaunes, [petites_ponctuations_jaunatres]).
question_signes(acariens_fines_toiles, [fines_toiles_possibles]).
question_signes(pucerons_colonies, [colonies_de_petits_insectes]).
question_signes(pucerons_feuilles_enroulees, [enroulement_des_feuilles]).
question_signes(mineuses_galeries_sinueuses, [galeries_sinueuses_blanchatres]).
question_signes(mineuses_larves_visibles, [larves_visibles_dans_les_galeries]).
question_signes(mildiou_concombre_taches_angulaires, [taches_jaune_pale_angulaires, taches_limitees_par_les_nervures]).
question_signes(mildiou_concombre_duvet, [duvet_grisatre_a_violace_possible_sous_les_feuilles]).
question_signes(alternariose_taches_circulaires, [taches_circulaires_jaunatres_a_brunes]).
question_signes(alternariose_anneaux, [anneaux_concentriques_possibles]).
question_signes(pourriture_grise_concombre_moisissure, [moisissure_grise_possible]).
question_signes(pourriture_grise_concombre_lesions_aqueuses, [lesions_aqueuses]).
question_signes(aleurodes_petits_insectes_blancs, [petits_insectes_blancs_sous_les_feuilles]).
question_signes(aleurodes_envol, [envol_quand_on_secoue_le_feuillage]).
question_signes(nematodes_concombre_galles, [galles_ou_renflements_racinaires]).
question_signes(nematodes_concombre_croissance_inegale, [croissance_inegale]).
question_signes(mildiou_pdt_taches, [taches_irregulieres_brunatres_a_olivatres]).
question_signes(mildiou_pdt_sporulation, [sporulation_blanchatre_possible]).
question_signes(mildiou_pdt_tubercules, [pourriture_des_tubercules]).
question_signes(alternariose_pdt_taches_circulaires, [taches_brunes_circulaires]).
question_signes(alternariose_pdt_anneaux, [anneaux_concentriques]).
question_signes(rhizoctone_depots_noirs, [depots_noirs_durs_sur_tubercules]).
question_signes(rhizoctone_levee_retardee, [levee_retardee]).
question_signes(rhizoctone_lesions_tiges_souterraines, [lesions_sur_tiges_souterraines]).
question_signes(gale_lesions_rugueuses, [lesions_brunes_rugueuses_et_liegeuses]).
question_signes(gale_lesions_surelevees, [lesions_parfois_surelevees]).
question_signes(fusariose_lesions_sombres, [lesions_sombres_enfoncees]).
question_signes(fusariose_tissus_secs, [tissus_secs]).
question_signes(mineuse_larves_visibles, [larves_parfois_visibles]).
question_signes(mildiou_progression_rapide, [progression_rapide_possible]).
question_signes(nematodes_fletrissement, [fletrissement_si_atteinte_importante]).
question_signes(oidium_dessechement, [dessechement_si_atteinte_progresse]).
question_signes(fonte_graines_pourrissent, [graines_qui_pourrissent]).
question_signes(acariens_feuillage_pale, [feuillage_pale]).
question_signes(pucerons_miellat, [miellat_collant_possible]).
question_signes(alternariose_taches_s_agrandissent, [taches_pouvant_s_agrandir]).
question_signes(pourriture_grise_concombre_tissus_mous, [pourriture_molle]).
question_signes(aleurodes_miellat, [miellat_possible]).
question_signes(aleurodes_fumagine, [fumagine_possible]).
question_signes(nematodes_concombre_jaunissement, [jaunissement]).
question_signes(nematodes_concombre_fletrissement, [fletrissement]).
question_signes(gale_lesions_enfoncees, [lesions_parfois_enfoncees]).
question_signes(fusariose_cavites, [cavites]).
question_signes(fusariose_moisissure, [moisissure_blanche_ou_rosatre_possible]).

% ---------------------------------------------------------------------
% 8. CONDITIONS ENVIRONNEMENTALES FAVORABLES
% ---------------------------------------------------------------------

condition_favorable(mineuse_tomate, temperature_superieure_au_seuil_minimal_de_developpement_de_tuta_absoluta).
condition_favorable(mildiou_tomate, humidite_elevee).
condition_favorable(mildiou_tomate, feuillage_mouille_durablement).
condition_favorable(mildiou_tomate, temperatures_fraiches_a_moderees).
condition_favorable(pourriture_grise_tomate, humidite_elevee).
condition_favorable(pourriture_grise_tomate, temperatures_fraiches_a_moderees).
condition_favorable(pourriture_grise_tomate, feuillage_mouille_durablement).
condition_favorable(chancre_bacterien_tomate, temperatures_chaudes).
condition_favorable(chancre_bacterien_tomate, humidite_elevee).
condition_favorable(nematodes_galles_tomate, temperature_du_sol_superieure_a_environ_18_c).
condition_favorable(nematodes_galles_tomate, humidite_du_sol_suffisante_pour_eclosion_des_juveniles).
condition_favorable(oidium_courgette, temperatures_moderees_a_chaudes).
condition_favorable(oidium_courgette, humidite_relative_moderee_a_elevee).
condition_favorable(oidium_courgette, feuillage_dense_et_faible_lumiere).
condition_favorable(fonte_semis_courgette, substrat_trop_humide).
condition_favorable(fonte_semis_courgette, temperatures_fraiches_du_sol).
condition_favorable(fonte_semis_courgette, croissance_lente_des_plantules).
condition_favorable(acariens_courgette, temps_chaud_et_sec).
condition_favorable(pucerons_courgette, abondance_de_jeunes_pousses_tendres).
condition_favorable(mouches_mineuses_courgette, temperatures_chaudes_accelerent_le_developpement_des_mouches_mineuses).
condition_favorable(mildiou_concombre, humidite_elevee).
condition_favorable(mildiou_concombre, feuillage_mouille_durablement).
condition_favorable(mildiou_concombre, temperatures_fraiches_a_moderees).
condition_favorable(alternariose_concombre, humidite_elevee).
condition_favorable(alternariose_concombre, feuillage_mouille_durablement).
condition_favorable(alternariose_concombre, temperatures_chaudes).
condition_favorable(pourriture_grise_concombre, humidite_elevee).
condition_favorable(pourriture_grise_concombre, temperatures_fraiches_a_moderees).
condition_favorable(pourriture_grise_concombre, humidite_libre_ou_condensation_prolongee).
condition_favorable(aleurodes_concombre, temps_chaud_favorable_aux_aleurodes).
condition_favorable(nematodes_galles_concombre, temperature_du_sol_superieure_a_environ_18_c).
condition_favorable(nematodes_galles_concombre, humidite_du_sol_suffisante_pour_eclosion_des_juveniles).
condition_favorable(mildiou_pomme_de_terre, humidite_elevee).
condition_favorable(mildiou_pomme_de_terre, feuillage_mouille_durablement).
condition_favorable(mildiou_pomme_de_terre, temperatures_fraiches_a_moderees).
condition_favorable(alternariose_pomme_de_terre, alternance_de_periodes_humides_et_seches).
condition_favorable(alternariose_pomme_de_terre, temps_chaud_et_humide).
condition_favorable(rhizoctone_pomme_de_terre, sol_froid_et_humide_au_moment_de_la_levee).
condition_favorable(gale_commune_pomme_de_terre, sol_sec_pendant_la_tuberisation).
condition_favorable(gale_commune_pomme_de_terre, sol_neutre_ou_alcalin).
condition_favorable(fusariose_pomme_de_terre, temperature_de_stockage_elevee_accelerant_la_pourriture_seche).

texte_condition(abondance_de_jeunes_pousses_tendres, 'Abondance de jeunes pousses tendres.').
texte_condition(alternance_de_periodes_humides_et_seches, 'Alternance de periodes humides et seches.').
texte_condition(croissance_lente_des_plantules, 'Croissance lente des plantules.').
texte_condition(feuillage_dense_et_faible_lumiere, 'Feuillage dense et faible luminosite.').
texte_condition(feuillage_mouille_durablement, 'Feuillage restant humide longtemps.').
texte_condition(humidite_du_sol_suffisante_pour_eclosion_des_juveniles, 'Humidite du sol suffisante pour l eclosion des juveniles.').
texte_condition(humidite_elevee, 'Humidite elevee.').
texte_condition(humidite_libre_ou_condensation_prolongee, 'Presence d eau libre ou condensation prolongee.').
texte_condition(humidite_relative_moderee_a_elevee, 'Humidite relative moderee a elevee.').
texte_condition(sol_froid_et_humide_au_moment_de_la_levee, 'Sol froid et humide au moment de la levee.').
texte_condition(sol_neutre_ou_alcalin, 'Sol neutre ou alcalin.').
texte_condition(sol_sec_pendant_la_tuberisation, 'Sol sec pendant la tuberisation.').
texte_condition(substrat_trop_humide, 'Substrat trop humide.').
texte_condition(temperature_de_stockage_elevee_accelerant_la_pourriture_seche, 'Temperature de stockage elevee accelerant la pourriture seche.').
texte_condition(temperature_du_sol_superieure_a_environ_18_c, 'Temperature du sol superieure a environ 18 degres C.').
texte_condition(temperature_superieure_au_seuil_minimal_de_developpement_de_tuta_absoluta, 'Temperature suffisante pour le developpement de Tuta absoluta.').
texte_condition(temperatures_chaudes, 'Temperatures chaudes.').
texte_condition(temperatures_chaudes_accelerent_le_developpement_des_mouches_mineuses, 'Temperatures chaudes accelerant le developpement des mouches mineuses.').
texte_condition(temperatures_fraiches_a_moderees, 'Temperatures fraiches a moderees.').
texte_condition(temperatures_fraiches_du_sol, 'Temperatures fraiches du sol.').
texte_condition(temperatures_moderees_a_chaudes, 'Temperatures moderees a chaudes.').
texte_condition(temps_chaud_et_humide, 'Temps chaud et humide.').
texte_condition(temps_chaud_et_sec, 'Temps chaud et sec.').
texte_condition(temps_chaud_favorable_aux_aleurodes, 'Temps chaud favorable aux aleurodes.').

% ---------------------------------------------------------------------
% 9. FACTEURS DE RISQUE
% ---------------------------------------------------------------------

facteur_risque(mineuse_tomate, presence_de_plantes_hotes_infestees).
facteur_risque(pourriture_grise_tomate, blessures_ou_tissus_morts).
facteur_risque(chancre_bacterien_tomate, semences_ou_plants_contamines).
facteur_risque(chancre_bacterien_tomate, circulation_d_eau_ou_d_outils_contamines).
facteur_risque(nematodes_galles_tomate, sol_contamine_par_des_nematodes).
facteur_risque(nematodes_galles_tomate, cultures_sensibles_repetees).
facteur_risque(oidium_courgette, presence_de_plantes_deja_infectees).
facteur_risque(acariens_courgette, diminution_des_ennemis_naturels).
facteur_risque(acariens_courgette, plantes_affaiblies_par_stress_hydrique).
facteur_risque(pucerons_courgette, presence_de_plantes_hotes_infestees).
facteur_risque(pucerons_courgette, faible_activite_des_auxiliaires_naturels).
facteur_risque(mouches_mineuses_courgette, presence_de_plantes_hotes_infestees).
facteur_risque(mouches_mineuses_courgette, perturbation_des_auxiliaires_naturels).
facteur_risque(alternariose_concombre, debris_vegetaux_infectes_dans_la_parcelle).
facteur_risque(pourriture_grise_concombre, presence_de_tissus_blesses_ou_morts).
facteur_risque(aleurodes_concombre, presence_de_plantes_hotes_infestees).
facteur_risque(nematodes_galles_concombre, sol_contamine_par_des_nematodes).
facteur_risque(nematodes_galles_concombre, cultures_sensibles_repetees).
facteur_risque(alternariose_pomme_de_terre, plantes_affaiblies_ou_senescentes).
facteur_risque(alternariose_pomme_de_terre, debris_vegetaux_infectes).
facteur_risque(rhizoctone_pomme_de_terre, plants_ou_tubercules_contamines).
facteur_risque(rhizoctone_pomme_de_terre, levee_lente_et_conditions_de_croissance_defavorables).
facteur_risque(gale_commune_pomme_de_terre, presence_de_streptomyces_dans_le_sol).
facteur_risque(gale_commune_pomme_de_terre, variete_sensible_et_sol_favorable_a_la_maladie).
facteur_risque(fusariose_pomme_de_terre, blessures_sur_les_tubercules).
facteur_risque(fusariose_pomme_de_terre, tubercules_contamines_ou_mal_seches_avant_stockage).
facteur_risque(mildiou_pomme_de_terre, tubercules_contamines_ou_sources_d_inoculum).

% ---------------------------------------------------------------------
% 10. FACTEURS LIES A LA GESTION DE LA CULTURE
% ---------------------------------------------------------------------

facteur_gestion(mineuse_tomate, absence_de_surveillance_et_de_piegeage).
facteur_gestion(pourriture_grise_tomate, mauvaise_aeration_du_feuillage).
facteur_gestion(chancre_bacterien_tomate, blessures_lors_des_operations_culturales).
facteur_gestion(oidium_courgette, feuillage_dense_et_mauvaise_circulation_d_air).
facteur_gestion(fonte_semis_courgette, drainage_insuffisant).
facteur_gestion(fonte_semis_courgette, semis_denses_et_mauvaise_aeration).
facteur_gestion(mouches_mineuses_courgette, maintien_de_feuilles_minees_dans_la_parcelle).
facteur_gestion(pourriture_grise_concombre, mauvaise_aeration_de_la_culture).
facteur_gestion(aleurodes_concombre, absence_de_surveillance_reguliere).
facteur_gestion(fusariose_pomme_de_terre, stockage_mal_ventile).

% ---------------------------------------------------------------------
% 11. STATUT DE PREUVE ET NOTES
% ---------------------------------------------------------------------

statut_preuve(mineuse_tomate, presence_documentee_au_maroc_par_onssa_et_inra).
statut_preuve(mildiou_tomate, association_agronomique_documentee_a_reverifier_dans_la_fiche_locale).
statut_preuve(pourriture_grise_tomate, documentee_par_publication_marocaine_inra).
statut_preuve(chancre_bacterien_tomate, presence_signalee_au_maroc_par_eppo_distribution_restreinte).
statut_preuve(nematodes_galles_tomate, genre_documente_au_maroc_espece_a_confirmer).
statut_preuve(oidium_courgette, documente_sur_cucurbitacees_marocaines_agent_a_harmoniser).
statut_preuve(fonte_semis_courgette, categorie_onssa_agent_causal_non_identifie).
statut_preuve(acariens_courgette, categorie_onssa_espece_non_identifiee).
statut_preuve(pucerons_courgette, categorie_onssa_famille_non_identifiee).
statut_preuve(mouches_mineuses_courgette, categorie_onssa_genre_a_confirmer).
statut_preuve(mildiou_concombre, categorie_onssa_agent_scientifique_documente_par_eppo_presence_locale_specifique_non_confirmee).
statut_preuve(alternariose_concombre, categorie_onssa_agent_documente_par_eppo_presence_locale_specifique_non_confirmee).
statut_preuve(pourriture_grise_concombre, categorie_onssa_agent_causal_a_confirmer_localement).
statut_preuve(aleurodes_concombre, categorie_onssa_famille_non_identifiee).
statut_preuve(nematodes_galles_concombre, categorie_onssa_genre_a_confirmer).
statut_preuve(mildiou_pomme_de_terre, documente_par_inra_onssa_et_eppo).
statut_preuve(alternariose_pomme_de_terre, documente_par_onssa_et_eppo_agents_distincts).
statut_preuve(rhizoctone_pomme_de_terre, documente_par_inra_onssa_et_eppo).
statut_preuve(gale_commune_pomme_de_terre, categorie_documentee_agent_precis_a_confirmer).
statut_preuve(fusariose_pomme_de_terre, categorie_documentee_agent_precis_a_confirmer).

note_preuve(mineuse_tomate, 'La fiche INRA et les ressources ONSSA documentent Tuta absoluta et les galeries sur feuilles et fruits.').
note_preuve(mildiou_tomate, 'Le mildiou et Phytophthora infestans sont des associations agronomiques reconnues; conserver une source locale precise dans le rapport.').
note_preuve(pourriture_grise_tomate, 'Une publication marocaine decrit Botrytis cinerea sur feuilles de tomate.').
note_preuve(chancre_bacterien_tomate, 'EPPO indique une presence au Maroc a distribution restreinte; cela ne prouve pas une presence dans toutes les regions.').
note_preuve(nematodes_galles_tomate, 'L INRA documente les nematodes a galles sur cultures maraicheres au Maroc; l espece precise depend du diagnostic.').
note_preuve(oidium_courgette, 'L INRA a etudie des echantillons de cucurbitacees au Maroc; verifier la nomenclature entre les noms historiques et actuels.').
note_preuve(fonte_semis_courgette, 'La fonte des semis est un complexe pouvant avoir plusieurs agents; ne pas attribuer une espece unique sans preuve.').
note_preuve(acariens_courgette, 'La categorie acariens est documentee; Tetranychus urticae reste un agent possible et non confirme pour chaque cas.').
note_preuve(pucerons_courgette, 'Aphididae est une famille; aucune espece precise n est declaree ici.').
note_preuve(mouches_mineuses_courgette, 'La categorie mouches mineuses est retenue; Liriomyza spp. reste une hypothese taxonomique a confirmer localement.').
note_preuve(mildiou_concombre, 'Pseudoperonospora cubensis est l agent reconnu du mildiou des cucurbitacees; verifier les preuves locales specifiques avant d affirmer une occurrence regionale.').
note_preuve(alternariose_concombre, 'Alternaria cucumerina est associee aux taches alternariennes du concombre dans EPPO; la presence locale specifique doit etre documentee separement.').
note_preuve(pourriture_grise_concombre, 'Le probleme est liste pour la culture; Botrytis cinerea est un agent plausible dont l association locale doit etre documentee.').
note_preuve(aleurodes_concombre, 'Aleyrodidae est une famille de mouches blanches; l espece n est pas identifiee.').
note_preuve(nematodes_galles_concombre, 'Les nematodes sont listes pour la culture; Meloidogyne spp. est une possibilite a confirmer.').
note_preuve(mildiou_pomme_de_terre, 'Phytophthora infestans est l agent reconnu du mildiou de la pomme de terre et est traite dans les sources de reference.').
note_preuve(alternariose_pomme_de_terre, 'Alternaria solani et Alternaria alternata sont enregistrees separement; l organe tubercule n est pas retenu faute de source specifique suffisante.').
note_preuve(rhizoctone_pomme_de_terre, 'Rhizoctonia solani est un agent reconnu du rhizoctone brun de la pomme de terre.').
note_preuve(gale_commune_pomme_de_terre, 'Streptomyces spp. est conserve comme groupe; Streptomyces scabiei est un agent possible a confirmer dans la reference locale.').
note_preuve(fusariose_pomme_de_terre, 'Fusarium spp. est conserve au niveau du genre car l espece responsable n est pas identifiee dans cette base.').

% ---------------------------------------------------------------------
% 12. RECOMMANDATIONS PREVENTIVES
% ---------------------------------------------------------------------

recommandation_preventive(mineuse_tomate, surveiller_regulierement_feuilles_et_fruits).
recommandation_preventive(mineuse_tomate, utiliser_des_pieges_a_pheromones_pour_le_suivi).
recommandation_preventive(mineuse_tomate, eliminer_les_residus_de_culture_et_les_plantes_hotes_infestees).

recommandation_preventive(mildiou_tomate, assurer_une_bonne_aeration_et_eviter_l_exces_de_densite).
recommandation_preventive(mildiou_tomate, eviter_de_mouiller_le_feuillage_lors_de_l_irrigation).
recommandation_preventive(mildiou_tomate, surveiller_la_culture_apres_des_periodes_fraiches_et_humides).

recommandation_preventive(pourriture_grise_tomate, maintenir_une_aeration_suffisante_du_feuillage).
recommandation_preventive(pourriture_grise_tomate, limiter_les_blessures_lors_des_travaux_culturaux).
recommandation_preventive(pourriture_grise_tomate, retirer_regulierement_les_tissus_morts_ou_abimes).

recommandation_preventive(chancre_bacterien_tomate, utiliser_des_semences_et_des_plantules_saines).
recommandation_preventive(chancre_bacterien_tomate, desinfecter_les_outils_entre_les_plantes_ou_lots).
recommandation_preventive(chancre_bacterien_tomate, eviter_de_travailler_sur_les_plantes_mouillees).

recommandation_preventive(nematodes_galles_tomate, pratiquer_une_rotation_avec_des_cultures_non_hotes_adaptees).
recommandation_preventive(nematodes_galles_tomate, utiliser_des_plantules_saines_et_inspecter_les_racines).
recommandation_preventive(nematodes_galles_tomate, nettoyer_le_materiel_pouvant_transporter_du_sol_contamine).

recommandation_preventive(oidium_courgette, choisir_si_possible_des_varietes_tolerantes).
recommandation_preventive(oidium_courgette, espacer_les_plants_pour_favoriser_la_circulation_de_l_air).
recommandation_preventive(oidium_courgette, surveiller_les_premieres_taches_blanches_sur_les_feuilles).

recommandation_preventive(fonte_semis_courgette, utiliser_un_substrat_propre_et_des_contenants_assainis).
recommandation_preventive(fonte_semis_courgette, eviter_les_arrosages_excessifs_et_assurer_le_drainage).
recommandation_preventive(fonte_semis_courgette, utiliser_des_semences_saines_et_eviter_les_semis_trop_denses).

recommandation_preventive(acariens_courgette, surveiller_le_dessous_des_feuilles).
recommandation_preventive(acariens_courgette, limiter_le_stress_hydrique_des_plantes).
recommandation_preventive(acariens_courgette, preserver_les_acariens_predateurs_et_autres_auxiliaires).

recommandation_preventive(pucerons_courgette, inspecter_regulierement_les_jeunes_pousses).
recommandation_preventive(pucerons_courgette, preserver_les_coccinelles_et_autres_auxiliaires).
recommandation_preventive(pucerons_courgette, eliminer_les_plantes_hotes_infestees_si_necessaire).

recommandation_preventive(mouches_mineuses_courgette, surveiller_les_galeries_dans_les_feuilles).
recommandation_preventive(mouches_mineuses_courgette, eliminer_les_feuilles_fortement_minees_si_approprie).
recommandation_preventive(mouches_mineuses_courgette, preserver_les_parasitoides_naturels_et_eviter_les_traitements_inutiles).

recommandation_preventive(mildiou_concombre, eviter_l_irrigation_qui_mouille_durablement_le_feuillage).
recommandation_preventive(mildiou_concombre, assurer_une_bonne_aeration_de_la_culture).
recommandation_preventive(mildiou_concombre, surveiller_les_taches_angulaires_apres_des_periodes_humides).

recommandation_preventive(alternariose_concombre, eliminer_les_debris_vegetaux_infectes).
recommandation_preventive(alternariose_concombre, pratiquer_une_rotation_avec_des_cultures_non_hotes).
recommandation_preventive(alternariose_concombre, eviter_les_mouillages_prolonges_du_feuillage).

recommandation_preventive(pourriture_grise_concombre, eviter_les_blessures_sur_les_tiges_et_les_fruits).
recommandation_preventive(pourriture_grise_concombre, retirer_les_tissus_morts_et_les_fruits_abimes).
recommandation_preventive(pourriture_grise_concombre, ameliorer_la_ventilation_et_gerer_l_humidite).

recommandation_preventive(aleurodes_concombre, inspecter_le_dessous_des_feuilles_et_les_jeunes_pousses).
recommandation_preventive(aleurodes_concombre, utiliser_des_pieges_jaunes_pour_le_suivi_des_populations).
recommandation_preventive(aleurodes_concombre, preserver_les_auxiliaires_et_limiter_les_traitements_non_selectifs).

recommandation_preventive(nematodes_galles_concombre, utiliser_des_plantules_saines).
recommandation_preventive(nematodes_galles_concombre, pratiquer_une_rotation_avec_des_especes_non_hotes_adaptees).
recommandation_preventive(nematodes_galles_concombre, nettoyer_le_materiel_et_eviter_le_deplacement_de_sol_contamine).

recommandation_preventive(mildiou_pomme_de_terre, utiliser_des_plants_sains_et_eviter_les_tubercules_contamines).
recommandation_preventive(mildiou_pomme_de_terre, surveiller_la_culture_pendant_les_periodes_humides).
recommandation_preventive(mildiou_pomme_de_terre, detruire_les_sources_d_inoculum_selon_les_pratiques_locales).

recommandation_preventive(alternariose_pomme_de_terre, utiliser_des_tubercules_de_semence_sains).
recommandation_preventive(alternariose_pomme_de_terre, pratiquer_une_rotation_et_gerer_les_debris_infectes).
recommandation_preventive(alternariose_pomme_de_terre, maintenir_une_croissance_equilibree_et_eviter_le_stress_des_plantes).

recommandation_preventive(rhizoctone_pomme_de_terre, utiliser_des_tubercules_de_semence_sains).
recommandation_preventive(rhizoctone_pomme_de_terre, planter_dans_un_sol_bien_draine_et_des_conditions_favorables_a_la_levee).
recommandation_preventive(rhizoctone_pomme_de_terre, choisir_du_materiel_de_plantation_certifie_si_disponible).

recommandation_preventive(gale_commune_pomme_de_terre, choisir_des_varietes_moins_sensibles_si_disponibles).
recommandation_preventive(gale_commune_pomme_de_terre, maintenir_une_humidite_du_sol_adaptee_pendant_la_tuberisation).
recommandation_preventive(gale_commune_pomme_de_terre, pratiquer_une_rotation_et_eviter_les_apports_excessifs_de_chaux).

recommandation_preventive(fusariose_pomme_de_terre, limiter_les_blessures_lors_de_la_recolte_et_du_tri).
recommandation_preventive(fusariose_pomme_de_terre, laisser_secher_et_cicatriser_les_tubercules_avant_le_stockage).
recommandation_preventive(fusariose_pomme_de_terre, nettoyer_le_local_et_stocker_des_tubercules_sains_dans_un_lieu_adapte).

% ---------------------------------------------------------------------
% 13. RECOMMANDATIONS CORRECTIVES
% ---------------------------------------------------------------------

recommandation_corrective(mineuse_tomate, retirer_et_detruire_les_parties_fortement_attaquees).
recommandation_corrective(mineuse_tomate, utiliser_des_pieges_a_pheromones_pour_suivre_les_vols).
recommandation_corrective(mineuse_tomate, demander_un_conseil_technique_avant_tout_traitement_cible).

recommandation_corrective(mildiou_tomate, retirer_les_parties_tres_atteintes_si_cela_est_faisable).
recommandation_corrective(mildiou_tomate, reduire_l_humectation_du_feuillage_et_ameliorer_l_aeration).
recommandation_corrective(mildiou_tomate, faire_confirmer_le_diagnostic_et_evaluer_rapidement_le_risque).

recommandation_corrective(pourriture_grise_tomate, retirer_les_tissus_et_fruits_pourris).
recommandation_corrective(pourriture_grise_tomate, nettoyer_les_outils_et_eviter_de_blesser_les_plantes).
recommandation_corrective(pourriture_grise_tomate, reduire_l_humidite_et_ameliorer_la_ventilation).

recommandation_corrective(chancre_bacterien_tomate, isoler_les_plantes_suspectes_et_limiter_leur_manipulation).
recommandation_corrective(chancre_bacterien_tomate, retirer_les_plantes_confirmees_selon_les_conseils_phytosanitaires).
recommandation_corrective(chancre_bacterien_tomate, desinfecter_les_outils_et_ne_pas_reutiliser_les_debris_contamines).

recommandation_corrective(nematodes_galles_tomate, examiner_les_racines_pour_confirmer_la_presence_de_galles).
recommandation_corrective(nematodes_galles_tomate, retirer_les_racines_tres_atteintes_et_eviter_de_disseminer_le_sol).
recommandation_corrective(nematodes_galles_tomate, adapter_la_rotation_et_consulter_un_specialiste_pour_la_gestion_du_sol).

recommandation_corrective(oidium_courgette, retirer_les_feuilles_tres_atteintes_si_la_culture_le_permet).
recommandation_corrective(oidium_courgette, ameliorer_l_aeration_et_eviter_les_exces_d_engrais_azote).
recommandation_corrective(oidium_courgette, confirmer_le_diagnostic_et_evaluer_la_necessite_d_une_intervention).

recommandation_corrective(fonte_semis_courgette, retirer_les_plantules_effondrees_et_le_substrat_contamine).
recommandation_corrective(fonte_semis_courgette, reduire_l_arrosage_excessif_et_corriger_le_drainage).
recommandation_corrective(fonte_semis_courgette, nettoyer_les_contenants_et_resemer_dans_un_substrat_sain_si_necessaire).

recommandation_corrective(acariens_courgette, examiner_le_dessous_des_feuilles_pour_confirmer_les_acariens).
recommandation_corrective(acariens_courgette, eliminer_les_feuilles_tres_atteintes_si_approprie).
recommandation_corrective(acariens_courgette, preserver_les_acariens_predateurs_et_privilegier_une_intervention_selective).

recommandation_corrective(pucerons_courgette, retirer_les_pousses_fortement_colonisees_si_approprie).
recommandation_corrective(pucerons_courgette, surveiller_les_colonies_et_la_presence_d_auxiliaires).
recommandation_corrective(pucerons_courgette, privilegier_une_methode_de_lutte_selective_adaptee_a_la_culture).

recommandation_corrective(mouches_mineuses_courgette, retirer_les_feuilles_tres_minees_si_approprie).
recommandation_corrective(mouches_mineuses_courgette, verifier_la_presence_de_larves_dans_les_galeries).
recommandation_corrective(mouches_mineuses_courgette, preserver_les_parasitoides_et_eviter_les_traitements_non_justifies).

recommandation_corrective(mildiou_concombre, retirer_les_feuilles_tres_atteintes_si_cela_est_faisable).
recommandation_corrective(mildiou_concombre, limiter_l_humectation_du_feuillage_et_ameliorer_l_aeration).
recommandation_corrective(mildiou_concombre, faire_confirmer_la_maladie_et_evaluer_rapidement_son_extension).

recommandation_corrective(alternariose_concombre, retirer_les_feuilles_tres_atteintes).
recommandation_corrective(alternariose_concombre, eliminer_les_debris_infectes_et_desinfecter_les_outils).
recommandation_corrective(alternariose_concombre, corriger_les_conditions_d_humidite_et_surveillance_de_la_culture).

recommandation_corrective(pourriture_grise_concombre, retirer_les_fruits_et_tissus_pourris).
recommandation_corrective(pourriture_grise_concombre, assainir_les_outils_et_eviter_les_blessures_supplementaires).
recommandation_corrective(pourriture_grise_concombre, ameliorer_la_ventilation_et_reduire_l_humidite_persistante).

recommandation_corrective(aleurodes_concombre, verifier_les_feuilles_et_estimer_l_importance_de_l_infestation).
recommandation_corrective(aleurodes_concombre, retirer_les_feuilles_tres_colonisees_si_approprie).
recommandation_corrective(aleurodes_concombre, privilegier_les_methodes_selectives_et_preserver_les_auxiliaires).

recommandation_corrective(nematodes_galles_concombre, verifier_les_racines_et_confirmer_les_galles).
recommandation_corrective(nematodes_galles_concombre, retirer_les_residus_racinaires_atteints_et_eviter_le_deplacement_de_sol).
recommandation_corrective(nematodes_galles_concombre, adapter_la_rotation_et_demander_un_conseil_pour_la_gestion_du_sol).

recommandation_corrective(mildiou_pomme_de_terre, retirer_les_parties_aeriennes_tres_atteintes_selon_la_situation).
recommandation_corrective(mildiou_pomme_de_terre, inspecter_les_tubercules_et_ecarter_ceux_qui_presentent_des_symptomes).
recommandation_corrective(mildiou_pomme_de_terre, demander_rapidement_un_avis_technique_en_cas_de_progression_rapide).

recommandation_corrective(alternariose_pomme_de_terre, retirer_les_residus_vegetaux_infectes).
recommandation_corrective(alternariose_pomme_de_terre, verifier_les_symptomes_foliaires_et_suivre_leur_evolution).
recommandation_corrective(alternariose_pomme_de_terre, evaluer_le_stress_des_plantes_et_corriger_la_gestion_de_la_culture).

recommandation_corrective(rhizoctone_pomme_de_terre, trier_les_tubercules_et_ecarter_ceux_qui_sont_fortement_atteints).
recommandation_corrective(rhizoctone_pomme_de_terre, verifier_les_plants_et_les_tiges_souterraines_pour_evaluer_les_degats).
recommandation_corrective(rhizoctone_pomme_de_terre, ameliorer_les_conditions_de_levee_et_prevoir_du_materiel_sain_pour_la_prochaine_culture).

recommandation_corrective(gale_commune_pomme_de_terre, trier_les_tubercules_et_evaluer_les_degats_commerciaux).
recommandation_corrective(gale_commune_pomme_de_terre, eviter_de_conserver_les_tubercules_tres_atteints_comme_semences).
recommandation_corrective(gale_commune_pomme_de_terre, ajuster_la_gestion_de_l_eau_et_la_rotation_pour_les_cultures_suivantes).

recommandation_corrective(fusariose_pomme_de_terre, retirer_les_tubercules_pourris_et_les_separer_des_lots_sains).
recommandation_corrective(fusariose_pomme_de_terre, nettoyer_et_assainir_les_surfaces_et_materiels_de_stockage).
recommandation_corrective(fusariose_pomme_de_terre, ameliorer_le_sechage_la_ventilation_et_la_gestion_des_blessures).

% ---------------------------------------------------------------------
% 14. SOURCES DOCUMENTAIRES
% ---------------------------------------------------------------------

source_documentaire(onssa_catalogue_2015, onssa_maroc,
    'Catalogue des usages agricoles au Maroc (2015)',
    'https://www.onssa.gov.ma/wp-content/uploads/2021/11/catalogue-des-usages-agricoles-au-maroc-du-04062015.pdf').
source_documentaire(inra_fiche_tomate, inra_maroc,
    'Fiche technique tomate',
    'https://www.inra.org.ma/sites/default/files/publications/fichetechniques/tomate.pdf').
source_documentaire(onssa_fiche_tuta, onssa_maroc,
    'Fiche de la mineuse de la tomate Tuta absoluta',
    'https://www.onssa.gov.ma/sante-vegetale-dsa/fiches-sur-les-organismes-nuisibles/mineuse-de-la-tomate-tuta-absoluta/').
source_documentaire(onssa_guide_tuta, onssa_maroc,
    'Guide pratique de gestion de Tuta absoluta',
    'https://www.onssa.gov.ma/wp-content/uploads/2021/11/guide_pratique_gestion_de_la_tomate.pdf').
source_documentaire(inra_etude_botrytis_tomate, inra_maroc,
    'Etude de la receptivite des feuilles de tomate a Botrytis cinerea',
    'https://www.inra.org.ma/fr/content/etude-de-la-r%C3%A9ceptivit%C3%A9-des-feuilles-de-tomate-%C3%A0-botrytis-cinerea-agent-causal-de-la').
source_documentaire(inra_nematodes_maraichers, inra_maroc,
    'Les nematodes a galles associes aux cultures maraicheres au Maroc',
    'https://www.inra.org.ma/index.php/fr/content/les-nematodes-galles-associes-aux-cultures-maraicheres-au-maroc').
source_documentaire(inra_oidium_cucurbitacees, inra_maroc,
    'Identification des champignons responsables des oidiums des cucurbitacees au Maroc',
    'https://www.inra.org.ma/fr/content/identification-powdery-mildew-fungus-moroccan-cucurbitaceous-plants').
source_documentaire(inra_pomme_de_terre, inra_maroc,
    'Les ennemis de la culture de la pomme de terre au Maroc',
    'https://www.inra.org.ma/sites/default/files/publications/ouvrages/ennemiepomter0115.pdf').
source_documentaire(eppo_clavibacter_distribution, eppo,
    'Clavibacter michiganensis - distribution mondiale',
    'https://gd.eppo.int/taxon/CORBMI/distribution').
source_documentaire(eppo_phytophthora_infestans, eppo,
    'Phytophthora infestans - taxonomie et plantes hotes',
    'https://gd.eppo.int/taxon/PHYTIN').
source_documentaire(eppo_podosphaera_xanthii, eppo,
    'Podosphaera xanthii - taxonomie',
    'https://gd.eppo.int/taxon/PODOXA').
source_documentaire(eppo_pseudoperonospora_cubensis, eppo,
    'Pseudoperonospora cubensis - taxonomie',
    'https://gd.eppo.int/taxon/PSPECU').
source_documentaire(eppo_alternaria_cucumerina, eppo,
    'Alternaria cucumerina - taxonomie et noms communs',
    'https://gd.eppo.int/taxon/ALTECU').
source_documentaire(eppo_alternaria_solani, eppo,
    'Alternaria solani - taxonomie et documents associes',
    'https://gd.eppo.int/taxon/ALTESO').
source_documentaire(eppo_rhizoctonia_solani, eppo,
    'Rhizoctonia solani - taxonomie',
    'https://gd.eppo.int/taxon/RHIZSO').
source_documentaire(eppo_streptomyces_scabiei, eppo,
    'Streptomyces scabiei - taxonomie et gale commune',
    'https://gd.eppo.int/taxon/STRESC').
source_documentaire(eppo_fusarium_sp, eppo,
    'Fusarium sp. - taxonomie',
    'https://gd.eppo.int/taxon/FUSASP').
source_documentaire(uc_ipm_chancre_tomate, uc_ipm,
    'Bacterial canker of tomato',
    'https://ipm.ucanr.edu/agriculture/tomato/bacterial-canker/').
source_documentaire(uc_ipm_cucurbitacees, uc_ipm,
    'Cucurbits Pest Management Guidelines',
    'https://ipm.ucanr.edu/agriculture/cucurbits/').
source_documentaire(uc_ipm_cucurbitacees_pdf, uc_ipm,
    'Integrated Pest Management Guidelines for Cucurbits',
    'https://ipm.ucanr.edu/pdf/pmg/pmgcucurbits.pdf').
source_documentaire(uc_ipm_leafminers, uc_ipm,
    'Leafminers on cucurbits',
    'https://ipm.ucanr.edu/agriculture/cucurbits/leafminers/').
source_documentaire(uc_ipm_spider_mites, uc_ipm,
    'Spider mites on cucurbits',
    'https://ipm.ucanr.edu/agriculture/cucurbits/spider-mites/').
source_documentaire(uc_ipm_aphids, uc_ipm,
    'Melon aphid on cucurbits',
    'https://ipm.ucanr.edu/agriculture/cucurbits/melon-aphid/').
source_documentaire(uc_ipm_cucumber, uc_ipm,
    'Cucumber pest and disease information',
    'https://ipm.ucanr.edu/home-and-landscape/cucumber/').
source_documentaire(uc_ipm_powdery_mildew_vegetables, uc_ipm,
    'Powdery mildew on vegetables',
    'https://ipm.ucanr.edu/home-and-landscape/powdery-mildew-on-vegetables/').
source_documentaire(texas_am_gray_mold, texas_am,
    'Gray mold of cucurbit fruits',
    'https://aggie-horticulture.tamu.edu/vegetable/problem-solvers/cucurbit-problem-solver/cucurbit-fruit-disorders/gray-mold/').
source_documentaire(uc_ipm_common_scab, uc_ipm,
    'Common scab of potato',
    'https://ipm.ucanr.edu/home-and-landscape/common-scab-of-potato/').
source_documentaire(uc_ipm_potato_tuber_damage, uc_ipm,
    'Potato tuber damage identification',
    'https://ipm.ucanr.edu/PMG/C607/m607hptubdmg.html').
source_documentaire(ephytia_tuta_biologie, inrae_ephytia,
    'Biologie de Tuta absoluta et influence de la temperature',
    'https://ephytia.inrae.fr/fr/C/20062/Biocontrol-Biologie').
source_documentaire(umn_mildiou_tomate_pomme_de_terre, university_minnesota,
    'Late blight of tomato and potato',
    'https://extension.umn.edu/agriculture/specialty-crops/vegetable-farming/disease-management/late-blight').
source_documentaire(umn_pourriture_grise_tomate, university_minnesota,
    'Gray mold of tomatoes',
    'https://extension.umn.edu/agriculture/specialty-crops/vegetable-farming/disease-management/gray-mold-of-tomatoes').
source_documentaire(umn_chancre_bacterien_tomate, university_minnesota,
    'Bacterial canker of tomato',
    'https://extension.umn.edu/agriculture/specialty-crops/vegetable-farming/disease-management/bacterial-canker-of-tomato').
source_documentaire(uc_ipm_nematodes_tomate, uc_ipm,
    'Root-knot nematodes in tomato',
    'https://ipm.ucanr.edu/agriculture/tomato/root-knot-nematodes/').
source_documentaire(umass_nematodes_galles, university_massachusetts_extension,
    'Root-knot nematode: soil temperature and life cycle',
    'https://www.umass.edu/agriculture-food-environment/es/vegetable/fact-sheets/root-knot-nematode').
source_documentaire(nc_state_oidium_cucurbitacees, nc_state_extension,
    'Cucurbit powdery mildew: favorable environmental conditions',
    'https://content.ces.ncsu.edu/cucurbit-powdery-mildew').
source_documentaire(umn_fonte_semis, university_minnesota,
    'How to prevent seedling damping-off',
    'https://extension.umn.edu/garden-and-home/yard-and-garden/gardening-in-minnesota/yard-and-garden-problems/how-to-prevent-seedling-damping-off').
source_documentaire(uc_ipm_fonte_semis_cucurbitacees, uc_ipm,
    'Root rots and damping-off of cucurbits',
    'https://ipm.ucanr.edu/agriculture/cucurbits/root-rots-damping-off/').
source_documentaire(umd_maladies_concombre, university_maryland_extension,
    'Key to common problems of cucumbers',
    'https://extension.umd.edu/resource/key-common-problems-cucumbers').
source_documentaire(maine_alternariose_cucurbitacees, university_maine_extension,
    'Alternaria leaf blight of cucurbits',
    'https://extension.umaine.edu/ipm/ipddl/publications/5086e/').
source_documentaire(uc_ipm_aleurodes, uc_ipm,
    'Whiteflies: biology and factors associated with outbreaks',
    'https://ipm.ucanr.edu/home-and-landscape/whiteflies/').
source_documentaire(uc_ipm_nematodes_cucurbitacees, uc_ipm,
    'Nematodes in cucurbits',
    'https://ipm.ucanr.edu/agriculture/cucurbits/nematodes/').
source_documentaire(agriculture_canada_pomme_de_terre, agriculture_and_agri_food_canada,
    'Crop profile for potato in Canada, 2023',
    'https://agriculture.canada.ca/en/science/agriculture-and-agri-food-research-centres/pest-management-centre/pesticide-risk-reduction-pest-management-centre/crop-profiles/crop-profile-potato-canada-2023').
source_documentaire(umn_diagnostic_tubercules_pomme_de_terre, university_minnesota,
    'Potato tuber spots: diagnostic guide',
    'https://apps.extension.umn.edu/garden/diagnose/plant/vegetable/potato/tuberspots.html').
source_documentaire(cornell_rhizoctone_pomme_de_terre, cornell_university,
    'Rhizoctonia canker and black scurf of potato',
    'https://www.vegetables.cornell.edu/pest-management/disease-factsheets/rhizoctonia-canker-and-black-scurf-of-potato/').
source_documentaire(cornell_fusariose_seche_pomme_de_terre, cornell_university,
    'Fusarium dry rot of potato',
    'https://www.vegetables.cornell.edu/pest-management/disease-factsheets/fusarium-dry-rot-of-potato/').
source_documentaire(malta_courgette_ipm_guidelines, government_of_malta,
    'Marrows Integrated Pest Management Guidelines (2024)',
    'https://ruralaffairs.gov.mt/wp-content/uploads/2025/01/courgette-ipm-guidelines-EN.pdf').
source_documentaire(onssa_index_phytosanitaire, onssa_maroc,
    'Index phytosanitaire officiel',
    'https://eservice.onssa.gov.ma/IndPesticide.aspx').
source_documentaire(onssa_reglementation_ppp, onssa_maroc,
    'Reglementation des produits phytopharmaceutiques',
    'https://www.onssa.gov.ma/intrants-chimiques/produits-phytopharmaceutiques-ppp/').

source_probleme(mineuse_tomate, onssa_fiche_tuta).
source_probleme(mineuse_tomate, onssa_guide_tuta).
source_probleme(mineuse_tomate, inra_fiche_tomate).
source_probleme(mildiou_tomate, inra_fiche_tomate).
source_probleme(mildiou_tomate, onssa_catalogue_2015).
source_probleme(mildiou_tomate, eppo_phytophthora_infestans).
source_probleme(pourriture_grise_tomate, inra_etude_botrytis_tomate).
source_probleme(pourriture_grise_tomate, inra_fiche_tomate).
source_probleme(chancre_bacterien_tomate, eppo_clavibacter_distribution).
source_probleme(chancre_bacterien_tomate, uc_ipm_chancre_tomate).
source_probleme(chancre_bacterien_tomate, onssa_catalogue_2015).
source_probleme(nematodes_galles_tomate, inra_nematodes_maraichers).
source_probleme(nematodes_galles_tomate, onssa_catalogue_2015).
source_probleme(oidium_courgette, inra_oidium_cucurbitacees).
source_probleme(oidium_courgette, onssa_catalogue_2015).
source_probleme(oidium_courgette, eppo_podosphaera_xanthii).
source_probleme(oidium_courgette, uc_ipm_powdery_mildew_vegetables).
source_probleme(fonte_semis_courgette, onssa_catalogue_2015).
source_probleme(fonte_semis_courgette, uc_ipm_cucurbitacees_pdf).
source_probleme(acariens_courgette, onssa_catalogue_2015).
source_probleme(acariens_courgette, uc_ipm_spider_mites).
source_probleme(pucerons_courgette, onssa_catalogue_2015).
source_probleme(pucerons_courgette, uc_ipm_aphids).
source_probleme(mouches_mineuses_courgette, onssa_catalogue_2015).
source_probleme(mouches_mineuses_courgette, uc_ipm_leafminers).
source_probleme(mildiou_concombre, onssa_catalogue_2015).
source_probleme(mildiou_concombre, eppo_pseudoperonospora_cubensis).
source_probleme(alternariose_concombre, onssa_catalogue_2015).
source_probleme(alternariose_concombre, eppo_alternaria_cucumerina).
source_probleme(pourriture_grise_concombre, onssa_catalogue_2015).
source_probleme(pourriture_grise_concombre, texas_am_gray_mold).
source_probleme(aleurodes_concombre, onssa_catalogue_2015).
source_probleme(aleurodes_concombre, uc_ipm_cucumber).
source_probleme(aleurodes_concombre, uc_ipm_cucurbitacees).
source_probleme(nematodes_galles_concombre, onssa_catalogue_2015).
source_probleme(nematodes_galles_concombre, inra_nematodes_maraichers).
source_probleme(mildiou_pomme_de_terre, onssa_catalogue_2015).
source_probleme(mildiou_pomme_de_terre, inra_pomme_de_terre).
source_probleme(mildiou_pomme_de_terre, eppo_phytophthora_infestans).
source_probleme(alternariose_pomme_de_terre, onssa_catalogue_2015).
source_probleme(alternariose_pomme_de_terre, inra_pomme_de_terre).
source_probleme(alternariose_pomme_de_terre, eppo_alternaria_solani).
source_probleme(rhizoctone_pomme_de_terre, onssa_catalogue_2015).
source_probleme(rhizoctone_pomme_de_terre, inra_pomme_de_terre).
source_probleme(rhizoctone_pomme_de_terre, eppo_rhizoctonia_solani).
source_probleme(gale_commune_pomme_de_terre, onssa_catalogue_2015).
source_probleme(gale_commune_pomme_de_terre, inra_pomme_de_terre).
source_probleme(gale_commune_pomme_de_terre, eppo_streptomyces_scabiei).
source_probleme(fusariose_pomme_de_terre, onssa_catalogue_2015).
source_probleme(fusariose_pomme_de_terre, inra_pomme_de_terre).
source_probleme(fusariose_pomme_de_terre, eppo_fusarium_sp).

source_conseil(mineuse_tomate, onssa_guide_tuta).
source_conseil(mildiou_tomate, inra_fiche_tomate).
source_conseil(pourriture_grise_tomate, inra_fiche_tomate).
source_conseil(chancre_bacterien_tomate, uc_ipm_chancre_tomate).
source_conseil(nematodes_galles_tomate, inra_nematodes_maraichers).
source_conseil(oidium_courgette, inra_oidium_cucurbitacees).
source_conseil(oidium_courgette, uc_ipm_powdery_mildew_vegetables).
source_conseil(fonte_semis_courgette, uc_ipm_cucurbitacees_pdf).
source_conseil(acariens_courgette, uc_ipm_spider_mites).
source_conseil(pucerons_courgette, uc_ipm_aphids).
source_conseil(mouches_mineuses_courgette, uc_ipm_leafminers).
source_conseil(mildiou_concombre, uc_ipm_cucurbitacees_pdf).
source_conseil(alternariose_concombre, uc_ipm_cucurbitacees).
source_conseil(pourriture_grise_concombre, texas_am_gray_mold).
source_conseil(aleurodes_concombre, uc_ipm_cucurbitacees).
source_conseil(nematodes_galles_concombre, inra_nematodes_maraichers).
source_conseil(mildiou_pomme_de_terre, inra_pomme_de_terre).
source_conseil(alternariose_pomme_de_terre, inra_pomme_de_terre).
source_conseil(rhizoctone_pomme_de_terre, inra_pomme_de_terre).
source_conseil(gale_commune_pomme_de_terre, uc_ipm_common_scab).
source_conseil(fusariose_pomme_de_terre, uc_ipm_potato_tuber_damage).

source_pertinente(produits_phytosanitaires_homologues_au_maroc, onssa_index_phytosanitaire).
source_pertinente(reglementation_des_produits_phytopharmaceutiques, onssa_reglementation_ppp).
source_pertinente(oidium_courgette, uc_ipm_powdery_mildew_vegetables).

source_condition_favorable(mineuse_tomate, temperature_superieure_au_seuil_minimal_de_developpement_de_tuta_absoluta, ephytia_tuta_biologie).
source_condition_favorable(mildiou_tomate, humidite_elevee, umn_mildiou_tomate_pomme_de_terre).
source_condition_favorable(mildiou_tomate, feuillage_mouille_durablement, umn_mildiou_tomate_pomme_de_terre).
source_condition_favorable(mildiou_tomate, temperatures_fraiches_a_moderees, umn_mildiou_tomate_pomme_de_terre).
source_condition_favorable(pourriture_grise_tomate, humidite_elevee, umn_pourriture_grise_tomate).
source_condition_favorable(pourriture_grise_tomate, temperatures_fraiches_a_moderees, umn_pourriture_grise_tomate).
source_condition_favorable(pourriture_grise_tomate, feuillage_mouille_durablement, umn_pourriture_grise_tomate).
source_condition_favorable(chancre_bacterien_tomate, temperatures_chaudes, umn_chancre_bacterien_tomate).
source_condition_favorable(chancre_bacterien_tomate, humidite_elevee, umn_chancre_bacterien_tomate).
source_condition_favorable(nematodes_galles_tomate, temperature_du_sol_superieure_a_environ_18_c, umass_nematodes_galles).
source_condition_favorable(nematodes_galles_tomate, humidite_du_sol_suffisante_pour_eclosion_des_juveniles, uc_ipm_nematodes_cucurbitacees).
source_condition_favorable(oidium_courgette, temperatures_moderees_a_chaudes, nc_state_oidium_cucurbitacees).
source_condition_favorable(oidium_courgette, humidite_relative_moderee_a_elevee, nc_state_oidium_cucurbitacees).
source_condition_favorable(oidium_courgette, feuillage_dense_et_faible_lumiere, nc_state_oidium_cucurbitacees).
source_condition_favorable(fonte_semis_courgette, substrat_trop_humide, umn_fonte_semis).
source_condition_favorable(fonte_semis_courgette, temperatures_fraiches_du_sol, uc_ipm_fonte_semis_cucurbitacees).
source_condition_favorable(fonte_semis_courgette, croissance_lente_des_plantules, umn_fonte_semis).
source_condition_favorable(acariens_courgette, temps_chaud_et_sec, uc_ipm_spider_mites).
source_condition_favorable(mouches_mineuses_courgette, temperatures_chaudes_accelerent_le_developpement_des_mouches_mineuses, malta_courgette_ipm_guidelines).
source_condition_favorable(pucerons_courgette, abondance_de_jeunes_pousses_tendres, uc_ipm_aphids).
source_condition_favorable(mildiou_concombre, humidite_elevee, umd_maladies_concombre).
source_condition_favorable(mildiou_concombre, feuillage_mouille_durablement, umd_maladies_concombre).
source_condition_favorable(mildiou_concombre, temperatures_fraiches_a_moderees, umd_maladies_concombre).
source_condition_favorable(alternariose_concombre, humidite_elevee, maine_alternariose_cucurbitacees).
source_condition_favorable(alternariose_concombre, feuillage_mouille_durablement, maine_alternariose_cucurbitacees).
source_condition_favorable(alternariose_concombre, temperatures_chaudes, maine_alternariose_cucurbitacees).
source_condition_favorable(pourriture_grise_concombre, humidite_elevee, malta_courgette_ipm_guidelines).
source_condition_favorable(pourriture_grise_concombre, temperatures_fraiches_a_moderees, malta_courgette_ipm_guidelines).
source_condition_favorable(pourriture_grise_concombre, humidite_libre_ou_condensation_prolongee, malta_courgette_ipm_guidelines).
source_condition_favorable(aleurodes_concombre, temps_chaud_favorable_aux_aleurodes, uc_ipm_aleurodes).
source_condition_favorable(nematodes_galles_concombre, temperature_du_sol_superieure_a_environ_18_c, uc_ipm_nematodes_cucurbitacees).
source_condition_favorable(nematodes_galles_concombre, humidite_du_sol_suffisante_pour_eclosion_des_juveniles, uc_ipm_nematodes_cucurbitacees).
source_condition_favorable(mildiou_pomme_de_terre, humidite_elevee, umn_mildiou_tomate_pomme_de_terre).
source_condition_favorable(mildiou_pomme_de_terre, feuillage_mouille_durablement, umn_mildiou_tomate_pomme_de_terre).
source_condition_favorable(mildiou_pomme_de_terre, temperatures_fraiches_a_moderees, umn_mildiou_tomate_pomme_de_terre).
source_condition_favorable(alternariose_pomme_de_terre, alternance_de_periodes_humides_et_seches, agriculture_canada_pomme_de_terre).
source_condition_favorable(alternariose_pomme_de_terre, temps_chaud_et_humide, umn_diagnostic_tubercules_pomme_de_terre).
source_condition_favorable(rhizoctone_pomme_de_terre, sol_froid_et_humide_au_moment_de_la_levee, cornell_rhizoctone_pomme_de_terre).
source_condition_favorable(gale_commune_pomme_de_terre, sol_sec_pendant_la_tuberisation, uc_ipm_common_scab).
source_condition_favorable(gale_commune_pomme_de_terre, sol_neutre_ou_alcalin, uc_ipm_common_scab).
source_condition_favorable(fusariose_pomme_de_terre, temperature_de_stockage_elevee_accelerant_la_pourriture_seche, cornell_fusariose_seche_pomme_de_terre).

% ---------------------------------------------------------------------
% 15. REQUETES DE TEST
% ---------------------------------------------------------------------
% ?- culture(Culture, NomScientifique).
% ?- categorie_culture(Culture, maraichage).
% ?- probleme(ID, Type), nom_probleme(ID, Nom).
% ?- agent_causal(alternariose_pomme_de_terre, Agent).
% ?- agent_causal_possible(oidium_courgette, Agent).
% ?- organe_atteint(mildiou_tomate, Organe).
% ?- signe_orientation(mineuse_tomate, Signe).
% ?- question_discriminante(mildiou_tomate, QuestionID), texte_question(QuestionID, Texte).
% ?- condition_favorable(mildiou_tomate, Condition).
% ?- source_condition_favorable(Probleme, Condition, Code), source_documentaire(Code, Org, Titre, URL).
% ?- facteur_risque(chancre_bacterien_tomate, Facteur).
% ?- source_probleme(mineuse_tomate, Code), source_documentaire(Code, Org, Titre, URL).
% ?- statut_preuve(chancre_bacterien_tomate, Statut).
% ?- recommandation_preventive(mineuse_tomate, Recommandation).
% ?- recommandation_corrective(fusariose_pomme_de_terre, Recommandation).

% ---------------------------------------------------------------------
% 16. CONTEXTE : SAISONS, STADES ET CYCLE DE LA MALADIE
%
% IMPORTANT (Solution 2) : les clauses de saisons_favorables/2, puis
% de stades_favorables/2, puis de cycle_maladie/2 sont regroupees par
% predicat (au lieu d'etre entrelacees par probleme). Cela supprime
% tous les warnings SWI-Prolog "clauses are not together" SANS avoir
% besoin de :- discontiguous. La lisibilite reste assuree par les
% commentaires de section (--- TOMATE ---, --- COURGETTE ---, etc.).
% ---------------------------------------------------------------------

saison(printemps, 'Printemps (mars - mai)').
saison(ete, 'Ete (juin - aout)').
saison(automne, 'Automne (septembre - novembre)').
saison(hiver, 'Hiver (decembre - fevrier)').

stade_culture(semis_plantule, 'Semis / jeune plantule').
stade_culture(croissance, 'Croissance vegetative').
stade_culture(floraison, 'Floraison').
stade_culture(fructification, 'Fructification / formation des fruits').
stade_culture(maturation_recolte, 'Maturation / recolte').
stade_culture(stockage, 'Stockage des produits recoltes').

% ---------------------------------------------------------------------
% 14a. SAISONS FAVORABLES (regroupees par predicat)
% ---------------------------------------------------------------------

% --- TOMATE ---
saisons_favorables(mineuse_tomate, [printemps, ete, automne]).
saisons_favorables(mildiou_tomate, [printemps, automne, hiver]).
saisons_favorables(pourriture_grise_tomate, [printemps, automne, hiver]).
saisons_favorables(chancre_bacterien_tomate, [printemps, ete]).
saisons_favorables(nematodes_galles_tomate, [printemps, ete]).

% --- COURGETTE ---
saisons_favorables(oidium_courgette, [ete, automne]).
saisons_favorables(fonte_semis_courgette, [printemps, automne]).
saisons_favorables(acariens_courgette, [ete, automne]).
saisons_favorables(pucerons_courgette, [printemps, ete]).
saisons_favorables(mouches_mineuses_courgette, [printemps, ete, automne]).

% --- CONCOMBRE ---
saisons_favorables(mildiou_concombre, [printemps, automne]).
saisons_favorables(alternariose_concombre, [printemps, ete, automne]).
saisons_favorables(pourriture_grise_concombre, [printemps, automne]).
saisons_favorables(aleurodes_concombre, [ete, automne]).
saisons_favorables(nematodes_galles_concombre, [printemps, ete]).

% --- POMME DE TERRE ---
saisons_favorables(mildiou_pomme_de_terre, [printemps, automne]).
saisons_favorables(alternariose_pomme_de_terre, [ete, automne]).
saisons_favorables(rhizoctone_pomme_de_terre, [printemps]).
saisons_favorables(gale_commune_pomme_de_terre, [printemps, ete]).
saisons_favorables(fusariose_pomme_de_terre, [automne, hiver]).

% ---------------------------------------------------------------------
% 14b. STADES FAVORABLES (regroupes par predicat)
% ---------------------------------------------------------------------

% --- TOMATE ---
stades_favorables(mineuse_tomate, [croissance, floraison, fructification, maturation_recolte]).
stades_favorables(mildiou_tomate, [croissance, floraison, fructification]).
stades_favorables(pourriture_grise_tomate, [floraison, fructification, maturation_recolte]).
stades_favorables(chancre_bacterien_tomate, [croissance, floraison, fructification]).
stades_favorables(nematodes_galles_tomate, [semis_plantule, croissance]).

% --- COURGETTE ---
stades_favorables(oidium_courgette, [croissance, floraison, fructification]).
stades_favorables(fonte_semis_courgette, [semis_plantule]).
stades_favorables(acariens_courgette, [croissance, floraison, fructification]).
stades_favorables(pucerons_courgette, [semis_plantule, croissance, floraison]).
stades_favorables(mouches_mineuses_courgette, [croissance, fructification]).

% --- CONCOMBRE ---
stades_favorables(mildiou_concombre, [croissance, floraison, fructification]).
stades_favorables(alternariose_concombre, [croissance, floraison, fructification]).
stades_favorables(pourriture_grise_concombre, [floraison, fructification, maturation_recolte]).
stades_favorables(aleurodes_concombre, [croissance, floraison, fructification]).
stades_favorables(nematodes_galles_concombre, [semis_plantule, croissance]).

% --- POMME DE TERRE ---
stades_favorables(mildiou_pomme_de_terre, [croissance, floraison, maturation_recolte]).
stades_favorables(alternariose_pomme_de_terre, [croissance, floraison, maturation_recolte]).
stades_favorables(rhizoctone_pomme_de_terre, [semis_plantule, croissance]).
stades_favorables(gale_commune_pomme_de_terre, [croissance, maturation_recolte]).
stades_favorables(fusariose_pomme_de_terre, [maturation_recolte, stockage]).

% ---------------------------------------------------------------------
% 14c. CYCLE DE LA MALADIE (regroupe par predicat)
% ---------------------------------------------------------------------

% --- TOMATE ---
cycle_maladie(mineuse_tomate, 'Les papillons adultes pondent sur les feuilles ; les chenilles creusent des galeries dans le limbe, puis peuvent penetrer dans les fruits. Le cycle est rapide par temps chaud (environ 30 jours) et plusieurs generations se succedent. Les pupes hivernent dans le sol ou les debris vegetaux.').
cycle_maladie(mildiou_tomate, 'L oomycete Phytophthora infestans hiverne dans les tubercules et debris infectes. Par temps frais et humide, il produit des sporanges disperses par le vent et la pluie, qui contaminent les feuilles. Le cycle est explosif : quelques jours suffisent pour passer d une tache a une epidemie.').
cycle_maladie(pourriture_grise_tomate, 'Botrytis cinerea survit sous forme de sclerotes ou de mycelium dans les debris. Il penetre par les blessures, fleurs senescentes ou tissus morts, surtout en atmosphere humide et fraiche. La pourriture gagne ensuite les fruits.').
cycle_maladie(chancre_bacterien_tomate, 'La bacterie Clavibacter michiganensis se transmet par les semences et les plants. Elle penetre par les blessures et progresse dans les vaisseaux, provoquant des fletrissements unilateraux. La maladie se dissemine par les outils, l eau et les manipulations.').
cycle_maladie(nematodes_galles_tomate, 'Les juveniles de Meloidogyne penetrent dans les racines et y forment des galles. Les femelles pondent dans le sol ; le cycle depend de la temperature (optimum superieur a 18 C). Les oeufs persistent plusieurs annees dans le sol.').

% --- COURGETTE ---
cycle_maladie(oidium_courgette, 'Le champignon hiverne sur les debris ou les plantes hotes. Les conidies sont dispersees par le vent et germent sur les feuilles en atmosphere douce et humide, sans besoin d eau libre. Le cycle se repete rapidement en fin d ete et en automne.').
cycle_maladie(fonte_semis_courgette, 'Plusieurs agents du sol (Pythium, Rhizoctonia, Fusarium) attaquent les graines et plantules. L humidite excessive et les temperatures fraiches favorisent leur developpement. Le champignon persiste dans le substrat et les debris.').
cycle_maladie(acariens_courgette, 'Les acariens (Tetranychus) piquent les cellules des feuilles et tissent des toiles. Le cycle est tres rapide par temps chaud et sec (quelques jours par generation). Les femelles hivernent sur les plantes ou dans les abris.').
cycle_maladie(pucerons_courgette, 'Les pucerons se reproduisent par parthenogenese et colonisent les jeunes pousses. Ils sont disperses par le vent et produisent du miellat. Les populations explosent au printemps et en ete.').
cycle_maladie(mouches_mineuses_courgette, 'Les femelles pondent dans les feuilles ; les larves creusent des galeries sinueuses puis se nymphosent dans le sol. Le cycle est accelere par la chaleur. Plusieurs generations se succedent par an.').

% --- CONCOMBRE ---
cycle_maladie(mildiou_concombre, 'Pseudoperonospora cubensis hiverne sur les cucurbitacees cultivees ou spontanees. Les sporanges sont disperses par le vent et contaminent les feuilles en atmosphere humide et fraiche. Le cycle est tres rapide en serre.').
cycle_maladie(alternariose_concombre, 'Alternaria cucumerina survit dans les debris infectes. Les conidies germent sur les feuilles mouillees, surtout par temps chaud et humide. Les taches s agrandissent et se couvrent d anneaux concentriques.').
cycle_maladie(pourriture_grise_concombre, 'Botrytis cinerea infecte les fleurs fanees, les blessures et les tissus senescents. L humidite prolongee et la condensation sont determinantes. Les sclerotes persistent dans le sol et les debris.').
cycle_maladie(aleurodes_concombre, 'Les aleurodes (Aleyrodidae) se fixent sous les feuilles et sucent la seve. Les adultes s envolent au moindre derangement. Le cycle est rapide par temps chaud et les populations explosent en ete et en automne.').
cycle_maladie(nematodes_galles_concombre, 'Comme pour la tomate, les juveniles de Meloidogyne penetrent dans les racines et forment des galles. Le cycle depend de la temperature du sol (superieure a 18 C). Les oeufs persistent plusieurs annees.').

% --- POMME DE TERRE ---
cycle_maladie(mildiou_pomme_de_terre, 'Phytophthora infestans hiverne dans les tubercules infectes (plants) et les repousses. Les sporanges contaminent le feuillage par temps frais et humide. Les spores lessivees atteignent les tubercules et provoquent la pourriture.').
cycle_maladie(alternariose_pomme_de_terre, 'Alternaria solani survit dans les debris et les tubercules infectes. Les conidies germent sur les feuilles par temps chaud avec alternance humide/sec. La maladie progresse des feuilles agees vers les jeunes.').
cycle_maladie(rhizoctone_pomme_de_terre, 'Rhizoctonia solani survit dans le sol et sur les tubercules de semence. Il attaque les germes et les tiges souterraines au moment de la levee, surtout par temps froid et humide. Les sclerotes noirs apparaissent sur les tubercules.').
cycle_maladie(gale_commune_pomme_de_terre, 'Streptomyces scabiei vit dans le sol et penetre les jeunes tubercules par les lenticelles. Un sol sec pendant la tuberisation favorise la maladie. La bacterie persiste longtemps dans le sol.').
cycle_maladie(fusariose_pomme_de_terre, 'Fusarium spp. penetre par les blessures de recolte ou de manipulation. La pourriture seche progresse pendant le stockage, surtout a temperature elevee et ventilation insuffisante. Les spores persistent dans les locaux et les tubercules.').

% ---------------------------------------------------------------------
% FIN DE LA BASE DE CONNAISSANCES
% ---------------------------------------------------------------------