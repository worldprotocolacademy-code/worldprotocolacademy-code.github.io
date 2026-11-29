<!DOCTYPE html>
<html lang="fr" dir="ltr">
<head>
<script defer src="/scripts/wpa-analytics.js?v=20260909-2"></script>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><span data-no-i18n="true" translate="no">World Protocol Academy</span> | ACADÉMIE MONDIALE DU PROTOCOLE</title>
    <meta name="description" content="World Protocol Academy est une plateforme numérique indépendante d'éducation, de recherche et d'auteur axée sur le protocole, la diplomatie, la sécurité, la communication institutionnelle et l'apprentissage assisté par IA. En phase de développement, de test et de pilotage — 2026。">
    <link href="https://fonts.googleapis.com/css2?family=Noto+Sans:wght@300;400;500;600;700&family=Noto+Sans+SC:wght@300;400;500;600;700&family=Noto+Sans+Arabic:wght@300;400;500;600;700&family=Noto+Sans+Devanagari:wght@300;400;500;600;700&family=Playfair+Display:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --gold: #c9a227; --gold-light: #e0c158; --dark: #0a0e1a;
            --dark-secondary: #121829; --text: #e0e0e0; --text-muted: #8892a8;
            --border: rgba(201, 162, 39, 0.3); --card-bg: rgba(18, 24, 41, 0.8);
        }
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Noto Sans', sans-serif; background: var(--dark); color: var(--text); line-height: 1.6; overflow-x: hidden; }
        .container { max-width: 1200px; margin: 0 auto; padding: 0 20px; }
        .top-bar { background: linear-gradient(135deg, var(--dark-secondary) 0%, var(--dark) 100%); border-bottom: 1px solid var(--border); padding: 8px 0; text-align: center; font-size: 11px; letter-spacing: 1px; }
        .top-bar .gold { color: var(--gold); }
        .phase-bar { background: rgba(201, 162, 39, 0.1); border: 1px solid var(--border); border-radius: 20px; padding: 6px 20px; display: inline-block; margin: 8px 0; font-size: 11px; font-weight: 600; letter-spacing: 1.5px; }
        .disclaimer-bar { background: rgba(255, 80, 80, 0.08); border: 1px solid rgba(255, 80, 80, 0.2); border-radius: 8px; padding: 10px 16px; margin: 8px auto; max-width: 900px; font-size: 10px; color: #c08080; line-height: 1.5; }
        nav { background: rgba(10, 14, 26, 0.95); backdrop-filter: blur(10px); border-bottom: 1px solid var(--border); position: sticky; top: 0; z-index: 100; }
        .nav-inner { display: flex; align-items: center; justify-content: space-between; padding: 12px 0; flex-wrap: wrap; gap: 10px; }
        .logo { font-family: 'Playfair Display', serif; font-size: 22px; font-weight: 600; color: var(--gold); text-decoration: none; display: flex; align-items: center; gap: 10px; }
        .nav-links { display: flex; gap: 6px; flex-wrap: wrap; align-items: center; }
        .nav-links a { color: var(--text); text-decoration: none; font-size: 12px; font-weight: 500; padding: 6px 12px; border-radius: 6px; transition: all 0.3s; white-space: nowrap; }
        .nav-links a:hover { background: rgba(201, 162, 39, 0.15); color: var(--gold); }
        .lang-select { background: rgba(201, 162, 39, 0.1); border: 1px solid var(--border); color: var(--gold); padding: 6px 12px; border-radius: 6px; font-size: 12px; cursor: pointer; }
        .hero { padding: 60px 0; background: linear-gradient(135deg, var(--dark) 0%, var(--dark-secondary) 50%, var(--dark) 100%); position: relative; overflow: hidden; }
        .hero::before { content: ''; position: absolute; top: -50%; right: -20%; width: 600px; height: 600px; background: radial-gradient(circle, rgba(201, 162, 39, 0.08) 0%, transparent 70%); border-radius: 50%; }
        .hero-inner { display: grid; grid-template-columns: 1fr 1fr; gap: 60px; align-items: center; }
        .hero h1 { font-family: 'Playfair Display', serif; font-size: 42px; line-height: 1.2; margin-bottom: 20px; }
        .hero h1 .gold { color: var(--gold); font-style: italic; }
        .hero p { color: var(--text-muted); font-size: 16px; margin-bottom: 30px; max-width: 500px; }
        .hero-buttons { display: flex; gap: 15px; flex-wrap: wrap; }
        .btn { padding: 12px 28px; border-radius: 8px; font-size: 13px; font-weight: 600; letter-spacing: 0.5px; text-decoration: none; transition: all 0.3s; border: none; cursor: pointer; display: inline-block; }
        .btn-primary { background: var(--gold); color: var(--dark); }
        .btn-primary:hover { background: var(--gold-light); transform: translateY(-2px); }
        .btn-secondary { background: transparent; color: var(--gold); border: 1px solid var(--border); }
        .btn-secondary:hover { background: rgba(201, 162, 39, 0.1); }
        .arch-panel { background: var(--card-bg); border: 1px solid var(--border); border-radius: 16px; padding: 30px; }
        .arch-panel h3 { color: var(--gold); font-size: 14px; margin-bottom: 20px; letter-spacing: 2px; text-transform: uppercase; }
        .arch-item { padding: 14px 0; border-bottom: 1px solid rgba(255,255,255,0.05); }
        .arch-item:last-child { border-bottom: none; }
        .arch-item-title { font-weight: 600; font-size: 13px; letter-spacing: 1px; text-transform: uppercase; color: var(--gold); margin-bottom: 4px; }
        .arch-item-desc { font-size: 12px; color: var(--text-muted); }
        .stats { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; margin: 40px 0; }
        .stat { text-align: center; padding: 20px; }
        .stat-number { font-size: 36px; font-weight: 700; color: var(--gold); font-family: 'Playfair Display', serif; }
        .stat-label { font-size: 12px; color: var(--text-muted); margin-top: 8px; text-transform: uppercase; letter-spacing: 1px; }
        .section { padding: 60px 0; }
        .section-alt { background: linear-gradient(135deg, #0d1321 0%, #121829 100%); }
        .section-header { margin-bottom: 40px; }
        .section-header h2 { font-family: 'Playfair Display', serif; font-size: 32px; margin-bottom: 12px; }
        .section-header p { color: var(--text-muted); max-width: 600px; }
        .section-label { color: var(--gold); font-size: 11px; letter-spacing: 3px; text-transform: uppercase; margin-bottom: 12px; display: block; }
        .cards { display: grid; grid-template-columns: repeat(auto-fit, minmax(260px, 1fr)); gap: 20px; }
        .card { background: var(--card-bg); border: 1px solid var(--border); border-radius: 12px; padding: 28px; transition: all 0.3s; }
        .card:hover { transform: translateY(-4px); border-color: var(--gold); }
        .card h3 { font-size: 18px; margin-bottom: 10px; }
        .card p { font-size: 13px; color: var(--text-muted); margin-bottom: 16px; }
        .program-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 20px; margin-top: 30px; }
        .program-card { background: var(--card-bg); border: 1px solid var(--border); border-radius: 12px; padding: 28px; border-left: 3px solid var(--gold); }
        .program-card h4 { font-size: 16px; margin-bottom: 8px; color: var(--gold); }
        .program-card p { font-size: 13px; color: var(--text-muted); }
        .tiers { display: grid; grid-template-columns: repeat(4, 1fr); gap: 20px; }
        .tier { background: var(--card-bg); border: 1px solid var(--border); border-radius: 12px; padding: 28px; text-align: center; }
        .tier.featured { border-color: var(--gold); background: rgba(201, 162, 39, 0.05); }
        .tier-badge { display: inline-block; background: rgba(201, 162, 39, 0.15); color: var(--gold); padding: 4px 12px; border-radius: 20px; font-size: 10px; letter-spacing: 1px; text-transform: uppercase; margin-bottom: 12px; }
        .tier h3 { font-size: 18px; margin-bottom: 8px; }
        .tier .price { font-size: 32px; font-weight: 700; color: var(--gold); font-family: 'Playfair Display', serif; margin: 12px 0; }
        .tier ul { list-style: none; text-align: left; margin: 16px 0; }
        .tier ul li { font-size: 13px; color: var(--text-muted); padding: 6px 0; padding-left: 20px; position: relative; }
        .tier ul li::before { content: '✓'; position: absolute; left: 0; color: var(--gold); }
        .pub-grid { display: grid; grid-template-columns: repeat(2, 1fr); gap: 24px; }
        .pub-card { background: var(--card-bg); border: 1px solid var(--border); border-radius: 12px; padding: 32px; display: flex; flex-direction: column; justify-content: space-between; min-height: 200px; }
        .pub-card h3 { font-size: 22px; margin-bottom: 12px; }
        .pub-card .pub-stats { display: flex; gap: 24px; margin: 16px 0; }
        .pub-card .pub-stat { text-align: center; }
        .pub-card .pub-stat-number { font-size: 28px; font-weight: 700; color: var(--gold); }
        .pub-card .pub-stat-label { font-size: 11px; color: var(--text-muted); text-transform: uppercase; }
        .card-link { color: var(--gold); text-decoration: none; font-size: 12px; font-weight: 600; letter-spacing: 0.5px; }
        .card-link:hover { text-decoration: underline; }
        footer { background: var(--dark-secondary); border-top: 1px solid var(--border); padding: 40px 0 20px; text-align: center; }
        footer .footer-links { display: flex; justify-content: center; gap: 30px; margin-bottom: 20px; flex-wrap: wrap; }
        footer a { color: var(--text-muted); text-decoration: none; font-size: 13px; transition: color 0.3s; }
        footer a:hover { color: var(--gold); }
        footer p { color: var(--text-muted); font-size: 12px; }
        
        @media (max-width: 768px) {
            .hero-inner { grid-template-columns: 1fr; } .hero h1 { font-size: 28px; } .stats { grid-template-columns: repeat(2, 1fr); }
            .tiers { grid-template-columns: 1fr; } .program-grid { grid-template-columns: 1fr; } .pub-grid { grid-template-columns: 1fr; }
            .nav-links { display: none; }
        }
    </style>
    <script defer src="/scripts/wpa-translation-language-switch.js?v=20260919-1"></script>
</head>
<body>
    <div class="top-bar">
        <div class="container">
            <span class="gold">ACADÉMIE MONDIALE DU PROTOCOLE</span> — <span data-no-i18n="true" translate="no">World Protocol Academy</span><br>
            <small style="color: var(--text-muted);">Institut du Protocole, de la Diplomatie, de la Communication Publique et des Études de Sécurité</small>
            <div><span class="phase-bar">PHASE DE DÉVELOPPEMENT, DE TEST ET DE PILOTAGE — 2026</span></div>
            <div class="disclaimer-bar"><span data-no-i18n="true" translate="no">WPA</span> WPA n'est pas une université, une institution gouvernementale, un organisme d'accréditation, une académie enregistrée ou un établissement délivrant des diplômes. Les certificats WPA sont des dossiers professionnels/non universitaires et ne sont pas des diplômes académiques, des licences professionnelles ou une reconnaissance automatique par des institutions tierces.</div>
            <small style="color: var(--text-muted); font-size: 10px;">Plateforme créée par l'auteur · Soutenue par des publications · Assistée par IA · <span data-no-i18n="true" translate="no">WPAWS</span> · <span data-no-i18n="true" translate="no">WPA Card</span> · Partenariats et avantages membres</small>
        </div>
    </div>
    <nav>
        <div class="container">
            <div class="nav-inner">
                <a href="./index.html" class="logo">
                    <span style="font-size: 28px;">W</span>
                    <span style="font-size: 11px; line-height: 1.2; color: var(--text-muted);">
                        <span data-no-i18n="true" translate="no">World Protocol Academy</span><br>
                        <span style="color: var(--gold);">ACADÉMIE MONDIALE DU PROTOCOLE</span>
                    </span>
                </a>
                <div class="nav-links">
                    <a href="#about">À propos</a>
                    <a href="#programs">Programmes</a>
                    <a href="#certification">Certification</a>
                    <a href="#publications">Publications</a>
                    <a href="#membership">Adhésion</a>
                    <a href="./institute.html">Institut</a>
                </div>
                <select class="lang-select" data-wpa-language-page="index">
                    <option value="zh" >中文</option>
                    <option value="ru" >Русский</option>
                    <option value="hi" >हिन्दी</option>
                    <option value="af" >Afrikaans</option>
                    <option value="ar" >العربية</option>
                    <option value="fr" selected>Français</option>
                    <option value="de" >Deutsch</option>
                    <option value="it" >Italiano</option>
                    <option value="sq" >Shqip</option>
                    <option value="sr" >Српски</option>
                </select>
            </div>
        </div>
    </nav>
    <section class="hero" id="about">
        <div class="container">
            <div class="hero-inner">
                <div>
                    <span class="section-label">Plateforme numérique indépendante d'éducation · Plateforme professionnelle · Perspective globale</span>
                    <h1>Académie Mondiale du Protocole<br><span class="gold"><span data-no-i18n="true" translate="no">World Protocol Academy</span></span></h1>
                    <p>World Protocol Academy est une plateforme numérique indépendante d'éducation, de recherche et d'auteur axée sur le protocole, la diplomatie, la sécurité, la communication institutionnelle et l'apprentissage assisté par IA. En phase de développement, de test et de pilotage — 2026。</p>
                    <div class="hero-buttons">
                        <a href="#programs" class="btn btn-primary">Explorer l'Académie</a>
                        <a href="#" class="btn btn-secondary" data-no-i18n="true" translate="no">Rencontrez Virtual Sande</a>
                        <a href="#" class="btn btn-secondary" data-no-i18n="true" translate="no">Ouvrir WPAWS</a>
                    </div>
                </div>
                <div class="arch-panel">
                    <h3><span data-no-i18n="true" translate="no">WPA</span> Architecture de base WPA</h3>
                    <div class="arch-item"><div class="arch-item-title">Couche académique</div><div class="arch-item-desc">programmes, modules et niveaux d'apprentissage structurés</div></div>
                    <div class="arch-item"><div class="arch-item-title">Certification</div><div class="arch-item-desc">évaluation, progression et accréditations vérifiées</div></div>
                    <div class="arch-item"><div class="arch-item-title">Couche IA</div><div class="arch-item-desc" data-no-i18n="true" translate="no">Virtual Sande, questions et réponses, révision</div></div>
                    <div class="arch-item"><div class="arch-item-title">Publications</div><div class="arch-item-desc">livres, travaux et autorité soutenue par la recherche</div></div>
                    <div class="arch-item"><div class="arch-item-title">Couche institutionnelle</div><div class="arch-item-desc">ministères, ambassades, universités</div></div>
                    <div class="arch-item"><div class="arch-item-title">Couche des formateurs</div><div class="arch-item-desc">formation des formateurs et niveau consultant</div></div>
                    <div class="arch-item"><div class="arch-item-title">Couche de revenus</div><div class="arch-item-desc">adhésion, avantages des partenariats et logique de croissance durable</div></div>
                </div>
            </div>
        </div>
    </section>
    <section class="section section-alt">
        <div class="container">
            <div class="stats">
                <div class="stat"><div class="stat-number">25</div><div class="stat-label">Publications</div></div>
                <div class="stat"><div class="stat-number">19</div><div class="stat-label">Travaux scientifiques</div></div>
                <div class="stat"><div class="stat-number">25+</div><div class="stat-label">années d'expérience</div></div>
                <div class="stat"><div class="stat-number">2</div><div class="stat-label">Langues de base · macédonien + anglais</div></div>
            </div>
        </div>
    </section>
    <section class="section" id="programs">
        <div class="container">
            <div class="section-header">
                <span class="section-label">Familles de programmes et orientations principales</span>
                <h2>Livraison flexible, structure sérieuse。</h2>
                <p>Quatre niveaux de certification clairs : de la préparation de base à la compétence professionnelle et de formateur avancée。</p>
            </div>
            <div class="program-grid">
                <div class="program-card">
                    <h4 data-no-i18n="true" translate="no">Foundation → Professional → Advanced → Trainer</h4>
                    <p>Quatre niveaux de certification clairs : de la préparation de base à la compétence professionnelle et de formateur avancée。</p>
                </div>
                <div class="program-card">
                    <h4>Évaluation, certification et formats</h4>
                    <p>4 niveaux de certification clairs : Réussi · Mention · Haute Mention。Structure de certification prête pour la vérification।</p>
                </div>
                <div class="program-card">
                    <h4 data-no-i18n="true" translate="no">WPA Free · Pro · Academic Pro · Institutionnel</h4>
                    <p>Logique de vérification QR-first।Couche d'accès, de statut et d'avantages futurs।</p>
                </div>
                <div class="program-card">
                    <h4>Formats de formation</h4>
                    <p>En ligne en direct · Rythme autonome · Intensif en direct · Groupes institutionnels</p>
                </div>
            </div>
        </div>
    </section>
    <section class="section section-alt">
        <div class="container">
            <div class="section-header">
                <span class="section-label">Formats de formation</span>
                <h2>Livraison flexible, structure sérieuse。</h2>
            </div>
            <div class="cards">
                <div class="card"><h3>En ligne en direct</h3><p>Sessions virtuelles structurées et formats de master-classe।</p></div>
                <div class="card"><h3>Rythme autonome</h3><p>Modules numériques indépendants avec révision assistée par IA।</p></div>
                <div class="card"><h3>Intensif en direct</h3><p>Programmes de style exécutif ciblés।</p></div>
                <div class="card"><h3>Groupes institutionnels</h3><p>Formations sur mesure pour ministères, ambassades et équipes।</p></div>
            </div>
        </div>
    </section>
    <section class="section" id="membership">
        <div class="container">
            <div class="section-header">
                <span class="section-label">Accès et adhésion</span>
                <h2>Choisissez votre niveau।</h2>
                <p>Les prix ne seront activés qu'après la mise en place du cadre juridique, de paiement et éthique approprié।</p>
            </div>
            <div class="tiers">
                <div class="tier">
                    <div class="tier-badge" data-no-i18n="true" translate="no">Free</div>
                    <h3>Accès de base</h3>
                    <div class="price" data-no-i18n="true" translate="no">Free</div>
                    <p style="font-size: 13px; color: var(--text-muted);">Pour les définitions de base et l'introduction।</p>
                    <ul><li>Réponses courtes du bot</li><li>Leçons et concepts de base</li><li>Aperçu des parcours d'apprentissage</li></ul>
                    <a href="#" class="btn btn-secondary" style="width: 100%;">Commencer gratuitement</a>
                </div>
                <div class="tier featured">
                    <div class="tier-badge" data-no-i18n="true" translate="no">WPA Pro</div>
                    <h3>Niveau professionnel</h3>
                    <div class="price">Niveau professionnel</div>
                    <p style="font-size: 13px; color: var(--text-muted);">Leçons premium et préparation avancée।</p>
                    <ul><li>Réponses plus longues et plus précises</li><li>Leçons et concepts de base</li><li>Scénarios d'entraînement</li></ul>
                    <a href="#" class="btn btn-primary" style="width: 100%;">Contactez pour Pro</a>
                </div>
                <div class="tier">
                    <div class="tier-badge" data-no-i18n="true" translate="no">Academic Pro</div>
                    <h3>Niveau académique</h3>
                    <div class="price">Niveau académique</div>
                    <p style="font-size: 13px; color: var(--text-muted);">Pour les étudiants et les chercheurs।</p>
                    <ul><li>Parcours de leçons avancés</li><li>Préparation aux certificats</li><li data-no-i18n="true" translate="no">Virtual Sande Académique</li></ul>
                    <a href="#" class="btn btn-secondary" style="width: 100%;">Contactez pour Academic</a>
                </div>
                <div class="tier">
                    <div class="tier-badge">Exécutif / Institutionnel</div>
                    <h3>Exécutif / Institutionnel</h3>
                    <div class="price">Exécutif / Institutionnel</div>
                    <p style="font-size: 13px; color: var(--text-muted);">Pour les ministères, ambassades et équipes।</p>
                    <ul><li>Forfaits de formation sur mesure</li><li data-no-i18n="true" translate="no">TIER_EXEC_F2</li><li>Partenariats annuels</li></ul>
                    <a href="#" class="btn btn-primary" style="width: 100%;">Demander une offre</a>
                </div>
            </div>
            <div style="margin-top: 30px; padding: 20px; background: rgba(201, 162, 39, 0.05); border: 1px solid var(--border); border-radius: 12px;">
                <h4 style="font-size: 14px; color: var(--gold); margin-bottom: 8px;">Modes de paiement: Options de paiement disponibles</h4>
                <p style="font-size: 12px; color: var(--text-muted);">Les modes de paiement seront publiés après activation du cadre juridique et de paiement. Aucun lien de paiement actif pour le moment।</p>
            </div>
        </div>
    </section>
    <section class="section section-alt" id="publications">
        <div class="container">
            <div class="section-header">
                <span class="section-label">Publications</span>
                <h2>La base intellectuelle de WPA।</h2>
            </div>
            <div class="pub-grid">
                <div class="pub-card">
                    <div>
                        <h3>Livres et monographies</h3>
                        <p style="color: var(--text-muted); font-size: 14px;">[[WPA:books]] monographies et manuels, [[WPA:dissertation]] thèse de doctorat, [[WPA:papers]] travaux scientifiques et contributions — [[WPA:academic]] publications au total।</p>
                    </div>
                    <div class="pub-stats">
                        <div class="pub-stat"><div class="pub-stat-number">[[WPA:books]]</div><div class="pub-stat-label">monographies</div></div>
                        <div class="pub-stat"><div class="pub-stat-number">[[WPA:dissertation]]</div><div class="pub-stat-label">thèse de doctorat</div></div>
                        <div class="pub-stat"><div class="pub-stat-number">[[WPA:papers]]</div><div class="pub-stat-label">travaux scientifiques</div></div>
                    </div>
                    <a href="#" class="card-link">Parcourir la bibliographie →</a>
                </div>
                <div class="pub-card">
                    <div>
                        <h3>Travaux scientifiques</h3>
                        <p style="color: var(--text-muted); font-size: 14px;">[[WPA:papers]] travaux scientifiques et contributions avec accès PDF ouvert।</p>
                    </div>
                    <div class="pub-stats">
                        <div class="pub-stat"><div class="pub-stat-number">[[WPA:papers]]</div><div class="pub-stat-label">travaux scientifiques</div></div>
                        <div class="pub-stat"><div class="pub-stat-number" data-no-i18n="true" translate="no">PDF</div><div class="pub-stat-label">Open Access</div></div>
                    </div>
                    <a href="#" class="card-link">Ouvrir les travaux →</a>
                </div>
            </div>
        </div>
    </section>
    <section class="section" style="text-align: center; padding: 80px 0;">
        <div class="container">
            <h2 style="font-family: 'Playfair Display', serif; font-size: 32px; margin-bottom: 16px;">Nous construisons une académie mondiale — avec structure, dignité et direction claire।</h2>
            <p style="color: var(--text-muted); max-width: 600px; margin: 0 auto;">Les phases suivantes ajouteront des pages dédiées pour les programmes, la certification, l'assistant IA et les parcours d'apprentissage structurés।</p>
        </div>
    </section>
    <footer>
        <div class="container">
            <div class="disclaimer-bar" style="margin-bottom: 20px;"><span data-no-i18n="true" translate="no">WPA</span> WPA n'est pas une université, une institution gouvernementale, un organisme d'accréditation, une académie enregistrée ou un établissement délivrant des diplômes. Les certificats WPA sont des dossiers professionnels/non universitaires et ne sont pas des diplômes académiques, des licences professionnelles ou une reconnaissance automatique par des institutions tierces.</div>
            <div class="footer-links">
                <a href="#">Politique de confidentialité</a>
                <a href="#">Conditions d'utilisation</a>
                <a href="#">Contact</a>
            </div>
            <p>© 2026 <span data-no-i18n="true" translate="no">World Protocol Academy</span>. Tous droits réservés।</p>
        </div>
    </footer>
    <script>
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) target.scrollIntoView({ behavior: 'smooth' });
            });
        });
    </script>
</body>
</html>