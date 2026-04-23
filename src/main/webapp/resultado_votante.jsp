<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Resultado de Consulta | Registraduría</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
        <link href="https://fonts.googleapis.com/css2?family=Source+Serif+4:wght@400;600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
        <style>
            :root {
                --gov-blue: #002855;
                --gov-mid: #0a3d6b;
                --gov-accent: #0f62a8;
                --gov-gold: #c8a84b;
                --gov-gold-light: #e8cb7a;
                --gov-light: #f0f4f9;
                --gov-white: #ffffff;
                --shadow-card: 0 10px 40px rgba(0,40,85,0.12);
            }

            body {
                background-color: var(--gov-light);
                font-family: 'DM Sans', system-ui, sans-serif;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }

            /* Navbar */
            .navbar {
                background: var(--gov-blue) !important;
                border-bottom: 2px solid var(--gov-gold);
                padding: 12px 0;
            }
            .navbar-brand {
                font-family: 'Source Serif 4', Georgia, serif;
                font-size: 1.1rem;
                color: white !important;
            }
            .navbar-brand i { color: var(--gov-gold); }

            /* Main Content */
            .result-wrapper {
                flex: 1;
                display: flex;
                align-items: center;
                padding: 40px 0;
            }

            .certificate-card {
                background: white;
                border-radius: 20px;
                border: none;
                border-top: 6px solid var(--gov-gold);
                box-shadow: var(--shadow-card);
                overflow: hidden;
                position: relative;
                animation: zoomIn 0.5s ease both;
            }

            @keyframes zoomIn {
                from { transform: scale(0.95); opacity: 0; }
                to { transform: scale(1); opacity: 1; }
            }

            .card-header-gov {
                background: linear-gradient(to right, #ffffff, #fcfdfe);
                padding: 35px 40px 25px;
                text-align: center;
                border-bottom: 1px dashed #e2e8f0;
            }

            .gov-stamp {
                font-size: 3rem;
                color: var(--gov-gold);
                margin-bottom: 15px;
            }

            .card-title-gov {
                font-family: 'Source Serif 4', Georgia, serif;
                color: var(--gov-blue);
                font-weight: 700;
                font-size: 1.6rem;
                letter-spacing: -0.01em;
            }

            .card-body-gov {
                padding: 40px;
            }

            .data-group {
                margin-bottom: 24px;
            }

            .data-label {
                font-size: 0.7rem;
                font-weight: 700;
                letter-spacing: 0.12em;
                text-transform: uppercase;
                color: #8a9ab8;
                margin-bottom: 4px;
            }

            .data-value {
                font-size: 1.15rem;
                font-weight: 600;
                color: var(--gov-blue);
                line-height: 1.3;
            }

            .mesa-box {
                background: var(--gov-light);
                border: 2px solid #eef2f8;
                border-radius: 16px;
                padding: 25px;
                text-align: center;
                transition: transform 0.3s;
            }
            .mesa-box:hover { transform: translateY(-3px); }

            .mesa-number {
                font-family: 'Source Serif 4', Georgia, serif;
                font-size: 3.8rem;
                font-weight: 800;
                color: var(--gov-blue);
                line-height: 1;
                margin: 10px 0;
            }

            .btn-gov-outline {
                border: 1.5px solid #d0dae8;
                color: #6a7f9a;
                padding: 12px 24px;
                border-radius: 10px;
                font-weight: 600;
                font-size: 0.88rem;
                transition: all 0.2s;
                text-decoration: none;
                display: inline-flex;
                align-items: center;
                gap: 8px;
            }
            .btn-gov-outline:hover {
                background: #f8fafc;
                border-color: var(--gov-accent);
                color: var(--gov-accent);
            }

            .btn-gov-print {
                background: linear-gradient(135deg, var(--gov-accent), var(--gov-blue));
                color: white;
                border: none;
                padding: 12px 28px;
                border-radius: 10px;
                font-weight: 600;
                font-size: 0.88rem;
                transition: all 0.2s;
                display: inline-flex;
                align-items: center;
                gap: 8px;
                box-shadow: 0 4px 14px rgba(15,98,168,0.25);
            }
            .btn-gov-print:hover {
                transform: translateY(-2px);
                box-shadow: 0 6px 20px rgba(15,98,168,0.35);
                color: white;
            }

            /* Watermark */
            .watermark {
                position: absolute;
                bottom: -30px;
                right: -30px;
                font-size: 10rem;
                color: rgba(0,40,85,0.03);
                transform: rotate(-15deg);
                pointer-events: none;
                z-index: 0;
            }

            @media print {
                .navbar, .btn-gov-outline, .btn-gov-print, .mt-5.d-flex { display: none !important; }
                body { background: white; padding: 0; }
                .certificate-card { box-shadow: none; border: 1px solid #eee; margin: 0; }
                .result-wrapper { padding: 0; }
            }

            @keyframes pulseRed {
                0%, 100% { box-shadow: 0 0 0 0 rgba(220, 53, 69, 0); }
                50% { box-shadow: 0 0 0 8px rgba(220, 53, 69, 0.12); }
            }
        </style>
    </head>
    <body>
        <nav class="navbar navbar-dark">
            <div class="container">
                <a class="navbar-brand fw-bold" href="index.jsp">
                    <i class="bi bi-shield-shaded me-2"></i>Registraduría Nobsa
                </a>
            </div>
        </nav>

        <div class="result-wrapper">
            <div class="container">
                <div class="row justify-content-center">
                    <div class="col-lg-7 col-md-9">
                        <div class="certificate-card position-relative">
                            <i class="bi bi-shield-check watermark"></i>
                            
                            <div class="card-header-gov">
                                <div class="gov-stamp"><i class="bi bi-patch-check-fill"></i></div>
                                <h1 class="card-title-gov">Información de Votación</h1>
                                <p class="text-muted small mb-0">Comprobante oficial de consulta de puesto de votación</p>
                            </div>

                            <div class="card-body-gov position-relative" style="z-index:1;">
                                <c:choose>
                                    <c:when test="${not empty ciudadano}">
                                        <c:choose>
                                        <%-- Primero verificar si el documento tiene un estado que impide votar --%>
                                        <c:when test="${estadoDocumento eq 'cancelado' or estadoDocumento eq 'vencido'}">
                                            <div class="row g-4">
                                                <div class="col-12 data-group">
                                                    <div class="data-label">Ciudadano(a)</div>
                                                    <div class="data-value h4 mb-1">${ciudadano.nombres} ${ciudadano.apellidos}</div>
                                                    <div class="badge bg-light text-secondary border px-2 py-1" style="font-size:0.75rem;">
                                                        C.C. ${ciudadano.numeroDocumento}
                                                    </div>
                                                </div>

                                                <div class="col-12 mt-2">
                                                    <div style="
                                                        background: linear-gradient(135deg, #fff5f5, #fff0f0);
                                                        border: 2px solid #f5c6cb;
                                                        border-radius: 16px;
                                                        padding: 32px;
                                                        text-align: center;
                                                        animation: pulseRed 2s ease-in-out infinite;
                                                    ">
                                                        <div style="font-size: 3.5rem; margin-bottom: 12px;">
                                                            <i class="bi bi-slash-circle-fill" style="color: #dc3545;"></i>
                                                        </div>
                                                        <div style="font-size: 1.3rem; font-weight: 700; color: #842029; margin-bottom: 8px;">
                                                            No disponible para votar
                                                        </div>
                                                        <div style="font-size: 0.9rem; color: #6c757d; margin-bottom: 16px;">
                                                            El documento de identificación se encuentra en estado
                                                            <span style="
                                                                display: inline-block;
                                                                background: #dc3545;
                                                                color: white;
                                                                border-radius: 6px;
                                                                padding: 2px 10px;
                                                                font-weight: 700;
                                                                font-size: 0.82rem;
                                                                text-transform: uppercase;
                                                                letter-spacing: 0.06em;
                                                                margin: 0 4px;
                                                            ">
                                                                <c:out value="${estadoDocumento}"/>
                                                            </span>
                                                            y no puede ejercer el derecho al voto.
                                                        </div>
                                                        <div style="font-size: 0.82rem; color: #888; border-top: 1px dashed #f5c6cb; padding-top: 14px; margin-top: 6px;">
                                                            <i class="bi bi-info-circle me-1"></i>
                                                            Para mayor información comuníquese con la Registraduría Municipal.
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:when>
                                        <c:otherwise>
                                            <%-- Documento activo: mostrar información normal de votación --%>
                                            <div class="row g-4">
                                                <div class="col-12 data-group">
                                                    <div class="data-label">Ciudadano(a)</div>
                                                    <div class="data-value h4 mb-1">${ciudadano.nombres} ${ciudadano.apellidos}</div>
                                                    <div class="badge bg-light text-secondary border px-2 py-1" style="font-size:0.75rem;">
                                                        C.C. ${ciudadano.numeroDocumento}
                                                    </div>
                                                </div>

                                                <div class="col-sm-6 data-group">
                                                    <div class="data-label">Departamento / Municipio</div>
                                                    <div class="data-value">BOYACÁ / NOBSA</div>
                                                </div>

                                                <div class="col-sm-6 data-group">
                                                    <div class="data-label">Lugar de Votación</div>
                                                    <div class="data-value">
                                                        <c:choose>
                                                            <c:when test="${not empty zona}">${zona.puestoVotacion}</c:when>
                                                            <c:otherwise><span class="text-muted italic">No asignado</span></c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                    <c:if test="${not empty zona}">
                                                        <div class="text-muted small mt-1"><i class="bi bi-geo-alt me-1"></i>${zona.direccion}</div>
                                                    </c:if>
                                                </div>

                                                <div class="col-12 mt-2">
                                                    <div class="mesa-box">
                                                        <div class="data-label">Mesa Asignada</div>
                                                        <c:choose>
                                                            <c:when test="${not empty mesa}">
                                                                <div class="mesa-number">${mesa.numeroMesa}</div>
                                                                <div class="text-success small fw-bold"><i class="bi bi-check2-circle me-1"></i>Habilitado para votar</div>
                                                            </c:when>
                                                            <c:otherwise>
                                                                <div class="py-3 text-warning fw-bold">
                                                                    <i class="bi bi-exclamation-circle me-2"></i>Mesa no asignada aún
                                                                </div>
                                                            </c:otherwise>
                                                        </c:choose>
                                                    </div>
                                                </div>
                                            </div>
                                        </c:otherwise>
                                    </c:choose>
                                    </c:when>
                                    <c:otherwise>
                                        <div class="text-center py-5">
                                            <i class="bi bi-search-heart display-1 text-light mb-4"></i>
                                            <div class="alert alert-warning border-0 shadow-sm" style="border-radius:12px;">
                                                <i class="bi bi-exclamation-triangle-fill me-2"></i>
                                                No se encontró información para el documento consultado.
                                            </div>
                                        </div>
                                    </c:otherwise>
                                </c:choose>

                                <div class="mt-5 d-flex flex-column flex-sm-row justify-content-between gap-3">
                                    <a href="index.jsp" class="btn-gov-outline">
                                        <i class="bi bi-arrow-left"></i> Nueva Consulta
                                    </a>
                                    <button onclick="window.print()" class="btn-gov-print">
                                        <i class="bi bi-printer"></i> Imprimir Comprobante
                                    </button>
                                </div>
                            </div>
                            
                            <div class="card-footer bg-white text-center py-3 border-top small text-muted opacity-75">
                                Generado el <span id="print-date"></span> — Sistema de Información Registraduría
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <script>
            document.getElementById('print-date').textContent = new Date().toLocaleString('es-CO', {
                year: 'numeric', month: 'long', day: 'numeric', hour: '2-digit', minute: '2-digit'
            });
        </script>
    </body>
</html>