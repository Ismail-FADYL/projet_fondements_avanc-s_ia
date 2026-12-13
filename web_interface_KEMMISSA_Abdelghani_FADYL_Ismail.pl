:- encoding(utf8).

:- prolog_load_context(directory, Dir), working_directory(_, Dir).
:- use_module(library(http/thread_httpd)).
:- use_module(library(http/http_dispatch)).
:- use_module(library(http/http_parameters)).
:- use_module(library(http/html_write)).
:- use_module(library(http/http_files)).
:- use_module(library(lists)).

:- ensure_loaded('moteur_inference_KEMMISSA_Abdelghani_FADYL_Ismail.pl').
:- ensure_loaded('arbre_decision_KEMMISSA_Abdelghani_FADYL_Ismail.pl').

% ---------------------------------------------------------------------
% ROUTAGE
% ---------------------------------------------------------------------

:- http_handler(root(.),            page_accueil,   []).
:- http_handler(root(organe),       page_organe,    []).
:- http_handler(root(symptome),     page_symptome,  []).
:- http_handler(root(questions),    page_questions, []).
:- http_handler(root(conditions),   page_conditions, []).
:- http_handler(root(resultat),     page_resultat,  []).
:- http_handler('/photos/', http_reply_from_files('photos_KEMMISSA_Abdelghani_FADYL_Ismail', []), [prefix]).


demarrer_web :- http_server(http_dispatch, [port(8080)]).
arreter_web :- http_stop_server(8080, []).

% ---------------------------------------------------------------------
% CSS COMMUN ET JAVASCRIPT (Design Premium & Print to PDF)
% ---------------------------------------------------------------------

