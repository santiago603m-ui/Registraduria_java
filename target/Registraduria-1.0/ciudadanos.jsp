<%@ taglib prefix="c" uri="jakarta.tags.core" %>
    <%@page contentType="text/html" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="es">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Ciudadanos | Registraduría Nobsa</title>

            <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
            <link
                href="https://fonts.googleapis.com/css2?family=Source+Serif+4:wght@400;600;700&family=DM+Sans:wght@300;400;500;600&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
            <link rel="stylesheet" href="https://cdn.datatables.net/responsive/2.5.0/css/responsive.bootstrap5.min.css">
            <link href="https://cdn.jsdelivr.net/npm/sweetalert2@11.7.32/dist/sweetalert2.min.css" rel="stylesheet">

            <style>
                :root {
                    --gov-blue: #002855;
                    --gov-accent: #0f62a8;
                    --gov-gold: #c8a84b;
                    --gov-light: #f0f4f9;
                    --gov-sidebar: #001e42;
                    --shadow-card: 0 4px 24px rgba(0, 40, 85, 0.10);
                }

                * {
                    box-sizing: border-box;
                    margin: 0;
                    padding: 0;
                }

                body {
                    font-family: 'DM Sans', system-ui, sans-serif;
                    background: var(--gov-light);
                    display: flex;
                    min-height: 100vh;
                    overflow-x: hidden;
                }

                /* -- SIDEBAR -- */
                .sidebar {
                    width: 260px;
                    min-width: 260px;
                    background: var(--gov-sidebar);
                    min-height: 100vh;
                    display: flex;
                    flex-direction: column;
                    position: sticky;
                    top: 0;
                    height: 100vh;
                    overflow-y: auto;
                    animation: slideInLeft .5s ease both;
                    border-right: 1px solid rgba(200, 168, 75, 0.15);
                }

                @keyframes slideInLeft {
                    from {
                        transform: translateX(-100%);
                        opacity: 0;
                    }

                    to {
                        transform: translateX(0);
                        opacity: 1;
                    }
                }

                .sidebar-brand {
                    padding: 28px 24px 22px;
                    border-bottom: 1px solid rgba(200, 168, 75, 0.2);
                }

                .sidebar-brand .brand-label {
                    font-size: .62rem;
                    font-weight: 700;
                    letter-spacing: .16em;
                    text-transform: uppercase;
                    color: var(--gov-gold);
                    margin-bottom: 4px;
                }

                .sidebar-brand .brand-name {
                    font-family: 'Source Serif 4', Georgia, serif;
                    font-size: 1.05rem;
                    color: white;
                    line-height: 1.3;
                }

                .sidebar-section {
                    font-size: .6rem;
                    font-weight: 700;
                    letter-spacing: .14em;
                    text-transform: uppercase;
                    color: rgba(200, 168, 75, 0.55);
                    padding: 20px 24px 6px;
                }

                .sidebar nav a {
                    display: flex;
                    align-items: center;
                    gap: 12px;
                    color: rgba(255, 255, 255, 0.58);
                    text-decoration: none;
                    padding: 11px 24px;
                    font-size: .875rem;
                    font-weight: 500;
                    border-left: 3px solid transparent;
                    transition: color .2s, background .2s, border-color .2s;
                }

                .sidebar nav a i {
                    font-size: 1rem;
                    width: 20px;
                    text-align: center;
                }

                .sidebar nav a:hover {
                    color: white;
                    background: rgba(255, 255, 255, 0.06);
                    border-left-color: var(--gov-gold);
                }

                .sidebar nav a.active {
                    color: white;
                    background: rgba(15, 98, 168, 0.35);
                    border-left-color: var(--gov-gold);
                }

                .sidebar nav a.active i {
                    color: var(--gov-gold);
                }

                .sidebar-footer {
                    margin-top: auto;
                    padding: 16px 24px;
                    border-top: 1px solid rgba(255, 255, 255, 0.06);
                }

                .sidebar-footer a {
                    display: flex;
                    align-items: center;
                    gap: 10px;
                    color: rgba(255, 100, 100, 0.75);
                    text-decoration: none;
                    font-size: .85rem;
                    font-weight: 500;
                    padding: 9px 12px;
                    border-radius: 8px;
                    transition: background .2s, color .2s;
                }

                .sidebar-footer a:hover {
                    background: rgba(255, 80, 80, 0.1);
                    color: #ff7070;
                }

                /* -- MAIN CONTENT & TOPBAR -- */
                .main-content {
                    flex: 1;
                    display: flex;
                    flex-direction: column;
                    min-width: 0;
                }

                .topbar {
                    background: white;
                    border-bottom: 2px solid var(--gov-gold);
                    padding: 14px 32px;
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    animation: fadeDown .5s .1s ease both;
                    position: sticky;
                    top: 0;
                    z-index: 100;
                    box-shadow: 0 2px 12px rgba(0, 40, 85, 0.07);
                }

                @keyframes fadeDown {
                    from {
                        opacity: 0;
                        transform: translateY(-12px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                .topbar-breadcrumb {
                    font-size: .75rem;
                    color: #8a9ab8;
                    margin-bottom: 2px;
                }

                .topbar-title {
                    font-family: 'Source Serif 4', Georgia, serif;
                    font-size: 1.25rem;
                    color: var(--gov-blue);
                    font-weight: 700;
                }

                .topbar-date {
                    font-size: .75rem;
                    color: #8a9ab8;
                    text-align: right;
                }

                .page-body {
                    padding: 28px 32px;
                    animation: fadeUp .55s .2s ease both;
                }

                @keyframes fadeUp {
                    from {
                        opacity: 0;
                        transform: translateY(20px);
                    }

                    to {
                        opacity: 1;
                        transform: translateY(0);
                    }
                }

                /* -- PANEL & BUTTONS -- */
                .panel {
                    background: white;
                    border-radius: 16px;
                    box-shadow: var(--shadow-card);
                    overflow: hidden;
                }

                .panel-header {
                    padding: 20px 24px;
                    border-bottom: 1px solid #edf0f6;
                    display: flex;
                    align-items: center;
                    justify-content: space-between;
                    gap: 12px;
                }

                .panel-title {
                    font-family: 'Source Serif 4', Georgia, serif;
                    font-size: 1.05rem;
                    color: var(--gov-blue);
                    font-weight: 700;
                }

                .panel-subtitle {
                    font-size: .78rem;
                    color: #8a9ab8;
                    margin-top: 2px;
                }

                .btn-nuevo {
                    background: linear-gradient(135deg, var(--gov-accent) 0%, var(--gov-blue) 100%);
                    border: none;
                    color: white;
                    font-size: .82rem;
                    font-weight: 600;
                    letter-spacing: .04em;
                    padding: 9px 18px;
                    border-radius: 9px;
                    display: flex;
                    align-items: center;
                    gap: 7px;
                    transition: transform .2s, box-shadow .2s;
                    white-space: nowrap;
                    cursor: pointer;
                }

                .btn-nuevo:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 6px 18px rgba(15, 98, 168, 0.35);
                    color: white;
                }

                /* -- DATATABLES CUSTOM -- */
                div.dataTables_wrapper div.dataTables_filter {
                    padding: 16px 24px 0;
                }

                div.dataTables_wrapper div.dataTables_filter label {
                    font-size: .82rem;
                    color: #6a7f9a;
                    font-weight: 500;
                }

                div.dataTables_wrapper div.dataTables_filter input {
                    border: 1.5px solid #d0dae8;
                    border-radius: 8px;
                    padding: 7px 14px 7px 36px;
                    font-size: .85rem;
                    color: var(--gov-blue);
                    outline: none;
                    transition: border-color .2s, box-shadow .2s;
                    background: white url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='13' height='13' fill='%238a9ab8' viewBox='0 0 16 16'%3E%3Cpath d='M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001c.03.04.062.078.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1.007 1.007 0 0 0-.115-.099zm-5.242 1.156a5.5 5.5 0 1 1 0-11 5.5 5.5 0 0 1 0 11z'/%3E%3C/svg%3E") no-repeat 12px center;
                    margin-left: 6px;
                }

                div.dataTables_wrapper div.dataTables_filter input:focus {
                    border-color: var(--gov-accent);
                    box-shadow: 0 0 0 3px rgba(15, 98, 168, 0.1);
                }

                div.dataTables_wrapper div.dataTables_length {
                    padding: 16px 24px 0;
                }

                div.dataTables_wrapper div.dataTables_length label {
                    font-size: .82rem;
                    color: #6a7f9a;
                    font-weight: 500;
                }

                div.dataTables_wrapper div.dataTables_length select {
                    border: 1.5px solid #d0dae8;
                    border-radius: 8px;
                    padding: 5px 28px 5px 10px;
                    font-size: .82rem;
                    color: var(--gov-blue);
                    outline: none;
                    margin: 0 6px;
                }

                div.dataTables_wrapper div.dataTables_info {
                    padding: 12px 24px 16px;
                    font-size: .78rem;
                    color: #8a9ab8;
                }

                div.dataTables_wrapper div.dataTables_paginate {
                    padding: 12px 24px 16px;
                }

                div.dataTables_wrapper div.dataTables_paginate .paginate_button {
                    border-radius: 8px !important;
                    border: none !important;
                    font-size: .82rem !important;
                    color: #6a7f9a !important;
                    padding: 5px 11px !important;
                    margin: 0 2px;
                }

                div.dataTables_wrapper div.dataTables_paginate .paginate_button:hover {
                    background: #eef3ff !important;
                    color: var(--gov-accent) !important;
                }

                div.dataTables_wrapper div.dataTables_paginate .paginate_button.current,
                div.dataTables_wrapper div.dataTables_paginate .paginate_button.current:hover {
                    background: linear-gradient(135deg, var(--gov-accent), var(--gov-blue)) !important;
                    color: white !important;
                    border: none !important;
                    box-shadow: 0 3px 10px rgba(15, 98, 168, 0.3);
                }

                table.dataTable {
                    border-collapse: collapse !important;
                    margin: 0 !important;
                    width: 100% !important;
                }

                table.dataTable thead th {
                    background: var(--gov-blue) !important;
                    color: rgba(255, 255, 255, 0.8) !important;
                    font-size: .68rem !important;
                    font-weight: 700 !important;
                    letter-spacing: .1em !important;
                    text-transform: uppercase !important;
                    padding: 13px 16px !important;
                    border: none !important;
                    white-space: nowrap;
                }

                table.dataTable thead th.sorting::before,
                table.dataTable thead th.sorting::after,
                table.dataTable thead th.sorting_asc::after,
                table.dataTable thead th.sorting_desc::after {
                    opacity: .5;
                    filter: brightness(10);
                }

                table.dataTable tbody tr {
                    border-bottom: 1px solid #f0f4f9 !important;
                    transition: background .15s;
                }

                table.dataTable tbody tr:hover {
                    background: #f5f8fd !important;
                }

                table.dataTable tbody td {
                    padding: 12px 16px !important;
                    vertical-align: middle !important;
                    font-size: .875rem !important;
                    color: #3a4a60 !important;
                    border: none !important;
                }

                table.dataTable tbody tr.odd {
                    background: white;
                }

                table.dataTable tbody tr.even {
                    background: #fafbfd;
                }

                /* -- BADGES & ACTION BUTTONS -- */
                .badge-cedula {
                    background: #eef3ff;
                    color: var(--gov-accent);
                    font-size: .80rem;
                    font-weight: 700;
                    padding: 4px 10px;
                    border-radius: 6px;
                    font-family: monospace;
                    letter-spacing: 1px;
                }

                .badge-mesa {
                    background: #fdf8ee;
                    color: #a07a20;
                    font-size: .78rem;
                    font-weight: 700;
                    padding: 5px 12px;
                    border-radius: 8px;
                    letter-spacing: .04em;
                }

                .btn-edit {
                    background: transparent;
                    border: 1.5px solid #d0dae8;
                    color: var(--gov-accent);
                    border-radius: 8px;
                    width: 32px;
                    height: 32px;
                    display: inline-flex;
                    align-items: center;
                    justify-content: center;
                    font-size: .82rem;
                    transition: background .2s, border-color .2s, transform .15s;
                    text-decoration: none;
                }

                .btn-edit:hover {
                    background: #eef3ff;
                    border-color: var(--gov-accent);
                    transform: scale(1.08);
                    color: var(--gov-accent);
                }

                .btn-del {
                    background: transparent;
                    border: 1.5px solid #fddede;
                    color: #d04040;
                    border-radius: 8px;
                    width: 32px;
                    height: 32px;
                    display: inline-flex;
                    align-items: center;
                    justify-content: center;
                    font-size: .82rem;
                    transition: background .2s, border-color .2s, transform .15s;
                    cursor: pointer;
                }

                .btn-del:hover {
                    background: #fdeaea;
                    border-color: #f09090;
                    transform: scale(1.08);
                }

                /* -- MODALS -- */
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
                }

                .modal-body {
                    padding: 28px;
                    background: #fafbfd;
                }

                .modal-footer {
                    background: #fafbfd;
                    border-top: 1px solid #edf0f6;
                    padding: 16px 28px;
                }

                .field-label {
                    font-size: .68rem;
                    font-weight: 700;
                    letter-spacing: .1em;
                    text-transform: uppercase;
                    color: #6a7f9a;
                    margin-bottom: 6px;
                    display: block;
                }

                .field-group {
                    margin-bottom: 16px;
                }

                .form-control-gov,
                .form-select-gov {
                    border: 1.5px solid #d0dae8;
                    border-radius: 9px;
                    padding: 10px 14px;
                    font-size: .875rem;
                    color: var(--gov-blue);
                    width: 100%;
                    transition: border-color .2s, box-shadow .2s;
                    outline: none;
                    background: white;
                }

                .form-control-gov:focus,
                .form-select-gov:focus {
                    border-color: var(--gov-accent);
                    box-shadow: 0 0 0 3px rgba(15, 98, 168, 0.1);
                }

                .btn-guardar {
                    background: linear-gradient(135deg, var(--gov-accent) 0%, var(--gov-blue) 100%);
                    border: none;
                    color: white;
                    font-size: .875rem;
                    font-weight: 600;
                    letter-spacing: .05em;
                    padding: 11px 24px;
                    border-radius: 9px;
                    transition: transform .2s, box-shadow .2s;
                }

                .btn-guardar:hover {
                    transform: translateY(-2px);
                    box-shadow: 0 6px 20px rgba(15, 98, 168, 0.35);
                    color: white;
                }

                .btn-cancelar {
                    background: transparent;
                    border: 1.5px solid #d0dae8;
                    color: #6a7f9a;
                    font-size: .875rem;
                    font-weight: 500;
                    padding: 10px 20px;
                    border-radius: 9px;
                    transition: background .2s;
                    text-decoration: none;
                    display: inline-block;
                }

                .btn-cancelar:hover {
                    background: #edf0f7;
                    color: #3a4a60;
                }
            </style>
        </head>

        <body>

            <aside class="sidebar">
                <div class="sidebar-brand">
                    <div class="brand-label"><i class="bi bi-shield-shaded"></i> Panel Administrativo</div>
                    <div class="brand-name">Registraduría<br>Nobsa</div>
                </div>
                <div class="sidebar-section">Gestión Electoral</div>
                <nav>
                    <a href="CiudadanoServlet?accion=listar" class="active"><i class="bi bi-people-fill"></i>
                        Ciudadanos</a>
                    <a href="CiudadServlet?accion=listar"><i class="bi bi-building"></i> Ciudades</a>
                    <a href="ZonaServlet?accion=listar"><i class="bi bi-geo-alt-fill"></i> Zonas</a>
                    <a href="MesaServlet?accion=listar"><i class="bi bi-inbox-fill"></i> Mesas</a>
                    <a href="DocumentoExpedidoServlet?accion=listar"><i class="bi bi-file-text-fill"></i> Documentos</a>
                </nav>
                <div class="sidebar-footer">
                    <a href="LogoutServlet"><i class="bi bi-box-arrow-left"></i> Cerrar Sesión</a>
                </div>
            </aside>

            <div class="main-content">
                <div class="topbar">
                    <div>
                        <div class="topbar-breadcrumb"><i class="bi bi-house-fill me-1"></i>Inicio &rsaquo; Ciudadanos
                        </div>
                        <div class="topbar-title">Censo de Ciudadanos</div>
                    </div>
                    <div style="display:flex;align-items:center;gap:16px;">
                        <div class="topbar-date" id="topbar-date"></div>
                        <button class="btn-nuevo" data-bs-toggle="modal" data-bs-target="#modalCiudadano">
                            <i class="bi bi-person-plus-fill"></i> Registrar Ciudadano
                        </button>
                    </div>
                </div>

                <div class="page-body">
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger alert-dismissible fade show mb-4"
                            style="border-radius:12px;font-size:.875rem;">
                            <i class="bi bi-exclamation-triangle-fill me-2"></i>${error}
                            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                        </div>
                    </c:if>

                    <div class="panel">
                        <div class="panel-header">
                            <div>
                                <div class="panel-title">Listado de Ciudadanos</div>
                                <div class="panel-subtitle">Registro electoral general del sistema</div>
                            </div>
                        </div>
                        <div class="table-responsive">
                            <table id="tablaCiudadanos" class="table" style="width:100%">
                                <thead>
                                    <tr>
                                        <th class="ps-4">Documento</th>
                                        <th>Nombre Completo</th>
                                        <th>Barrio / Vereda</th>
                                        <th>Teléfono</th>
                                        <th>Mesa Asignada</th>
                                        <th class="text-end pe-4">Acciones</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <c:forEach var="c" items="${lista}">
                                        <tr>
                                            <td class="ps-4"><span class="badge-cedula">${c.numeroDocumento}</span></td>
                                            <td><strong>${c.nombres} ${c.apellidos}</strong></td>
                                            <td>${c.veredaBarrio}</td>
                                            <td>${c.telefono}</td>
                                            <td>
                                                <span class="badge-mesa">
                                                    <c:choose>
                                                        <c:when test="${not empty c.numeroMesa}">Mesa ${c.numeroMesa}</c:when>
                                                        <c:otherwise>Sin mesa</c:otherwise>
                                                    </c:choose>
                                                </span>
                                            </td>
                                            <td class="text-end pe-4" style="white-space:nowrap;">
                                                <a href="CiudadanoServlet?accion=editar&id=${c.id}" class="btn-edit"
                                                    title="Editar"><i class="bi bi-pencil"></i></a>
                                                <button type="button" class="btn-del ms-1"
                                                    onclick="confirmarEliminacion(${c.id})" title="Eliminar"><i
                                                        class="bi bi-trash3"></i></button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>

            <div class="modal fade" id="modalCiudadano" tabindex="-1">
                <div class="modal-dialog modal-lg modal-dialog-centered">
                    <div class="modal-content shadow-lg">
                        <form action="CiudadanoServlet" method="POST">
                            <input type="hidden" name="accion" value="insertar">
                            <div class="modal-header">
                                <h5 class="modal-title"><i class="bi bi-person-plus-fill me-2"
                                        style="color:var(--gov-gold);"></i>Nuevo Ciudadano</h5>
                                <button type="button" class="btn-close btn-close-white"
                                    data-bs-dismiss="modal"></button>
                            </div>
                            <div class="modal-body p-4">
                                <div class="row g-3">
                                    <div class="col-md-6">
                                        <div class="field-group">
                                            <label class="field-label">Cédula</label>
                                            <input type="text" name="txtDocumento" class="form-control-gov" required
                                                maxlength="20">
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="field-group">
                                            <label class="field-label">Fecha Nacimiento</label>
                                            <input type="date" name="txtFecha" class="form-control-gov" required>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="field-group">
                                            <label class="field-label">Nombres</label>
                                            <input type="text" name="txtNombres" class="form-control-gov" required>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="field-group">
                                            <label class="field-label">Apellidos</label>
                                            <input type="text" name="txtApellidos" class="form-control-gov" required>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="field-group">
                                            <label class="field-label">Barrio / Vereda</label>
                                            <input type="text" name="txtBarrio" class="form-control-gov" required>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="field-group">
                                            <label class="field-label">Teléfono</label>
                                            <input type="text" name="txtTelefono" class="form-control-gov"
                                                maxlength="20">
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="field-group" style="margin-bottom:0;">
                                            <label class="field-label">Correo Electrónico</label>
                                            <input type="email" name="txtCorreo" class="form-control-gov"
                                                maxlength="100">
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="field-group" style="margin-bottom:0;">
                                            <label class="field-label">Mesa Asignada</label>
                                            <select name="txtIdMesa" class="form-select-gov">
                                                <option value="">Sin mesa</option>
                                                <c:forEach var="m" items="${mesas}">
                                                    <option value="${m.id}">Mesa ${m.numeroMesa} (Zona ${m.idZona})
                                                    </option>
                                                </c:forEach>
                                            </select>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="modal-footer gap-2">
                                <button type="button" class="btn-cancelar" data-bs-dismiss="modal"
                                    style="border:none;">Cancelar</button>
                                <button type="submit" class="btn-guardar"><i class="bi bi-check-lg me-1"></i>Guardar
                                    Registro</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>

            <c:if test="${not empty ciudadanoEditar}">
                <div class="modal fade show" id="modalEditarCiudadano" tabindex="-1" style="display:block;">
                    <div class="modal-dialog modal-lg modal-dialog-centered">
                        <div class="modal-content shadow-lg">
                            <form action="CiudadanoServlet" method="POST">
                                <input type="hidden" name="accion" value="actualizar">
                                <input type="hidden" name="txtId" value="${ciudadanoEditar.id}">
                                <div class="modal-header">
                                    <h5 class="modal-title"><i class="bi bi-pencil-square me-2"
                                            style="color:var(--gov-gold);"></i>Editar Ciudadano</h5>
                                    <a href="CiudadanoServlet?accion=listar" class="btn-close btn-close-white"></a>
                                </div>
                                <div class="modal-body p-4">
                                    <div class="row g-3">
                                        <div class="col-md-6">
                                            <div class="field-group">
                                                <label class="field-label">Cédula</label>
                                                <input type="text" class="form-control-gov"
                                                    value="${ciudadanoEditar.numeroDocumento}" disabled
                                                    style="opacity: 0.7; background: #e9ecef;">
                                                <input type="hidden" name="txtDocumento"
                                                    value="${ciudadanoEditar.numeroDocumento}">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="field-group">
                                                <label class="field-label">Fecha Nacimiento</label>
                                                <input type="date" name="txtFecha" class="form-control-gov" required
                                                    value="${ciudadanoEditar.fechaNacimiento}">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="field-group">
                                                <label class="field-label">Nombres</label>
                                                <input type="text" name="txtNombres" class="form-control-gov" required
                                                    value="${ciudadanoEditar.nombres}">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="field-group">
                                                <label class="field-label">Apellidos</label>
                                                <input type="text" name="txtApellidos" class="form-control-gov" required
                                                    value="${ciudadanoEditar.apellidos}">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="field-group">
                                                <label class="field-label">Barrio / Vereda</label>
                                                <input type="text" name="txtBarrio" class="form-control-gov" required
                                                    value="${ciudadanoEditar.veredaBarrio}">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="field-group">
                                                <label class="field-label">Teléfono</label>
                                                <input type="text" name="txtTelefono" class="form-control-gov"
                                                    value="${ciudadanoEditar.telefono}">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="field-group" style="margin-bottom:0;">
                                                <label class="field-label">Correo Electrónico</label>
                                                <input type="email" name="txtCorreo" class="form-control-gov"
                                                    value="${ciudadanoEditar.correo}">
                                            </div>
                                        </div>
                                        <div class="col-md-6">
                                            <div class="field-group" style="margin-bottom:0;">
                                                <label class="field-label">Mesa Asignada</label>
                                                <select name="txtIdMesa" class="form-select-gov">
                                                    <option value="">Sin mesa</option>
                                                    <c:forEach var="m" items="${mesas}">
                                                        <option value="${m.id}" ${m.id==ciudadanoEditar.idMesa
                                                            ? 'selected' : '' }>
                                                            Mesa ${m.numeroMesa}
                                                        </option>
                                                    </c:forEach>
                                                </select>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                                <div class="modal-footer gap-2">
                                    <a href="CiudadanoServlet?accion=listar" class="btn-cancelar">Cancelar</a>
                                    <button type="submit" class="btn-guardar"><i
                                            class="bi bi-arrow-repeat me-1"></i>Actualizar Registro</button>
                                </div>
                            </form>
                        </div>
                    </div>
                </div>
                <div class="modal-backdrop fade show"></div>
            </c:if>

            <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
            <script src="https://code.jquery.com/jquery-3.7.0.min.js"></script>
            <script src="https://cdn.datatables.net/1.13.6/js/jquery.dataTables.min.js"></script>
            <script src="https://cdn.datatables.net/1.13.6/js/dataTables.bootstrap5.min.js"></script>
            <script src="https://cdn.datatables.net/responsive/2.5.0/js/dataTables.responsive.min.js"></script>
            <script src="https://cdn.datatables.net/responsive/2.5.0/js/responsive.bootstrap5.min.js"></script>
            <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11.7.32/dist/sweetalert2.all.min.js"></script>

            <script>
                // Fecha en el Topbar
                document.getElementById('topbar-date').textContent = new Date().toLocaleDateString('es-CO', { weekday: 'long', year: 'numeric', month: 'long', day: 'numeric' });

                // Inicializar DataTables
                $(document).ready(function () {
                    $('#tablaCiudadanos').DataTable({
                        responsive: true,
                        language: { url: 'https://cdn.datatables.net/plug-ins/1.13.6/i18n/es-ES.json' },
                        columnDefs: [{ orderable: false, targets: -1 }], // Desactiva el ordenado en la columna de acciones
                        pageLength: 10,
                        dom: '<"d-flex justify-content-between align-items-center px-0 py-3"lf>t<"d-flex justify-content-between align-items-center px-0 pt-2 pb-3"ip>'
                    });
                });

                function confirmarEliminacion(id) {
                    Swal.fire({
                        title: '¿Está seguro?',
                        text: "Esta acción eliminará al ciudadano del censo permanentemente.",
                        icon: 'warning',
                        showCancelButton: true,
                        confirmButtonColor: '#d33',
                        cancelButtonColor: '#6a7f9a',
                        confirmButtonText: 'Sí, eliminar',
                        cancelButtonText: 'Cancelar'
                    }).then((result) => {
                        if (result.isConfirmed) {
                            window.location.href = 'CiudadanoServlet?accion=eliminar&id=' + id;
                        }
                    });
                }
            </script>
        </body>

        </html>