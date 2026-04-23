<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page contentType="text/html" pageEncoding="UTF-8" import="co.sena.cimm.adso.registraduria.dao.*"%>
<%
    if (request.getAttribute("totalCiudadanos") == null) {
        try {
            request.setAttribute("totalCiudadanos", new CiudadanoDAOImpl().contar());
            request.setAttribute("totalMesas", new MesaDAOImpl().contar());
            request.setAttribute("totalZonas", new ZonaDAOImpl().contar());
        } catch (Exception e) {
            request.setAttribute("totalCiudadanos", 0);
            request.setAttribute("totalMesas", 0);
            request.setAttribute("totalZonas", 0);
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Portal Registraduría | Consulta Pública</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
        <link href="https://fonts.googleapis.com/css2?family=Source+Serif+4:wght@400;600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
        <script src="https://www.google.com/recaptcha/api.js" async defer></script>
        <style>
            :root {
                --gov-blue: #002855;
                --gov-mid: #0a3d6b;
                --gov-accent: #0f62a8;
                --gov-gold: #c8a84b;
                --gov-gold-light: #e8cb7a;
                --gov-light: #f0f4f9;
                --gov-white: #ffffff;
                --shadow-card: 0 4px 24px rgba(0,40,85,0.10);
            }

            * {
                box-sizing: border-box;
            }

            body {
                background-color: var(--gov-light);
                font-family: 'DM Sans', system-ui, sans-serif;
                overflow-x: hidden;
            }

            /* ─── NAVBAR ─── */
            .navbar {
                background: var(--gov-blue) !important;
                border-bottom: 2px solid var(--gov-gold);
                padding: 14px 0;
                position: sticky;
                top: 0;
                z-index: 1000;
                animation: slideDown 0.6s ease both;
            }
            @keyframes slideDown {
                from {
                    transform: translateY(-100%);
                    opacity: 0;
                }
                to   {
                    transform: translateY(0);
                    opacity: 1;
                }
            }
            .navbar-brand {
                font-family: 'Source Serif 4', Georgia, serif;
                font-size: 1.2rem;
                letter-spacing: 0.02em;
                color: white !important;
            }
            .navbar-brand i {
                color: var(--gov-gold);
            }

            .navbar .btn-warning {
                background: var(--gov-gold);
                border: none;
                color: var(--gov-blue);
                font-weight: 600;
                font-size: 0.82rem;
                letter-spacing: 0.04em;
                transition: background 0.2s, transform 0.2s, box-shadow 0.2s;
            }
            .navbar .btn-warning:hover {
                background: var(--gov-gold-light);
                transform: translateY(-1px);
                box-shadow: 0 4px 14px rgba(200,168,75,0.4);
            }

            /* ─── HERO ─── */
            .hero {
                position: relative;
                background: linear-gradient(150deg, var(--gov-blue) 0%, var(--gov-mid) 50%, var(--gov-accent) 100%);
                color: white;
                padding: 80px 0 90px;
                overflow: hidden;
            }

            /* Animated background grid */
            .hero::before {
                content: '';
                position: absolute;
                inset: 0;
                background-image:
                    linear-gradient(rgba(200,168,75,0.06) 1px, transparent 1px),
                    linear-gradient(90deg, rgba(200,168,75,0.06) 1px, transparent 1px);
                background-size: 48px 48px;
                animation: gridDrift 20s linear infinite;
            }
            @keyframes gridDrift {
                from {
                    background-position: 0 0;
                }
                to   {
                    background-position: 48px 48px;
                }
            }

            /* Radial glow accent */
            .hero::after {
                content: '';
                position: absolute;
                top: -60px;
                right: -60px;
                width: 400px;
                height: 400px;
                background: radial-gradient(circle, rgba(200,168,75,0.15) 0%, transparent 70%);
                animation: pulse 6s ease-in-out infinite;
            }
            @keyframes pulse {
                0%, 100% {
                    transform: scale(1);
                    opacity: 0.7;
                }
                50%       {
                    transform: scale(1.2);
                    opacity: 1;
                }
            }

            .hero .container {
                position: relative;
                z-index: 1;
            }

            .hero-badge {
                display: inline-block;
                background: rgba(200,168,75,0.18);
                border: 1px solid rgba(200,168,75,0.45);
                color: var(--gov-gold-light);
                font-size: 0.72rem;
                font-weight: 600;
                letter-spacing: 0.12em;
                text-transform: uppercase;
                padding: 5px 16px;
                border-radius: 100px;
                margin-bottom: 20px;
                animation: fadeUp 0.7s 0.2s ease both;
            }

            .hero h1 {
                font-family: 'Source Serif 4', Georgia, serif;
                font-size: clamp(1.9rem, 4vw, 2.8rem);
                font-weight: 700;
                line-height: 1.2;
                animation: fadeUp 0.7s 0.35s ease both;
            }

            .hero .lead {
                font-size: 1rem;
                opacity: 0.72;
                animation: fadeUp 0.7s 0.5s ease both;
            }

            @keyframes fadeUp {
                from {
                    transform: translateY(24px);
                    opacity: 0;
                }
                to   {
                    transform: translateY(0);
                    opacity: 1;
                }
            }

            /* ─── FORM CARD ─── */
            .consulta-card {
                background: white;
                border-radius: 16px;
                padding: 36px 32px;
                box-shadow: 0 20px 60px rgba(0,40,85,0.25);
                border-top: 4px solid var(--gov-gold);
                animation: fadeUp 0.7s 0.65s ease both;
                transition: box-shadow 0.3s;
            }
            .consulta-card:hover {
                box-shadow: 0 28px 70px rgba(0,40,85,0.32);
            }

            .consulta-card .form-control {
                border: 1.5px solid #d0dae8;
                border-radius: 10px;
                font-size: 1.05rem;
                padding: 14px 18px;
                transition: border-color 0.25s, box-shadow 0.25s;
                color: var(--gov-blue);
                letter-spacing: 0.06em;
            }
            .consulta-card .form-control:focus {
                border-color: var(--gov-accent);
                box-shadow: 0 0 0 3px rgba(15,98,168,0.12);
                outline: none;
            }
            .consulta-card .form-control::placeholder {
                color: #a0b0c8;
                letter-spacing: 0;
            }

            .btn-consultar {
                background: linear-gradient(135deg, var(--gov-accent) 0%, var(--gov-blue) 100%);
                border: none;
                color: white;
                font-size: 0.95rem;
                font-weight: 600;
                letter-spacing: 0.08em;
                padding: 14px;
                border-radius: 10px;
                position: relative;
                overflow: hidden;
                transition: transform 0.2s, box-shadow 0.2s;
            }
            .btn-consultar::after {
                content: '';
                position: absolute;
                inset: 0;
                background: linear-gradient(135deg, rgba(255,255,255,0.12), transparent);
            }
            .btn-consultar:hover {
                transform: translateY(-2px);
                box-shadow: 0 8px 24px rgba(15,98,168,0.38);
                color: white;
            }
            .btn-consultar:active {
                transform: translateY(0);
            }

            /* Shimmer on btn */
            .btn-consultar .shimmer {
                position: absolute;
                top: 0;
                left: -100%;
                width: 60%;
                height: 100%;
                background: linear-gradient(90deg, transparent, rgba(255,255,255,0.18), transparent);
                animation: shimmer 3s infinite;
            }
            @keyframes shimmer {
                0%   {
                    left: -100%;
                }
                60%, 100% {
                    left: 160%;
                }
            }

            .form-label-small {
                font-size: 0.72rem;
                font-weight: 600;
                letter-spacing: 0.1em;
                text-transform: uppercase;
                color: #7a8fa8;
                margin-bottom: 8px;
                display: block;
                text-align: left;
            }

            .divider-text {
                position: relative;
                text-align: center;
                color: #a0b0c8;
                font-size: 0.78rem;
                letter-spacing: 0.05em;
                margin: 18px 0;
            }
            .divider-text::before, .divider-text::after {
                content: '';
                position: absolute;
                top: 50%;
                width: 38%;
                height: 1px;
                background: #e2e8f0;
            }
            .divider-text::before {
                left: 0;
            }
            .divider-text::after  {
                right: 0;
            }

            /* ─── STATS ─── */
            .stats-section {
                padding: 64px 0 72px;
            }

            .section-label {
                font-size: 0.72rem;
                font-weight: 700;
                letter-spacing: 0.14em;
                text-transform: uppercase;
                color: var(--gov-gold);
                margin-bottom: 6px;
            }

            .section-title {
                font-family: 'Source Serif 4', Georgia, serif;
                font-size: 1.7rem;
                font-weight: 700;
                color: var(--gov-blue);
                margin-bottom: 40px;
            }

            .stat-card {
                background: white;
                border: none;
                border-radius: 14px;
                padding: 28px 24px;
                box-shadow: var(--shadow-card);
                position: relative;
                overflow: hidden;
                transition: transform 0.28s ease, box-shadow 0.28s ease;
                opacity: 0;
                transform: translateY(32px);
            }
            .stat-card.visible {
                opacity: 1;
                transform: translateY(0);
                transition: opacity 0.55s ease, transform 0.55s ease, box-shadow 0.28s ease;
            }
            .stat-card:hover {
                transform: translateY(-5px);
                box-shadow: 0 12px 36px rgba(0,40,85,0.14);
            }

            .stat-card .accent-bar {
                position: absolute;
                top: 0;
                left: 0;
                width: 100%;
                height: 3px;
                border-radius: 14px 14px 0 0;
            }

            .stat-icon-wrap {
                width: 52px;
                height: 52px;
                border-radius: 14px;
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 1.4rem;
                margin-bottom: 16px;
            }

            .stat-number {
                font-family: 'Source Serif 4', Georgia, serif;
                font-size: 2.4rem;
                font-weight: 700;
                color: var(--gov-blue);
                line-height: 1;
                margin-bottom: 6px;
            }

            .stat-label {
                font-size: 0.78rem;
                font-weight: 600;
                letter-spacing: 0.08em;
                text-transform: uppercase;
                color: #8a9ab8;
            }

            /* Counter animation */
            .stat-number[data-target] {
                display: block;
            }

            /* ─── FOOTER STRIP ─── */
            .footer-strip {
                background: var(--gov-blue);
                border-top: 2px solid var(--gov-gold);
                color: rgba(255,255,255,0.55);
                font-size: 0.78rem;
                padding: 18px 0;
                text-align: center;
                letter-spacing: 0.04em;
            }

            /* ─── MODAL ─── */
            .modal-content {
                border: none;
                border-radius: 16px;
                overflow: hidden;
            }
            .modal-header {
                background: var(--gov-blue);
                color: white;
                padding: 20px 28px;
                border-bottom: 2px solid var(--gov-gold);
            }
            .modal-title {
                font-family: 'Source Serif 4', Georgia, serif;
                font-size: 1.05rem;
                letter-spacing: 0.03em;
            }
            .modal-body {
                padding: 32px 28px;
            }
            .modal-body .form-label {
                font-size: 0.72rem;
                font-weight: 700;
                letter-spacing: 0.1em;
                text-transform: uppercase;
                color: #6a7f9a;
            }
            .modal-body .form-control {
                border: 1.5px solid #d0dae8;
                border-radius: 9px;
                transition: border-color 0.2s, box-shadow 0.2s;
            }
            .modal-body .form-control:focus {
                border-color: var(--gov-accent);
                box-shadow: 0 0 0 3px rgba(15,98,168,0.1);
            }
            .btn-entrar {
                background: linear-gradient(135deg, var(--gov-accent) 0%, var(--gov-blue) 100%);
                border: none;
                color: white;
                font-weight: 600;
                letter-spacing: 0.07em;
                padding: 13px;
                border-radius: 9px;
                font-size: 0.9rem;
                transition: transform 0.2s, box-shadow 0.2s;
            }
            .btn-entrar:hover {
                transform: translateY(-1px);
                box-shadow: 0 6px 20px rgba(15,98,168,0.35);
                color: white;
            }

            /* ─── PARTICLES ─── */
            .particles {
                position: absolute;
                inset: 0;
                pointer-events: none;
                overflow: hidden;
            }
            .particle {
                position: absolute;
                width: 4px;
                height: 4px;
                border-radius: 50%;
                background: rgba(200,168,75,0.5);
                animation: floatParticle linear infinite;
            }
            @keyframes floatParticle {
                from {
                    transform: translateY(110%) scale(0.5);
                    opacity: 0;
                }
                10%  {
                    opacity: 1;
                }
                90%  {
                    opacity: 0.6;
                }
                to   {
                    transform: translateY(-20px) scale(1);
                    opacity: 0;
                }
            }

            /* ─── RECAPTCHA center ─── */
            .g-recaptcha {
                display: inline-block;
            }
        </style>
    </head>
    <body>

        <!-- Navbar -->
        <nav class="navbar navbar-expand-lg navbar-dark">
            <div class="container">
                <a class="navbar-brand fw-bold" href="#">
                    <i class="bi bi-shield-shaded me-2"></i>Registraduría Nacional Del Estado Civil
                </a>
                <div class="d-flex align-items-center gap-2">
                    <c:choose>
                        <c:when test="${not empty sessionScope.usuario}">
                            <a href="CiudadanoServlet?accion=listar" class="btn btn-light btn-sm fw-bold">
                                <i class="bi bi-speedometer2 me-1"></i>Administrar
                            </a>
                            <a href="LogoutServlet" class="btn btn-outline-light btn-sm fw-bold">
                                <i class="bi bi-box-arrow-left me-1"></i>Salir
                            </a>
                        </c:when>
                        <c:otherwise>
                            <button class="btn btn-warning btn-sm fw-bold px-3" data-bs-toggle="modal" data-bs-target="#loginModal">
                                <i class="bi bi-box-arrow-in-right me-1"></i>Acceso Administrativo
                            </button>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </nav>

        <!-- Hero -->
        <div class="hero text-center">
            <!-- Particles -->
            <div class="particles" id="particles"></div>

            <div class="container">
                <div class="hero-badge"><i class="bi bi-check-circle me-1"></i>Elecciones Colombia 2026</div>
                <h1 class="mb-3">Consulta tu Puesto<br>de Votación</h1>
                <p class="lead mb-5">Verifica tu mesa y lugar de votación para las próximas elecciones.</p>

                <div class="row justify-content-center">
                    <div class="col-md-5 col-lg-4">
                        <c:if test="${not empty error}">
                            <div class="alert alert-danger alert-dismissible fade show text-start small mb-3" style="border-radius:10px;">
                                <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
                                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                            </div>
                        </c:if>

                        <div class="consulta-card">
                            <span class="form-label-small">Número de cédula</span>
                            <form action="ConsultaPublicaServlet" method="POST">
                                <div class="mb-3">
                                    <input type="text" name="txtDocumento"
                                           class="form-control form-control-lg text-center"
                                           placeholder="000 000 000" required maxlength="20"
                                           inputmode="numeric">
                                </div>
                                <div class="divider-text">verificación</div>
                                <div class="mb-4 d-flex justify-content-center">
                                    <div class="g-recaptcha" data-sitekey="6LdzC8EsAAAAADeIWUh_luHBfOxnq4gA8rCQ-gz3"></div>
                                </div>
                                <button type="submit" class="btn btn-consultar w-100 fw-bold position-relative">
                                    <span class="shimmer"></span>
                                    <i class="bi bi-search me-2"></i>CONSULTAR PUESTO
                                </button>
                            </form>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Stats -->
        <div class="stats-section">
            <div class="container">
                <div class="text-center mb-5">
                    <div class="section-label">Registro Electoral</div>
                    <div class="section-title">Datos del Municipio de Nobsa</div>
                </div>
                <div class="row g-4 justify-content-center">

                    <div class="col-md-4">
                        <div class="stat-card" data-delay="0">
                            <div class="accent-bar" style="background: linear-gradient(90deg, #4e73df, #7096ff);"></div>
                            <div class="stat-icon-wrap" style="background:#eef2ff;">
                                <i class="bi bi-people-fill" style="color:#4e73df;"></i>
                            </div>
                            <div class="stat-number" data-target="${not empty totalCiudadanos ? totalCiudadanos : 0}">0</div>
                            <div class="stat-label">Ciudadanos Registrados</div>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="stat-card" data-delay="120">
                            <div class="accent-bar" style="background: linear-gradient(90deg, #1cc88a, #3ee8a8);"></div>
                            <div class="stat-icon-wrap" style="background:#edfaf4;">
                                <i class="bi bi-inbox-fill" style="color:#1cc88a;"></i>
                            </div>
                            <div class="stat-number" data-target="${not empty totalMesas ? totalMesas : 0}">0</div>
                            <div class="stat-label">Mesas Habilitadas</div>
                        </div>
                    </div>

                    <div class="col-md-4">
                        <div class="stat-card" data-delay="240">
                            <div class="accent-bar" style="background: linear-gradient(90deg, #c8a84b, #e8cb7a);"></div>
                            <div class="stat-icon-wrap" style="background:#fdf8ee;">
                                <i class="bi bi-geo-alt-fill" style="color:#c8a84b;"></i>
                            </div>
                            <div class="stat-number" data-target="${not empty totalZonas ? totalZonas : 0}">0</div>
                            <div class="stat-label">Zonas de Votación</div>
                        </div>
                    </div>

                </div>
            </div>
        </div>

        <!-- Footer -->
        <div class="footer-strip">
            <div class="container">
                <i class="bi bi-shield-shaded me-2" style="color: var(--gov-gold);"></i>
                Registraduría Nacional del Estado Civil — Delegación Nobsa &nbsp;|&nbsp; Todos los derechos reservados
            </div>
        </div>

        <!-- Login Modal -->
        <div class="modal fade" id="loginModal" tabindex="-1">
            <div class="modal-dialog modal-dialog-centered modal-sm">
                <div class="modal-content shadow-lg">
                    <div class="modal-header">
                        <h5 class="modal-title fw-bold">
                            <i class="bi bi-shield-lock me-2" style="color:var(--gov-gold);"></i>ACCESO ADMINISTRATIVO
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <c:if test="${param.error == '1'}">
                            <div class="alert alert-danger small py-2">
                                <i class="bi bi-exclamation-triangle me-1"></i>Credenciales incorrectas.
                            </div>
                        </c:if>
                        <form action="AuthServlet" method="POST">
                            <div class="mb-3">
                                <label class="form-label">USUARIO</label>
                                <input type="text" name="txtUser" class="form-control" placeholder="admin" required>
                            </div>
                            <div class="mb-4">
                                <label class="form-label">CONTRASEÑA</label>
                                <input type="password" name="txtPass" class="form-control" placeholder="••••••••" required>
                            </div>
                            <button type="submit" class="btn btn-entrar w-100">ENTRAR AL SISTEMA</button>
                        </form>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            // ─── Particles ───
            const container = document.getElementById('particles');
            for (let i = 0; i < 20; i++) {
                const p = document.createElement('div');
                p.className = 'particle';
                p.style.cssText = `
                    left: ${Math.random() * 100}%;
                    width: ${2 + Math.random() * 4}px;
                    height: ${2 + Math.random() * 4}px;
                    animation-duration: ${6 + Math.random() * 10}s;
                    animation-delay: ${Math.random() * 8}s;
                    opacity: ${0.3 + Math.random() * 0.5};
                `;
                container.appendChild(p);
            }

            function countUp(el) {
                const target = +el.dataset.target;
                const duration = 1400;
                const step = target / (duration / 16);
                let current = 0;
                const timer = setInterval(() => {
                    current = Math.min(current + step, target);
                    el.textContent = Math.floor(current).toLocaleString('es-CO');
                    if (current >= target)
                        clearInterval(timer);
                }, 16);
            }

            const cards = document.querySelectorAll('.stat-card');
            const observer = new IntersectionObserver((entries) => {
                entries.forEach(entry => {
                    if (entry.isIntersecting) {
                        const card = entry.target;
                        const delay = +(card.dataset.delay || 0);
                        setTimeout(() => {
                            card.classList.add('visible');
                            const num = card.querySelector('.stat-number[data-target]');
                            if (num)
                                countUp(num);
                        }, delay);
                        observer.unobserve(card);
                    }
                });
            }, {threshold: 0.2});

            cards.forEach(c => observer.observe(c));

            document.querySelector('input[name="txtDocumento"]').addEventListener('input', function () {
                this.value = this.value.replace(/\D/g, '');
            });
        </script>
    </body>
</html>