css_commun([ 
    style('
@import url("https://fonts.googleapis.com/css2?family=Manrope:wght@400;500;600;700;800&display=swap");

:root {
    --forest: #173c2f;
    --forest-deep: #102b23;
    --green: #43845a;
    --green-bright: #78b84a;
    --green-soft: #edf6ef;
    --ink: #26372f;
    --muted: #68776f;
    --line: #dfe8e1;
    --surface: #ffffff;
    --page: #f1f5f2;
}

* { box-sizing: border-box; }
html { scroll-behavior: smooth; }
body {
    min-height: 100vh;
    margin: 0;
    padding: 0;
    color: var(--ink);
    background: var(--page);
    background-image: radial-gradient(circle at 8% 8%, rgba(120, 184, 74, 0.09), transparent 25%),
                      radial-gradient(circle at 92% 25%, rgba(67, 132, 90, 0.07), transparent 24%);
    font-family: "Manrope", "Segoe UI", sans-serif;
    font-size: 15px;
    line-height: 1.7;
    -webkit-font-smoothing: antialiased;
    text-rendering: optimizeLegibility;
}

/* En-tete style tableau de bord */
.main-header {
    position: relative;
    overflow: hidden;
    padding: 25px clamp(20px, 5vw, 72px);
    color: #ffffff;
    background: linear-gradient(115deg, var(--forest-deep) 0%, var(--forest) 72%, #285c40 100%);
    border-bottom: 5px solid var(--green-bright);
    box-shadow: 0 8px 24px rgba(16, 43, 35, 0.15);
}
.main-header::after {
    position: absolute;
    top: -95px;
    right: -30px;
    width: 260px;
    height: 260px;
    content: "";
    border: 1px solid rgba(255, 255, 255, 0.12);
    border-radius: 50%;
    box-shadow: 0 0 0 25px rgba(255, 255, 255, 0.035), 0 0 0 55px rgba(255, 255, 255, 0.025);
    pointer-events: none;
}
.main-header > div {
    position: relative;
    z-index: 1;
    display: flex;
    max-width: 1180px;
    margin: 0 auto;
    align-items: center;
    justify-content: space-between;
    gap: 24px;
}
.main-header h1 {
    margin: 0;
    font-size: clamp(1.75rem, 3vw, 2.3rem);
    font-weight: 800;
    line-height: 1.2;
    letter-spacing: -0.045em;
}
.main-header .subtitle {
    display: block;
    max-width: 390px;
    padding: 8px 0 8px 18px;
    color: rgba(255, 255, 255, 0.84);
    border-left: 1px solid rgba(255, 255, 255, 0.25);
    font-size: 0.84rem;
    font-weight: 500;
    letter-spacing: 0.025em;
}

/* Zone de contenu */
.container {
    width: min(1100px, calc(100% - 40px));
    max-width: 1100px;
    margin: 34px auto;
    padding: clamp(22px, 4vw, 42px);
    background: var(--surface);
    border: 1px solid rgba(215, 227, 218, 0.95);
    border-radius: 18px;
    box-shadow: 0 14px 36px rgba(30, 59, 42, 0.07);
}
.main-footer {
    margin-top: 38px;
    padding: 22px 18px;
    color: #718078;
    border-top: 1px solid #dce6de;
    background: rgba(255, 255, 255, 0.62);
    text-align: center;
    font-size: 0.78rem;
    letter-spacing: 0.015em;
}

/* Titres et texte */
h2 {
    display: flex;
    align-items: center;
    gap: 12px;
    margin: 0 0 18px;
    padding: 0 0 13px;
    color: var(--forest);
    border-bottom: 1px solid var(--line);
    font-size: clamp(1.15rem, 2vw, 1.42rem);
    font-weight: 800;
    line-height: 1.35;
    letter-spacing: -0.025em;
}
h2::before {
    display: inline-block;
    flex: 0 0 5px;
    width: 5px;
    height: 27px;
    content: "";
    border-radius: 5px;
    background: var(--green-bright);
}
h3 {
    margin: 0 0 12px;
    color: var(--forest);
    font-size: 1.16rem;
    font-weight: 800;
    line-height: 1.4;
}
h4 {
    margin: 22px 0 9px;
    color: #3d5a49;
    font-size: 0.79rem;
    font-weight: 800;
    letter-spacing: 0.075em;
    text-transform: uppercase;
}
p { margin: 8px 0 14px; color: #526258; font-size: 0.94rem; }
strong { color: #243e30; }

/* Formulaires */
form { display: flex; flex-direction: column; gap: 16px; margin-top: 22px; }
.container > form {
    padding: clamp(18px, 3vw, 30px);
    background: #f8fbf8;
    border: 1px solid #e1ebe3;
    border-radius: 15px;
}
label {
    display: block;
    margin-bottom: 7px;
    color: #334b3b;
    font-size: 0.84rem;
    font-weight: 800;
}
select {
    width: 100%;
    min-height: 49px;
    padding: 12px 14px;
    color: #26372f;
    background: #ffffff;
    border: 1px solid #cfdcd2;
    border-radius: 9px;
    outline: none;
    font: inherit;
    font-size: 0.91rem;
    transition: border-color 0.2s ease, box-shadow 0.2s ease, background 0.2s ease;
}
select:hover { border-color: #8eaf97; }
select:focus {
    border-color: var(--green);
    background: #ffffff;
    box-shadow: 0 0 0 4px rgba(67, 132, 90, 0.13);
}
button {
    min-height: 47px;
    align-self: flex-start;
    margin-top: 6px;
    padding: 12px 21px;
    color: #ffffff;
    background: linear-gradient(135deg, #43845a, #2e6b46);
    border: 0;
    border-radius: 9px;
    box-shadow: 0 5px 12px rgba(46, 107, 70, 0.18);
    cursor: pointer;
    font: inherit;
    font-size: 0.86rem;
    font-weight: 800;
    transition: transform 0.2s ease, box-shadow 0.2s ease, filter 0.2s ease;
}
button:hover {
    transform: translateY(-2px);
    box-shadow: 0 8px 18px rgba(46, 107, 70, 0.24);
    filter: brightness(1.04);
}
button:focus-visible, .btn:focus-visible { outline: 3px solid rgba(120, 184, 74, 0.55); outline-offset: 3px; }

/* Actions de navigation */
.btn-group {
    display: flex;
    flex-wrap: wrap;
    justify-content: flex-start;
    gap: 10px;
    margin-top: 28px;
    padding-top: 20px;
    border-top: 1px solid var(--line);
}
.btn {
    display: inline-flex;
    min-height: 40px;
    align-items: center;
    justify-content: center;
    padding: 9px 15px;
    border: 1px solid transparent;
    border-radius: 8px;
    cursor: pointer;
    font-family: inherit;
    font-size: 0.81rem;
    font-weight: 800;
    text-align: center;
    text-decoration: none;
    transition: transform 0.2s ease, background 0.2s ease, box-shadow 0.2s ease;
}
.btn:hover { transform: translateY(-1px); }
.btn-back { color: #3d5144; background: #f0f4f1; border-color: #dce6de; }
.btn-back:hover { color: var(--forest); background: #e5eee7; }
.btn-restart { color: #ffffff; background: #b97720; box-shadow: 0 4px 10px rgba(185, 119, 32, 0.15); }
.btn-restart:hover { background: #9e6419; }
.btn-download { color: #ffffff; background: #286a78; box-shadow: 0 4px 10px rgba(40, 106, 120, 0.15); }
.btn-download:hover { background: #205764; }

/* Questionnaire */
.question {
    margin: 10px 0;
    padding: 17px 18px;
    background: #ffffff;
    border: 1px solid #e1e9e3;
    border-left: 4px solid var(--green);
    border-radius: 5px 11px 11px 5px;
    box-shadow: 0 3px 10px rgba(29, 58, 40, 0.035);
    font-size: 0.91rem;
}
.question label { margin-bottom: 9px; }

/* Resultats du diagnostic */
.probleme-card {
    margin: 20px 0;
    padding: clamp(18px, 3vw, 28px);
    background: #ffffff;
    border: 1px solid #dfe8e1;
    border-left: 5px solid var(--green);
    border-radius: 8px 15px 15px 8px;
    box-shadow: 0 8px 22px rgba(29, 58, 40, 0.055);
}
.probleme-card p { color: #56665b; font-size: 0.91rem; }
.cycle-box {
    margin: 12px 0;
    padding: 15px 17px;
    color: #355f43;
    background: var(--green-soft);
    border: 1px solid #d6e9d9;
    border-radius: 10px;
    font-size: 0.88rem;
}
.cycle-box p { margin: 0; color: inherit; }
.cf-container {
    margin: 16px 0;
    padding: 16px;
    background: #f5f8f5;
    border: 1px solid #e0e9e1;
    border-radius: 11px;
}
.cf-label { display: block; margin-bottom: 10px; color: #304b39; font-size: 0.86rem; font-weight: 800; }
.cf-bar { height: 11px; overflow: hidden; background: #dce6de; border-radius: 99px; }
.cf-fill { height: 100%; background: linear-gradient(90deg, #c28b39 0%, #8dbb55 52%, #37865b 100%); border-radius: 99px; }

/* Recommandations et sources */
ul { margin: 8px 0 16px; padding-left: 22px; font-size: 0.9rem; }
ul li { margin-bottom: 8px; padding-left: 3px; color: #3f5145; }
.sources a { color: #286a78; font-weight: 700; text-decoration: none; overflow-wrap: anywhere; }
.sources a:hover { text-decoration: underline; }

/* Images de diagnostic */
.photo-container { display: flex; flex-wrap: wrap; justify-content: center; align-items: center; gap: 15px; margin: 17px auto; }
.photo { display: block; width: 100%; max-width: 360px; height: 190px; object-fit: contain; object-position: center; border: 1px solid #dfe8e1; border-radius: 11px; box-shadow: 0 5px 14px rgba(25, 48, 33, 0.1); transition: transform 0.2s ease, box-shadow 0.2s ease; }
.photo:hover { transform: translateY(-2px); box-shadow: 0 8px 18px rgba(25, 48, 33, 0.14); }
.photo-missing { padding: 16px; color: #718078; background: #f6f8f6; border: 1px dashed #cbd8ce; border-radius: 10px; text-align: center; font-size: 0.85rem; }

@media (max-width: 680px) {
    .main-header { padding: 23px 20px; }
    .main-header > div { align-items: flex-start; flex-direction: column; gap: 9px; }
    .main-header .subtitle { padding: 0 0 0 11px; font-size: 0.78rem; }
    .container { width: calc(100% - 24px); margin: 18px auto; padding: 19px 15px; border-radius: 13px; }
    .container > form { padding: 17px 13px; }
    .btn-group { flex-direction: column; }
    .btn-group .btn { width: 100%; }
    button { width: 100%; align-self: stretch; }
    .photo { width: 100%; max-width: 100%; height: 160px; }
}

/* ===== Choix Oui / Non / Je ne sais pas (style carte + gros boutons) ===== */
.question {
    position: relative;
    margin: 16px 0;
    padding: 22px 24px;
    background: #ffffff;
    border: 1px solid #d5e2d9;
    border-left: 6px solid var(--green);
    border-radius: 6px 16px 16px 6px;
    box-shadow: 0 8px 22px rgba(29, 58, 40, 0.07);
    transition: box-shadow 0.2s ease, border-color 0.2s ease;
}
.question:hover { box-shadow: 0 12px 28px rgba(29, 58, 40, 0.12); }
.question .q-num {
    display: inline-block;
    margin-bottom: 8px;
    padding: 2px 10px;
    color: var(--green);
    background: var(--green-soft);
    border-radius: 99px;
    font-size: 0.72rem;
    font-weight: 800;
    letter-spacing: 0.06em;
    text-transform: uppercase;
}
.question .q-text {
    display: block;
    margin: 0 0 16px;
    color: var(--forest);
    font-size: 1.05rem;
    font-weight: 800;
    line-height: 1.45;
}
.choice-group {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 12px;
}
.choice-group.two { grid-template-columns: repeat(2, 1fr); }
.choice-group input[type=radio] {
    position: absolute;
    width: 1px;
    height: 1px;
    opacity: 0;
    pointer-events: none;
}
.choice {
    display: flex;
    min-height: 54px;
    margin: 0;
    padding: 12px 14px;
    align-items: center;
    justify-content: center;
    gap: 8px;
    border: 2px solid transparent;
    border-radius: 12px;
    cursor: pointer;
    font-size: 0.92rem;
    font-weight: 800;
    text-align: center;
    user-select: none;
    box-shadow: 0 4px 10px rgba(29, 58, 40, 0.08);
    transition: transform 0.18s ease, box-shadow 0.18s ease, opacity 0.18s ease, filter 0.18s ease;
}
.choice:hover { transform: translateY(-2px); box-shadow: 0 8px 16px rgba(29, 58, 40, 0.15); }
.choice-oui  { color: #ffffff; background: #43845a; }
.choice-non  { color: #ffffff; background: #b97720; }
.choice-inconnu { color: #3d5144; background: #e4eee7; }
.choice-group input:not(:checked) + .choice { opacity: 0.55; filter: saturate(0.7); }
.choice-group input:not(:checked) + .choice:hover { opacity: 0.9; filter: none; }
.choice-group input:checked + .choice {
    opacity: 1;
    border-color: var(--forest);
    box-shadow: 0 0 0 4px rgba(67, 132, 90, 0.22), 0 8px 16px rgba(29, 58, 40, 0.18);
    transform: translateY(-1px);
}
.choice-group input:checked + .choice::before { content: "\\2713"; font-size: 1rem; }
.choice-group input:focus-visible + .choice { outline: 3px solid rgba(120, 184, 74, 0.6); outline-offset: 3px; }

/* Etiquettes (saison, stade, score) et rang du resultat */
.badges { display: flex; flex-wrap: wrap; gap: 8px; margin: 6px 0 16px; }
.badge {
    padding: 5px 12px;
    color: var(--forest);
    background: var(--green-soft);
    border: 1px solid #d6e9d9;
    border-radius: 99px;
    font-size: 0.8rem;
    font-weight: 700;
}
.rang {
    display: inline-flex;
    width: 30px;
    height: 30px;
    margin-right: 10px;
    align-items: center;
    justify-content: center;
    color: #ffffff;
    background: var(--green);
    border-radius: 50%;
    font-size: 0.85rem;
    font-weight: 800;
}
.probleme-card.top { border-left-color: var(--green-bright); box-shadow: 0 12px 30px rgba(67, 132, 90, 0.16); }
.cf-valeur { color: var(--green); font-size: 1.1rem; }
.section-title {
    margin: 30px 0 10px;
    color: var(--forest);
    font-size: 1.05rem;
    font-weight: 800;
}
@media (max-width: 680px) {
    .choice-group, .choice-group.two { grid-template-columns: 1fr; }
    .question { padding: 18px 16px; }
}

/* ===== Equilibrage des boutons de navigation ===== */
/* Le bouton PDF est un element button : il heritait du style global
   (hauteur 47px, marge haute 6px, padding different). On uniformise. */
.btn-group { align-items: center; gap: 12px; }
.btn-group .btn,
.btn-group button.btn {
    box-sizing: border-box;
    min-height: 44px;
    margin: 0;
    padding: 10px 20px;
    align-self: center;
    border: 1px solid transparent;
    border-radius: 10px;
    font-family: inherit;
    font-size: 0.84rem;
    font-weight: 800;
    line-height: 1.2;
    white-space: nowrap;
}
.btn-group .btn-back { border-color: #dce6de; }
.btn-group .btn:hover { transform: translateY(-2px); }

/* Cachet / signature en bas du rapport */
.signature-bloc {
    display: flex;
    flex-direction: column;
    align-items: flex-end;
    margin: 30px 0 10px;
    padding-top: 18px;
    border-top: 1px dashed var(--line);
    break-inside: avoid-page;
    page-break-inside: avoid;
}
.signature-img {
    width: 34mm;
    height: auto;
}
.signature-date { margin: 4px 0 0; color: var(--muted); font-size: 0.8rem; font-style: italic; }
@media print {
    /* A l impression, le cachet est place dans la marge de chaque page
       (regle @page injectee dans page_resultat) : le bloc normal est masque. */
    .signature-bloc { display: none !important; }
}

/* Impression et export PDF : rapport A4 propre */
@page {
    size: A4;
    margin: 6mm 0 24mm 0;
}

@media print {
    html, body {
        width: 210mm;
        height: 100%;
        min-height: 0 !important;
        margin: 0 !important;
        padding: 0 !important;
        color: #26372f;
        background: #ffffff !important;
        background-image: none !important;
        font-size: 9pt;
        line-height: 1.35;
        -webkit-print-color-adjust: exact;
        print-color-adjust: exact;
    }

    body { 
        padding: 10mm 12mm 10mm !important; 
        display: flex;
        flex-direction: column;
    } 

    * { text-shadow: none !important; box-shadow: none !important; }

    .main-header {
        display: block !important; position: static; overflow: visible;
        margin: 0; padding: 0 0 5mm;
        color: #173c2f; background: #ffffff !important;
        border: 0; border-bottom: 2px solid #78b84a; border-radius: 0;
        flex-shrink: 0;
    }
    .main-header::after { display: none !important; }
    .main-header > div { display: flex; max-width: none; margin: 0; align-items: center; justify-content: space-between; flex-direction: row; gap: 5mm; }
    .main-header h1 { margin: 0; color: #173c2f !important; font-size: 18pt; line-height: 1.2; }
    .main-header .subtitle { max-width: 90mm; padding: 0 0 0 5mm; color: #68776f !important; border-left: 1px solid #dfe8e1; font-size: 8pt; }

    .main-footer, .btn-group, button { display: none !important; }

    .container {
        display: flex;
        flex-direction: column;
        flex-grow: 1; /* Prend tout lespace restant */
        width: 100%; max-width: none; margin: 0; padding: 6mm 0 0;
        background: #ffffff !important; border: 0; border-radius: 0; box-shadow: none;
    }
    
    #rapport-pdf { width: 100%; flex-grow: 1; }
    
    #rapport-pdf > h2 { margin: 0 0 4mm; padding: 0 0 3mm; color: #173c2f !important; border-bottom: 1px solid #dfe8e1; font-size: 13pt; break-after: avoid-page; page-break-after: avoid; }
    h2 { margin-top: 4mm; margin-bottom: 3mm; font-size: 11pt; break-after: avoid-page; page-break-after: avoid; }
    h2::before { height: 14pt; }
    h3, h4 { break-after: avoid-page; page-break-after: avoid; }
    h3 { margin: 0 0 3mm; color: #173c2f !important; font-size: 11pt; }
    h4 { margin: 3mm 0 1.5mm; color: #3d5a49 !important; font-size: 8pt; letter-spacing: 0.5pt; }
    p { margin: 1.5mm 0 2.5mm; color: #37483d !important; font-size: 8.5pt; line-height: 1.35; overflow-wrap: anywhere; }

    .probleme-card {
        margin: 0 0 4mm; padding: 4mm;
        background: #ffffff !important; border: 1px solid #d7e2d9; border-left: 2px solid #43845a; border-radius: 2mm;
        break-inside: avoid-page; page-break-inside: avoid;
    }
    .probleme-card p { color: #435348 !important; font-size: 8.5pt; }

    .cf-container { margin: 2.5mm 0; padding: 2.5mm; background: #f5f8f5 !important; border: 1px solid #e0e9e1; border-radius: 2mm; break-inside: avoid-page; page-break-inside: avoid; }
    .cf-label { margin-bottom: 1.5mm; color: #304b39 !important; font-size: 8pt; }
    .cf-bar { height: 6px; background: #dce6de !important; }
    .cf-fill { background: #43845a !important; }

    .cycle-box { margin: 2.5mm 0; padding: 2.5mm; color: #355f43 !important; background: #edf6ef !important; border: 1px solid #d6e9d9; border-radius: 2mm; break-inside: avoid-page; page-break-inside: avoid; }
    
    .photo-container { display: flex; flex-wrap: wrap; justify-content: center; align-items: center; gap: 3mm; margin: 3mm auto; }
    .photo { display: block; width: auto; max-width: 45%; height: 25mm; max-height: 25mm; object-fit: contain; border: 1px solid #dfe8e1; border-radius: 2mm; break-inside: avoid; page-break-inside: avoid; }
    
    ul { margin: 1.5mm 0 2.5mm; padding-left: 4.5mm; font-size: 8.5pt; }
    ul li { margin-bottom: 1mm; padding-left: 1mm; color: #33483a !important; }
    .sources a { color: #285f67 !important; text-decoration: none; overflow-wrap: anywhere; word-break: break-word; font-size: 7.5pt; }

    /* Pousser lavertissement tout en bas de la page */
    .print-warning {
        margin-top: auto;
        text-align: center;
        font-size: 8.5pt;
        font-weight: 600;
        font-style: italic;
        color: #68776f;
        border-top: 1px solid #dfe8e1;
        padding-top: 3mm;
        padding-bottom: 0;
        width: 100%;
        break-inside: avoid-page;
        page-break-inside: avoid;
    }

    a { color: inherit; }
    img { max-width: 100%; }
    .cf-fill, .cf-container, .cycle-box, .probleme-card { -webkit-print-color-adjust: exact; print-color-adjust: exact; }
}
')]).

% ---------------------------------------------------------------------
% WRAPPER (En-tête + Pied de page)
% ---------------------------------------------------------------------

page_layout(Contenu) -->
    html([
        header(class('main-header'),
            div([
                h1('🌱 SmartPhyto'),
                span(class('subtitle'), 'Système Expert de Diagnostic Phytosanitaire')
            ])
        ),
        div(class('container'), Contenu),
        footer(class('main-footer'),
            '© 2026 SmartPhyto - Projet Fondements de l\'Intelligence Artificielle'
        )
    ]).

% ---------------------------------------------------------------------
% PAGE 1 : ACCUEIL
% ---------------------------------------------------------------------

page_accueil(_Request) :-
    findall(option(value(C), Nom), ( culture(C, _), nom_culture(C, Nom) ), OptionsCulture),
    findall(option(value(S), Texte), saison(S, Texte), OptionsSaison),
    findall(option(value(St), Texte), stade_culture(St, Texte), OptionsStade),
    css_commun(CssHead),
    reply_html_page(
        title('SmartPhyto - Accueil'),
        [ meta([name(viewport), content('width=device-width, initial-scale=1')]) | CssHead ],
        \page_layout(
            [ h2('Démarrer un diagnostic'),
              p('Veuillez sélectionner le contexte de votre culture avant de continuer :'),
              form([method(get), action('/organe')],
                   [ label('Culture'), select(name(culture), OptionsCulture),
                     label('Saison'), select(name(saison), OptionsSaison),
                     label('Stade de la culture'), select(name(stade), OptionsStade),
                     button([type(submit)], 'Continuer vers les organes →')
                   ])
            ])
    ).

% ---------------------------------------------------------------------
% PAGE 2 : ORGANE
% ---------------------------------------------------------------------

page_organe(Request) :-
    http_parameters(Request,
        [ culture(Culture, [atom]),
          saison(Saison, [atom]),
          stade(Stade, [atom]) ]),
    valider_contexte(Culture, Saison, Stade),
    findall(option(value(O), Texte), arbre_organe(Culture, O, Texte), Options),
    nom_culture(Culture, NomC),
    css_commun(CssHead),
    reply_html_page(
        title('SmartPhyto - Organe'),
        CssHead,
        \page_layout(
            [ h2('Quel organe est atteint ?'),
              p([ 'Culture sélectionnée : ', strong(NomC) ]),
              form([method(get), action('/symptome')],
                   [ input([type(hidden), name(culture), value(Culture)]),
                     input([type(hidden), name(saison), value(Saison)]),
                     input([type(hidden), name(stade), value(Stade)]),
                     label('Organe'), select(name(organe), Options),
                     button([type(submit)], 'Continuer vers les symptômes →')
                   ]),
              div(class('btn-group'),
                  [ a([href('/'), class('btn btn-back')], '← Retour à l\'accueil') ])
            ])
    ).

% ---------------------------------------------------------------------
% PAGE 3 : SYMPTOME
% ---------------------------------------------------------------------

page_symptome(Request) :-
    http_parameters(Request,
        [ culture(Culture, [atom]),
          saison(Saison, [atom]),
          stade(Stade, [atom]),
          organe(Organe, [atom]) ]),
    valider_contexte(Culture, Saison, Stade),
    findall(option(value(S), Texte), arbre_symptome(Culture, Organe, S, Texte, _), Sympt0),
    append(Sympt0, [option(value(tous), 'Autre symptôme / je ne sais pas')], Options),
    nom_culture(Culture, NomC),
    format(atom(BackURL), '/organe?culture=~w&saison=~w&stade=~w', [Culture, Saison, Stade]),
    css_commun(CssHead),
    reply_html_page(
        title('SmartPhyto - Symptôme'),
        CssHead,
        \page_layout(
            [ h2('Quel symptôme observez-vous ?'),
              p([ 'Culture : ', strong(NomC) ]),
              form([method(get), action('/questions')],
                   [ input([type(hidden), name(culture), value(Culture)]),
                     input([type(hidden), name(saison), value(Saison)]),
                     input([type(hidden), name(stade), value(Stade)]),
                     input([type(hidden), name(organe), value(Organe)]),
                     label('Symptôme'), select(name(symptome), Options),
                     button([type(submit)], 'Continuer vers le questionnaire →')
                   ]),
              div(class('btn-group'),
                  [ a([href(BackURL), class('btn btn-back')], '← Retour aux organes') ])
            ])
    ).

% ---------------------------------------------------------------------
% PAGE 4 : QUESTIONS + CONDITIONS
% ---------------------------------------------------------------------

page_questions(Request) :-
    http_parameters(Request,
        [ culture(Culture, [atom]),
          saison(Saison, [atom]),
          stade(Stade, [atom]),
          organe(Organe, [atom]),
          symptome(Symptome, [atom]) ]),
    valider_contexte(Culture, Saison, Stade),
    candidats_symptome(Culture, Organe, Symptome, Candidats),
    questions_des_candidats(Candidats, Questions),
    nom_culture(Culture, NomC),
    format(atom(BackURL), '/symptome?culture=~w&saison=~w&stade=~w&organe=~w', [Culture, Saison, Stade, Organe]),
    css_commun(CssHead),
    reply_html_page(
        title('SmartPhyto - Questionnaire'),
        CssHead,
        \page_layout(
            [ h2('Questionnaire de diagnostic'),
              p([ 'Culture : ', strong(NomC), ' - Répondez par oui, non ou je ne sais pas.' ]),
              form([method(get), action('/conditions')],
                   [ input([type(hidden), name(culture), value(Culture)]),
                     input([type(hidden), name(saison), value(Saison)]),
                     input([type(hidden), name(stade), value(Stade)]),
                     input([type(hidden), name(organe), value(Organe)]),
                     input([type(hidden), name(symptome), value(Symptome)]),
                     h2('Étape 1 sur 2 : symptômes observés'),
                     p('Cliquez sur la réponse qui correspond à ce que vous observez.'),
                     \liste_questions(Questions),
                     button([type(submit)], 'Continuer : conditions favorables →')
                   ]),
              div(class('btn-group'),
                  [ a([href(BackURL), class('btn btn-back')], '← Retour aux symptômes') ])
            ])
    ).

% ---------------------------------------------------------------------
% PAGE 4 bis : CONDITIONS FAVORABLES (etape 2)
% Seules les conditions des problemes ayant au moins un signe confirme
% sont demandees, comme dans le dialogue console.
% ---------------------------------------------------------------------

page_conditions(Request) :-
    http_parameters(Request,
        [ culture(Culture, [atom]),
          saison(Saison, [atom]),
          stade(Stade, [atom]),
          organe(Organe, [atom]),
          symptome(Symptome, [atom]) ]),
    valider_contexte(Culture, Saison, Stade),
    candidats_symptome(Culture, Organe, Symptome, Candidats),
    questions_des_candidats(Candidats, Questions),
    collecter_reponses(Request, Questions, Reponses),
    construire_signes(Reponses, SignesObs),
    findall(Condition,
        ( member(P, Candidats),
          evidence_symptomatique(P, SignesObs),
          condition_favorable(P, Condition) ),
        CondBruts),
    sort(CondBruts, Conditions),
    findall(input([type(hidden), name(Q), value(R)]),
            member(Q-R, Reponses),
            Caches),
    nom_culture(Culture, NomC),
    format(atom(BackURL), '/questions?culture=~w&saison=~w&stade=~w&organe=~w&symptome=~w',
           [Culture, Saison, Stade, Organe, Symptome]),
    css_commun(CssHead),
    reply_html_page(
        title('SmartPhyto - Conditions favorables'),
        CssHead,
        \page_layout(
            [ h2('Étape 2 sur 2 : conditions et mode de production'),
              p([ 'Culture : ', strong(NomC) ]),
              form([method(get), action('/resultat')],
                   [ input([type(hidden), name(culture), value(Culture)]),
                     input([type(hidden), name(saison), value(Saison)]),
                     input([type(hidden), name(stade), value(Stade)]),
                     input([type(hidden), name(organe), value(Organe)]),
                     input([type(hidden), name(symptome), value(Symptome)])
                   | [ \cacher(Caches),
                       h2('Conditions favorables observées'),
                       \liste_conditions(Conditions),
                       h2('Mode de production'),
                       div(class('question'),
                           [ span(class('q-text'), 'Quel est votre mode de production ?'),
                             div(class('choice-group two'),
                                 [ \choix_radio(mode, conventionnel, 'Conventionnel', true),
                                   \choix_radio(mode, biologique, 'Biologique', false) ]) ]),
                       button([type(submit)], 'Voir le diagnostic final 🔍')
                     ] ]),
              div(class('btn-group'),
                  [ a([href(BackURL), class('btn btn-back')], '← Retour aux questions') ])
            ])
    ).

cacher(Champs) --> html(Champs).

% ---------------------------------------------------------------------
% LISTES DCG
% ---------------------------------------------------------------------

liste_questions([]) --> html(p('Aucune question disponible.')).
liste_questions([Q|Qs]) -->
    html(div(class('question'), \question_unique(Q))),
    liste_questions_suite(Qs).

liste_questions_suite([]) --> [].
liste_questions_suite([Q|Qs]) -->
    html(div(class('question'), \question_unique(Q))),
    liste_questions_suite(Qs).

question_unique(Q) -->
    { texte_question(Q, Texte) },
    html([ span(class('q-text'), Texte),
           div(class('choice-group'),
               [ \choix_radio(Q, oui,     '✅ Oui',          false),
                 \choix_radio(Q, non,     '❌ Non',          false),
                 \choix_radio(Q, inconnu, '❓ Je ne sais pas', true) ])
         ]).

% Bouton radio stylise : l'input est cache, le label sert de bouton.
choix_radio(Nom, Valeur, Texte, ParDefaut) -->
    { format(atom(Id), '~w__~w', [Nom, Valeur]),
      format(atom(Classe), 'choice choice-~w', [Valeur]),
      (   ParDefaut == true
      ->  Attrs = [type(radio), name(Nom), id(Id), value(Valeur), checked(checked)]
      ;   Attrs = [type(radio), name(Nom), id(Id), value(Valeur)]
      ) },
    html([ input(Attrs),
           label([for(Id), class(Classe)], Texte) ]).

liste_conditions([]) --> html(p('Aucune condition particulière à vérifier.')).
liste_conditions([C|Cs]) -->
    html(div(class('question'), \condition_unique(C))),
    liste_conditions_suite(Cs).

liste_conditions_suite([]) --> [].
liste_conditions_suite([C|Cs]) -->
    html(div(class('question'), \condition_unique(C))),
    liste_conditions_suite(Cs).

condition_unique(C) -->
    { ( texte_condition(C, Texte) -> true ; texte_lisible(C, Texte) ) },
    html([ span(class('q-text'), Texte),
           div(class('choice-group two'),
               [ \choix_radio(C, oui, '✅ Oui', false),
                 \choix_radio(C, non, '❌ Non', true) ])
         ]).

% ---------------------------------------------------------------------
% PAGE 5 : RESULTAT
% ---------------------------------------------------------------------

page_resultat(Request) :-
    http_parameters(Request,
        [ culture(Culture, [atom]),
          saison(Saison, [atom]),
          stade(Stade, [atom]),
          organe(Organe, [atom]),
          symptome(Symptome, [atom]),
          mode(Mode, [oneof([conventionnel, biologique]), default(conventionnel)]) ]),
    valider_contexte(Culture, Saison, Stade),
    candidats_symptome(Culture, Organe, Symptome, Candidats),
    questions_des_candidats(Candidats, Questions),
    findall(Condition,
        ( member(P, Candidats), condition_favorable(P, Condition) ),
        CondBruts),
    sort(CondBruts, Conditions),
    collecter_reponses(Request, Questions, Reponses),
    collecter_conditions_observees(Request, Conditions, CondObs),
    construire_signes(Reponses, Signes),
    resultats_candidats(Candidats, Reponses, Signes, CondObs, Saison, Stade, Resultats),
    nom_culture(Culture, NomC),
    ( saison(Saison, TexteSaison) -> true ; TexteSaison = Saison ),
    ( stade_culture(Stade, TexteStade) -> true ; TexteStade = Stade ),
    format(atom(BackURL), '/questions?culture=~w&saison=~w&stade=~w&organe=~w&symptome=~w', [Culture, Saison, Stade, Organe, Symptome]),
    css_commun(CssBase),
    css_cachet_pages(CssCachet),
    append(CssBase, CssCachet, CssHead),
    reply_html_page(
        title('SmartPhyto - Résultat'),
        CssHead,
        \page_layout(
            [ div([id('rapport-pdf')],   
                  [ h2('Rapport de diagnostic'),
                    div(class('badges'),
                        [ span(class(badge), [ '🌿 ', NomC ]),
                          span(class(badge), [ '📅 ', TexteSaison ]),
                          span(class(badge), [ '🌱 ', TexteStade ]) ]),
                    \afficher_carte_resultats(Resultats, Reponses, CondObs, Mode),
                    \bloc_pistes(Resultats, Reponses, CondObs),
                    \bloc_signature(Resultats)
                  ]),
              % L'avertissement est placé ici, il sera poussé en bas grâce au flexbox
              \avertissement_resultats(Resultats),
              div(class('btn-group'),
                  [ a([href(BackURL), class('btn btn-back')], '← Retour aux questions'),
                    button([type(button), class('btn btn-download'), onclick('window.print()')], '📥 Télécharger le PDF'),
                    a([href('/'), class('btn btn-restart')], '🔄 Refaire un test')
                  ])
            ])
    ).

% CSS d impression : cachet + numero de page dans la marge basse de
% CHAQUE page (marge de 24 mm reservee par @page). Fonctionne meme pour
% un rapport d une seule page. Necessite Chrome / Edge 131 ou plus recent.
css_cachet_pages([style(Css)]) :-
    % Date du jour, recalculee a chaque generation du rapport.
    get_time(T),
    format_time(atom(DateTxt), '%d/%m/%Y', T),
    (   trouver_image(signature, URL)
    ->  format(atom(Image),
            'background-image: url("~w"); background-size: auto 16mm; background-repeat: no-repeat; background-position: center 0.1mm;',
            [URL])
    ;   Image = ''
    ),
    format(atom(Cachet),
        '@bottom-right { content: "Rapport généré le ~w"; width: 44mm; margin-right: 8mm; padding-bottom: 3mm; vertical-align: bottom; text-align: center; font-size: 7pt; font-style: italic; color: #68776f; ~w }',
        [DateTxt, Image]),
    atomic_list_concat(
        [ '@media print { @page { ',
          Cachet,
          ' @bottom-center { content: "Page " counter(page) " / " counter(pages); font-size: 8pt; color: #68776f; } } }'
        ], Css).

% Cachet / signature SmartPhyto en bas du rapport (photos_KEMMISSA_Abdelghani_FADYL_Ismail/signature.png ou .jpg).
% Affiche pour tous les rapports, meme sans hypothese.
bloc_signature(_) -->
    { ( trouver_image(signature, U) -> URL = U ; URL = none ),
      get_time(T),
      format_time(atom(DateTxt), '%d/%m/%Y', T) },
    html(div(class('signature-bloc'),
             [ \image_cachet(URL),
               p(class('signature-date'), [ 'Rapport généré le ', DateTxt ]) ])).

image_cachet(none) --> [].
image_cachet(URL) -->
    { URL \== none },
    html(img([src(URL), class('signature-img'), alt('Cachet SmartPhyto')])).

% L'avertissement n'est affiche que s'il y a au moins une hypothese.
avertissement_resultats([]) --> [].
avertissement_resultats([_|_]) -->
    html(p(class('print-warning'),
           em('⚠️ Attention : ces hypothèses doivent être confirmées par un spécialiste. Le score et le CF ne sont pas des probabilités.'))).

collecter_reponses(Request, Questions, Reponses) :-
    findall(Q-Rep,
        ( member(Q, Questions),
          Param =.. [Q, RepAtom, [atom, default(inconnu)]],
          http_parameters(Request, [Param]),
          atom_to_term(RepAtom, Rep, _)
        ),
        Reponses).

collecter_conditions_observees(Request, Conditions, Observees) :-
    findall(C,
        ( member(C, Conditions),
          Param =.. [C, Val, [atom, default(non)]],
          http_parameters(Request, [Param]),
          Val == oui
        ),
        Observees).

afficher_carte_resultats([], _, _, _) -->
    html([ p('Aucun diagnostic suffisamment étayé.'),
           p('Vérifiez vos observations ou consultez un spécialiste.') ]).

afficher_carte_resultats(Resultats, Reponses, CondObs, Mode) -->
    html(h2('Hypothèses classées par niveau de confiance')),
    liste_cartes(Resultats, Reponses, CondObs, Mode).

liste_cartes(Resultats, Reponses, CondObs, Mode) -->
    liste_cartes(Resultats, 1, Reponses, CondObs, Mode).

liste_cartes([], _, _, _, _) --> [].
liste_cartes([Score-Probleme|Suite], Rang, Reponses, CondObs, Mode) -->
    carte_probleme(Probleme, Score, Rang, Reponses, CondObs, Mode),
    { Rang1 is Rang + 1 },
    liste_cartes(Suite, Rang1, Reponses, CondObs, Mode).

carte_probleme(Probleme, Score, Rang, Reponses, CondObs, Mode) -->
    { ( Rang =:= 1 -> ClasseCarte = 'probleme-card top' ; ClasseCarte = 'probleme-card' ),
      nom_probleme(Probleme, Nom),
      cycle_maladie(Probleme, Cycle),
      calculer_cf_probleme(Probleme, Reponses, CondObs, CF, _),
      format(atom(CFtxt), '~2f', [CF]),
      cf_vers_pourcentage(CF, CFpct),
      etiquette_cf(CF, Etiquette),
      format(atom(StyleWidth), 'width:~w%', [CFpct]),
      construire_signes(Reponses, SignesObs),
      signes_correspondants(Probleme, SignesObs, SignesOk),
      conditions_correspondantes(Probleme, CondObs, CondOk) },
    html(div(class(ClasseCarte),
        [ h3([ span(class(rang), Rang), Nom ]),
          div(class('cf-container'),
              [ span(class('cf-label'), [ 'Indice de confiance (MYCIN CF) : ', strong([class('cf-valeur')], CFtxt), ' - ', em(Etiquette) ]),
                div(class('cf-bar'),
                    div([class('cf-fill'), style(StyleWidth)], []))
              ]),
          p([ 'Score heuristique (departage) : ', strong(Score) ]),
          h4('Signes concordants'),
          \liste_textes(SignesOk),
          h4('Conditions favorables confirmées'),
          \liste_textes(CondOk),
          \photo_probleme(Probleme),
          h4('Cycle de la maladie'),
          div(class('cycle-box'), p(Cycle)),
          h4('Recommandations préventives'),
          \liste_reco(Probleme, recommandation_preventive),
          h4('Recommandations correctives'),
          \liste_reco(Probleme, recommandation_corrective),
          \bloc_traitement(Probleme, Mode),
          h4('Sources documentaires'),
          \liste_sources(Probleme)
        ])).

% --- LOGIQUE POUR 1 OU 2 IMAGES (JPG ET PNG) ---

trouver_image(Base, URL) :-
    format(atom(PathJpg), 'photos_KEMMISSA_Abdelghani_FADYL_Ismail/~w.jpg', [Base]),
    format(atom(URLJpg),  '/photos/~w.jpg', [Base]),
    format(atom(PathPng), 'photos_KEMMISSA_Abdelghani_FADYL_Ismail/~w.png', [Base]),
    format(atom(URLPng),  '/photos/~w.png', [Base]),
    (   exists_file(PathJpg) -> URL = URLJpg
    ;   exists_file(PathPng) -> URL = URLPng
    ;   fail
    ).

photo_probleme(Probleme) -->
    { 
      format(atom(B0), '~w', [Probleme]),
      format(atom(B1), '~w_1', [Probleme]),
      format(atom(B2), '~w_2', [Probleme]),
      
      findall(U, (member(B, [B0, B1, B2]), trouver_image(B, U)), URLs),
      ( URLs == [] -> Fallback = oui ; Fallback = non )
    },
    ( { Fallback == oui } ->
        html(p(class('photo-missing'), 'Photos non disponibles pour ce problème.'))
    ;   html(div(class('photo-container'), \liste_images(URLs)))
    ).

liste_images([]) --> [].
liste_images([URL|URLs]) -->
    html(img([src(URL), class(photo), alt('Photo du problème')])),
    liste_images(URLs).

liste_reco(Probleme, Pred) -->
    { findall(R, call(Pred, Probleme, R), Recos) },
    html(ul([], \liste_reco_items(Recos))).

liste_reco_items([]) --> [].
liste_reco_items([R|Rs]) -->
    { ( texte_recommandation(R, Txt) -> true ; Txt = R ) },
    html(li(Txt)),
    liste_reco_items(Rs).

liste_sources(Probleme) -->
    { sources_du_probleme(Probleme, Srcs) },
    html(ul(class('sources'), \liste_sources_items(Srcs))).

liste_sources_items([]) --> [].
liste_sources_items([source(_, Org, Titre, URL)|Suite]) -->
    html(li([ strong(Titre), ' - ', em(Org), ' - ', a([href(URL), target('_blank')], URL) ])),
    liste_sources_items(Suite).

% ---------------------------------------------------------------------
% AJOUTS : validation, textes, traitement par mode, pistes
% ---------------------------------------------------------------------
valider_contexte(Culture, Saison, Stade) :-
    (   culture(Culture, _), saison(Saison, _), stade_culture(Stade, _)
    ->  true
    ;   throw(http_reply(bad_request('Parametres invalides : culture, saison ou stade inconnus.')))
    ).

liste_textes(Elements) -->
    { findall(li(T), ( member(E, Elements), texte_lisible(E, T) ), Items0),
      (   Items0 == [] -> Items = [li('Aucun element')] ; Items = Items0 ) },
    html(ul(Items)).

bloc_traitement(Probleme, Mode) -->
    { traitement_ou_defaut(Probleme, Mode, Mesures, Delai),
      findall(li(M), member(M, Mesures), ItemsM),
      findall(li(P), precaution(Mode, P), ItemsP) },
    html([ h4(['Plan de traitement (mode ', Mode, ')']),
           ul(ItemsM),
           p([ strong('Délai avant récolte : '), Delai ]),
           h4('Précautions d emploi'),
           ul(ItemsP) ]).

bloc_pistes(Resultats, Reponses, CondObs) -->
    { pistes_observations(Resultats, Reponses, CondObs, Pistes) }, !,
    html(div(class('cycle-box'),
        [ h4('Diagnostic incertain : observations à effectuer'),
          \liste_pistes(Pistes),
          p(strong('En cas de doute persistant, envoyez un échantillon (plante, racines ou sol) à un laboratoire de phytopathologie.')) ])).
bloc_pistes(_, _, _) --> [].

liste_pistes([]) --> [].
liste_pistes([Nom-Obs|Suite]) -->
    { findall(li(O), member(O, Obs), Items) },
    html([ h4(Nom), ul(Items) ]),
    liste_pistes(Suite).