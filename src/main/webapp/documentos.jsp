<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Documentos | Registraduría Nobsa</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
        <link href="https://fonts.googleapis.com/css2?family=Source+Serif+4:wght@400;600;700&family=DM+Sans:wght@300;400;500;600&display=swap" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.datatables.net/1.13.6/css/dataTables.bootstrap5.min.css">
        <link rel="stylesheet" href="https://cdn.datatables.net/responsive/2.5.0/css/responsive.bootstrap5.min.css">
        <style>
            :root{
                --gov-blue:#002855;
                --gov-accent:#0f62a8;
                --gov-gold:#c8a84b;
                --gov-light:#f0f4f9;
                --gov-sidebar:#001e42;
                --shadow-card:0 4px 24px rgba(0,40,85,0.10);
            }
            *{
                box-sizing:border-box;
                margin:0;
                padding:0;
            }
            body{
                font-family:'DM Sans',system-ui,sans-serif;
                background:var(--gov-light);
                display:flex;
                min-height:100vh;
                overflow-x:hidden;
            }
            .sidebar{
                width:260px;
                min-width:260px;
                background:var(--gov-sidebar);
                min-height:100vh;
                display:flex;
                flex-direction:column;
                position:sticky;
                top:0;
                height:100vh;
                overflow-y:auto;
                animation:slideInLeft .5s ease both;
                border-right:1px solid rgba(200,168,75,0.15);
            }
            @keyframes slideInLeft{
                from{
                    transform:translateX(-100%);
                    opacity:0;
                }
                to{
                    transform:translateX(0);
                    opacity:1;
                }
            }
            .sidebar-brand{
                padding:28px 24px 22px;
                border-bottom:1px solid rgba(200,168,75,0.2);
            }
            .sidebar-brand .brand-label{
                font-size:.62rem;
                font-weight:700;
                letter-spacing:.16em;
                text-transform:uppercase;
                color:var(--gov-gold);
                margin-bottom:4px;
            }
            .sidebar-brand .brand-name{
                font-family:'Source Serif 4',Georgia,serif;
                font-size:1.05rem;
                color:white;
                line-height:1.3;
            }
            .sidebar-section{
                font-size:.6rem;
                font-weight:700;
                letter-spacing:.14em;
                text-transform:uppercase;
                color:rgba(200,168,75,0.55);
                padding:20px 24px 6px;
            }
            .sidebar nav a{
                display:flex;
                align-items:center;
                gap:12px;
                color:rgba(255,255,255,0.58);
                text-decoration:none;
                padding:11px 24px;
                font-size:.875rem;
                font-weight:500;
                border-left:3px solid transparent;
                transition:color .2s,background .2s,border-color .2s;
            }
            .sidebar nav a i{
                font-size:1rem;
                width:20px;
                text-align:center;
            }
            .sidebar nav a:hover{
                color:white;
                background:rgba(255,255,255,0.06);
                border-left-color:var(--gov-gold);
            }
            .sidebar nav a.active{
                color:white;
                background:rgba(15,98,168,0.35);
                border-left-color:var(--gov-gold);
            }
            .sidebar nav a.active i{
                color:var(--gov-gold);
            }
            .sidebar-footer{
                margin-top:auto;
                padding:16px 24px;
                border-top:1px solid rgba(255,255,255,0.06);
            }
            .sidebar-footer a{
                display:flex;
                align-items:center;
                gap:10px;
                color:rgba(255,100,100,0.75);
                text-decoration:none;
                font-size:.85rem;
                font-weight:500;
                padding:9px 12px;
                border-radius:8px;
                transition:background .2s,color .2s;
            }
            .sidebar-footer a:hover{
                background:rgba(255,80,80,0.1);
                color:#ff7070;
            }
            .main-content{
                flex:1;
                display:flex;
                flex-direction:column;
                min-width:0;
            }
            .topbar{
                background:white;
                border-bottom:2px solid var(--gov-gold);
                padding:14px 32px;
                display:flex;
                align-items:center;
                justify-content:space-between;
                animation:fadeDown .5s .1s ease both;
                position:sticky;
                top:0;
                z-index:100;
                box-shadow:0 2px 12px rgba(0,40,85,0.07);
            }
            @keyframes fadeDown{
                from{
                    opacity:0;
                    transform:translateY(-12px);
                }
                to{
                    opacity:1;
                    transform:translateY(0);
                }
            }
            .topbar-breadcrumb{
                font-size:.75rem;
                color:#8a9ab8;
                margin-bottom:2px;
            }
            .topbar-title{
                font-family:'Source Serif 4',Georgia,serif;
                font-size:1.25rem;
                color:var(--gov-blue);
                font-weight:700;
            }
            .topbar-date{
                font-size:.75rem;
                color:#8a9ab8;
                text-align:right;
            }
            .page-body{
                padding:28px 32px;
                animation:fadeUp .55s .2s ease both;
            }
            @keyframes fadeUp{
                from{
                    opacity:0;
                    transform:translateY(20px);
                }
                to{
                    opacity:1;
                    transform:translateY(0);
                }
            }
            .panel{
                background:white;
                border-radius:16px;
                box-shadow:var(--shadow-card);
                overflow:hidden;
            }
            .panel-header{
                padding:20px 24px;
                border-bottom:1px solid #edf0f6;
                display:flex;
                align-items:center;
                justify-content:space-between;
                gap:12px;
            }
            .panel-title{
                font-family:'Source Serif 4',Georgia,serif;
                font-size:1.05rem;
                color:var(--gov-blue);
                font-weight:700;
            }
            .panel-subtitle{
                font-size:.78rem;
                color:#8a9ab8;
                margin-top:2px;
            }
            .btn-nuevo{
                background:linear-gradient(135deg,var(--gov-accent) 0%,var(--gov-blue) 100%);
                border:none;
                color:white;
                font-size:.82rem;
                font-weight:600;
                letter-spacing:.04em;
                padding:9px 18px;
                border-radius:9px;
                display:flex;
                align-items:center;
                gap:7px;
                transition:transform .2s,box-shadow .2s;
                white-space:nowrap;
                cursor:pointer;
            }
            .btn-nuevo:hover{
                transform:translateY(-2px);
                box-shadow:0 6px 18px rgba(15,98,168,0.35);
                color:white;
            }
            div.dataTables_wrapper div.dataTables_filter{
                padding:16px 24px 0;
            }
            div.dataTables_wrapper div.dataTables_filter label{
                font-size:.82rem;
                color:#6a7f9a;
                font-weight:500;
            }
            div.dataTables_wrapper div.dataTables_filter input{
                border:1.5px solid #d0dae8;
                border-radius:8px;
                padding:7px 14px 7px 36px;
                font-size:.85rem;
                color:var(--gov-blue);
                outline:none;
                transition:border-color .2s,box-shadow .2s;
                background:white url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='13' height='13' fill='%238a9ab8' viewBox='0 0 16 16'%3E%3Cpath d='M11.742 10.344a6.5 6.5 0 1 0-1.397 1.398h-.001c.03.04.062.078.098.115l3.85 3.85a1 1 0 0 0 1.415-1.414l-3.85-3.85a1.007 1.007 0 0 0-.115-.099zm-5.242 1.156a5.5 5.5 0 1 1 0-11 5.5 5.5 0 0 1 0 11z'/%3E%3C/svg%3E") no-repeat 12px center;
                margin-left:6px;
            }
            div.dataTables_wrapper div.dataTables_filter input:focus{
                border-color:var(--gov-accent);
                box-shadow:0 0 0 3px rgba(15,98,168,0.1);
            }
            div.dataTables_wrapper div.dataTables_length{
                padding:16px 24px 0;
            }
            div.dataTables_wrapper div.dataTables_length label{
                font-size:.82rem;
                color:#6a7f9a;
                font-weight:500;
            }
            div.dataTables_wrapper div.dataTables_length select{
                border:1.5px solid #d0dae8;
                border-radius:8px;
                padding:5px 28px 5px 10px;
                font-size:.82rem;
                color:var(--gov-blue);
                outline:none;
                margin:0 6px;
            }
            div.dataTables_wrapper div.dataTables_info{
                padding:12px 24px 16px;
                font-size:.78rem;
                color:#8a9ab8;
            }
            div.dataTables_wrapper div.dataTables_paginate{
                padding:12px 24px 16px;
            }
            div.dataTables_wrapper div.dataTables_paginate .paginate_button{
                border-radius:8px!important;
                border:none!important;
                font-size:.82rem!important;
                color:#6a7f9a!important;
                padding:5px 11px!important;
                margin:0 2px;
            }
            div.dataTables_wrapper div.dataTables_paginate .paginate_button:hover{
                background:#eef3ff!important;
                color:var(--gov-accent)!important;
            }
            div.dataTables_wrapper div.dataTables_paginate .paginate_button.current,div.dataTables_wrapper div.dataTables_paginate .paginate_button.current:hover{
                background:linear-gradient(135deg,var(--gov-accent),var(--gov-blue))!important;
                color:white!important;
                border:none!important;
                box-shadow:0 3px 10px rgba(15,98,168,0.3);
            }
            table.dataTable{
                border-collapse:collapse!important;
                margin:0!important;
                width:100%!important;
            }
            table.dataTable thead th{
                background:var(--gov-blue)!important;
                color:rgba(255,255,255,0.8)!important;
                font-size:.68rem!important;
                font-weight:700!important;
                letter-spacing:.1em!important;
                text-transform:uppercase!important;
                padding:13px 16px!important;
                border:none!important;
                white-space:nowrap;
            }
            table.dataTable thead th.sorting::before,table.dataTable thead th.sorting::after,table.dataTable thead th.sorting_asc::after,table.dataTable thead th.sorting_desc::after{
                opacity:.5;
                filter:brightness(10);
            }
            table.dataTable tbody tr{
                border-bottom:1px solid #f0f4f9!important;
                transition:background .15s;
            }
            table.dataTable tbody tr:hover{
                background:#f5f8fd!important;
            }
            table.dataTable tbody td{
                padding:12px 16px!important;
                vertical-align:middle!important;
                font-size:.875rem!important;
                color:#3a4a60!important;
                border:none!important;
            }
            table.dataTable tbody tr.odd{
                background:white;
            }
            table.dataTable tbody tr.even{
                background:#fafbfd;
            }
            .tipo-doc{
                display:inline-flex;
                align-items:center;
                gap:6px;
                background:#f0f4ff;
                color:var(--gov-blue);
                font-size:.75rem;
                font-weight:600;
                padding:4px 10px;
                border-radius:6px;
            }
            .tipo-doc i{
                font-size:.85rem;
                color:var(--gov-accent);
            }
            .serie-badge{
                font-family:'Courier New',monospace;
                font-size:.75rem;
                color:#6a7f9a;
                letter-spacing:.04em;
            }
            .estado-vigente{
                display:inline-flex;
                align-items:center;
                gap:5px;
                background:#edf9f4;
                color:#1a7a52;
                font-size:.73rem;
                font-weight:600;
                padding:4px 10px;
                border-radius:20px;
            }
            .estado-vigente::before{
                content:'';
                width:6px;
                height:6px;
                border-radius:50%;
                background:#1a7a52;
            }
            .estado-activo{
                display:inline-flex;
                align-items:center;
                gap:5px;
                background:#edf9f4;
                color:#1a7a52;
                font-size:.73rem;
                font-weight:600;
                padding:4px 10px;
                border-radius:20px;
                text-transform: capitalize;
            }
            .estado-activo::before{
                content:'';
                width:6px;
                height:6px;
                border-radius:50%;
                background:#1a7a52;
            }
            .estado-vencido{
                display:inline-flex;
                align-items:center;
                gap:5px;
                background:#fef0f0;
                color:#b83232;
                font-size:.73rem;
                font-weight:600;
                padding:4px 10px;
                border-radius:20px;
            }
            .estado-vencido::before{
                content:'';
                width:6px;
                height:6px;
                border-radius:50%;
                background:#b83232;
            }
            .estado-cancelado{
                display:inline-flex;
                align-items:center;
                gap:5px;
                background:#f4f4f6;
                color:#6a7a90;
                font-size:.73rem;
                font-weight:600;
                padding:4px 10px;
                border-radius:20px;
            }
            .estado-cancelado::before{
                content:'';
                width:6px;
                height:6px;
                border-radius:50%;
                background:#9aabbf;
            }
            .btn-edit{
                background:transparent;
                border:1.5px solid #d0dae8;
                color:var(--gov-accent);
                border-radius:8px;
                width:32px;
                height:32px;
                display:inline-flex;
                align-items:center;
                justify-content:center;
                font-size:.82rem;
                transition:background .2s,border-color .2s,transform .15s;
                text-decoration:none;
            }
            .btn-edit:hover{
                background:#eef3ff;
                border-color:var(--gov-accent);
                transform:scale(1.08);
                color:var(--gov-accent);
            }
            .btn-del{
                background:transparent;
                border:1.5px solid #fddede;
                color:#d04040;
                border-radius:8px;
                width:32px;
                height:32px;
                display:inline-flex;
                align-items:center;
                justify-content:center;
                font-size:.82rem;
                transition:background .2s,border-color .2s,transform .15s;
                cursor:pointer;
            }
            .btn-del:hover{
                background:#fdeaea;
                border-color:#f09090;
                transform:scale(1.08);
            }
            .modal-content{
                border:none;
                border-radius:16px;
                overflow:hidden;
            }
            .modal-header{
                background:var(--gov-blue);
                color:white;
                padding:20px 28px;
                border-bottom:2px solid var(--gov-gold);
            }
            .modal-title{
                font-family:'Source Serif 4',Georgia,serif;
                font-size:1.05rem;
            }
            .modal-body{
                padding:28px;
                background:#fafbfd;
            }
            .modal-footer{
                background:#fafbfd;
                border-top:1px solid #edf0f6;
                padding:16px 28px;
            }
            .field-label{
                font-size:.68rem;
                font-weight:700;
                letter-spacing:.1em;
                text-transform:uppercase;
                color:#6a7f9a;
                margin-bottom:6px;
                display:block;
            }
            .field-group{
                margin-bottom:16px;
            }
            .form-control-gov,.form-select-gov{
                border:1.5px solid #d0dae8;
                border-radius:9px;
                padding:10px 14px;
                font-size:.875rem;
                color:var(--gov-blue);
                width:100%;
                transition:border-color .2s,box-shadow .2s;
                outline:none;
                background:white;
            }
            .form-control-gov:focus,.form-select-gov:focus{
                border-color:var(--gov-accent);
                box-shadow:0 0 0 3px rgba(15,98,168,0.1);
            }
            textarea.form-control-gov{
                resize:vertical;
                min-height:80px;
            }
            .btn-guardar{
                background:linear-gradient(135deg,var(--gov-accent) 0%,var(--gov-blue) 100%);
                border:none;
                color:white;
                font-size:.875rem;
                font-weight:600;
                letter-spacing:.05em;
                padding:11px 24px;
                border-radius:9px;
                transition:transform .2s,box-shadow .2s;
            }
            .btn-guardar:hover{
                transform:translateY(-2px);
                box-shadow:0 6px 20px rgba(15,98,168,0.35);
                color:white;
            }
            .btn-cancelar{
                background:transparent;
                border:1.5px solid #d0dae8;
                color:#6a7f9a;
                font-size:.875rem;
                font-weight:500;
                padding:10px 20px;
                border-radius:9px;
                transition:background .2s;
            }
            .btn-cancelar:hover{
                background:#edf0f7;
            }
            .section-divider{
                display:flex;
                align-items:center;
                gap:12px;
                margin:20px 0 16px;
            }
            .section-divider span{
                font-size:.65rem;
                font-weight:700;
                letter-spacing:.12em;
                text-transform:uppercase;
                color:var(--gov-gold);
                white-space:nowrap;
            }
            .section-divider::before,.section-divider::after{
                content:'';
                flex:1;
                height:1px;
                background:#e2e8f0;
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
                <a href="CiudadanoServlet?accion=listar"><i class="bi bi-people-fill"></i> Ciudadanos</a>
                <a href="CiudadServlet?accion=listar"><i class="bi bi-building"></i> Ciudades</a>
                <a href="ZonaServlet?accion=listar"><i class="bi bi-geo-alt-fill"></i> Zonas</a>
                <a href="MesaServlet?accion=listar"><i class="bi bi-inbox-fill"></i> Mesas</a>
                <a href="DocumentoExpedidoServlet?accion=listar" class="active"><i class="bi bi-file-text-fill"></i> Documentos</a>
            </nav>
            <div class="sidebar-footer">
                <a href="LogoutServlet"><i class="bi bi-box-arrow-left"></i> Cerrar Sesión</a>
            </div>
        </aside>

        <div class="main-content">
            <div class="topbar">
                <div>
                    <div class="topbar-breadcrumb"><i class="bi bi-house-fill me-1"></i>Inicio &rsaquo; Documentos</div>
                    <div class="topbar-title">Documentos Expedidos</div>
                </div>
                <div style="display:flex;align-items:center;gap:16px;">
                    <div class="topbar-date" id="topbar-date"></div>
                    <button class="btn-nuevo" data-bs-toggle="modal" data-bs-target="#modalDocumento">
                        <i class="bi bi-file-earmark-plus"></i> Nuevo Documento
                    </button>
                </div>
            </div>

            <div class="page-body">
                <div class="panel">
                    <div class="panel-header">
                        <div>
                            <div class="panel-title">Registro de Documentos</div>
                            <div class="panel-subtitle">Cédulas, tarjetas de identidad y pasaportes expedidos</div>
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table id="tablaDocumentos" class="table" style="width:100%">
                            <thead>
                                <tr>
                                    <th>Ciudadano</th>
                                    <th>Tipo</th>
                                    <th>N° Serie</th>
                                    <th>Expedición</th>
                                    <th>Vencimiento</th>
                                    <th>Estado</th>
                                    <th class="text-end">Acciones</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="d" items="${documentos}">
                                    <tr>
                                        <td style="font-weight:500;">ID: ${d.idCiudadano}</td>
                                        <td>
                                            <span class="tipo-doc">
                                                <i class="bi bi-file-earmark-person"></i>
                                                ${d.tipoDocumento}
                                            </span>
                                        </td>
                                        <td><span class="serie-badge">${d.numeroSerie}</span></td>
                                        <td style="font-size:.82rem;">${d.fechaExpedicion}</td>
                                        <td style="font-size:.82rem;">${d.fechaVencimiento}</td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${d.estado == 'vigente'}"><span class="estado-vigente">Vigente</span></c:when>
                                                <c:when test="${d.estado == 'activo'}"><span class="estado-activo">Activo</span></c:when>
                                                <c:when test="${d.estado == 'vencido'}"><span class="estado-vencido">Vencido</span></c:when>
                                                <c:otherwise><span class="estado-cancelado">${d.estado}</span></c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="text-end" style="white-space:nowrap;">
                                            <a href="DocumentoExpedidoServlet?accion=editar&id=${d.id}" class="btn-edit" title="Editar"><i class="bi bi-pencil"></i></a>
                                            <button class="btn-del ms-1" onclick="eliminar(${d.id})" title="Eliminar"><i class="bi bi-trash3"></i></button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- MODAL INSERTAR -->
        <div class="modal fade" id="modalDocumento" tabindex="-1">
            <div class="modal-dialog modal-lg modal-dialog-centered">
                <div class="modal-content shadow-lg">
                    <form action="DocumentoExpedidoServlet" method="POST">
                        <input type="hidden" name="accion" value="insertar">
                        <div class="modal-header">
                            <h5 class="modal-title"><i class="bi bi-file-earmark-plus me-2" style="color:var(--gov-gold);"></i>Registrar Documento</h5>
                            <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                        </div>
                        <div class="modal-body">
                            <div class="section-divider"><span>Identificación del Documento</span></div>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <div class="field-group">
                                        <label class="field-label">Ciudadano</label>
                                        <select name="txtIdCiudadano" class="form-select-gov" required>
                                            <option value="">Seleccione...</option>
                                            <c:forEach var="c" items="${listaCiudadanos}">
                                                <option value="${c.id}">${c.nombres} ${c.apellidos} — ${c.numeroDocumento}</option>
                                            </c:forEach>
                                        </select>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="field-group">
                                        <label class="field-label">Tipo de Documento</label>
                                        <select name="txtTipo" class="form-select-gov" required>
                                            <option value="Cédula de Ciudadanía">Cédula de Ciudadanía</option>
                                            <option value="Tarjeta de Identidad">Tarjeta de Identidad</option>
                                            <option value="Cédula de Extranjería">Cédula de Extranjería</option>
                                            <option value="Pasaporte">Pasaporte</option>
                                        </select>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="field-group">
                                        <label class="field-label">Número de Serie</label>
                                        <input type="text" name="txtSerie" class="form-control-gov" required maxlength="30">
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="field-group">
                                        <label class="field-label">Estado</label>
                                        <select name="txtEstado" class="form-select-gov">
                                            <option value="activo">Activo</option>
                                            <option value="vigente">Vigente</option>
                                            <option value="vencido">Vencido</option>
                                            <option value="cancelado">Cancelado</option>
                                        </select>
                                    </div>
                                </div>
                            </div>
                            <div class="section-divider"><span>Fechas</span></div>
                            <div class="row g-3">
                                <div class="col-md-6">
                                    <div class="field-group">
                                        <label class="field-label">Fecha de Expedición</label>
                                        <input type="date" name="txtFechaExp" class="form-control-gov" required>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="field-group">
                                        <label class="field-label">Fecha de Vencimiento <span style="font-weight:400;text-transform:none;letter-spacing:0;">(opcional)</span></label>
                                        <input type="date" name="txtFechaVenc" class="form-control-gov">
                                    </div>
                                </div>
                                <div class="col-12">
                                    <div class="field-group" style="margin-bottom:0;">
                                        <label class="field-label">Observaciones</label>
                                        <textarea name="txtObservaciones" class="form-control-gov" rows="2" maxlength="300"></textarea>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="modal-footer gap-2">
                            <button type="button" class="btn-cancelar" data-bs-dismiss="modal">Cancelar</button>
                            <button type="submit" class="btn-guardar"><i class="bi bi-check-lg me-1"></i>Guardar Documento</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- MODAL EDITAR -->
        <c:if test="${not empty documentoEditar}">
            <div class="modal fade show" id="modalEditarDocumento" tabindex="-1" style="display:block;">
                <div class="modal-dialog modal-dialog-centered">
                    <div class="modal-content shadow-lg">
                        <form action="DocumentoExpedidoServlet" method="POST">
                            <input type="hidden" name="accion" value="actualizar">
                            <input type="hidden" name="txtId" value="${documentoEditar.id}">
                            <div class="modal-header">
                                <h5 class="modal-title"><i class="bi bi-pencil-square me-2" style="color:var(--gov-gold);"></i>Editar Documento</h5>
                                <a href="DocumentoExpedidoServlet?accion=listar" class="btn-close btn-close-white"></a>
                            </div>
                            <div class="modal-body">
                                <div class="field-group">
                                    <label class="field-label">Estado</label>
                                    <select name="txtEstado" class="form-select-gov">
                                        <option value="activo" ${documentoEditar.estado == 'activo' ? 'selected' : ''}>Activo</option>
                                        <option value="vigente" ${documentoEditar.estado == 'vigente' ? 'selected' : ''}>Vigente</option>
                                        <option value="vencido" ${documentoEditar.estado == 'vencido' ? 'selected' : ''}>Vencido</option>
                                        <option value="cancelado" ${documentoEditar.estado == 'cancelado' ? 'selected' : ''}>Cancelado</option>
                                    </select>
                                </div>
                                <div class="field-group" style="margin-bottom:0;">
                                    <label class="field-label">Observaciones</label>
                                    <textarea name="txtObservaciones" class="form-control-gov" rows="3" maxlength="300">${documentoEditar.observaciones}</textarea>
                                </div>
                            </div>
                            <div class="modal-footer gap-2">
                                <a href="DocumentoExpedidoServlet?accion=listar" class="btn-cancelar">Cancelar</a>
                                <button type="submit" class="btn-guardar"><i class="bi bi-check-lg me-1"></i>Actualizar Documento</button>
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
        <script>
                                                document.getElementById('topbar-date').textContent =
                                                        new Date().toLocaleDateString('es-CO', {weekday: 'long', year: 'numeric', month: 'long', day: 'numeric'});
                                                $(document).ready(function () {
                                                    $('#tablaDocumentos').DataTable({
                                                        responsive: true,
                                                        language: {url: 'https://cdn.datatables.net/plug-ins/1.13.6/i18n/es-ES.json'},
                                                        columnDefs: [{orderable: false, targets: -1}],
                                                        order: [[3, 'desc']],
                                                        pageLength: 10,
                                                        dom: '<"d-flex justify-content-between align-items-center px-0 py-3"lf>t<"d-flex justify-content-between align-items-center px-0 pt-2 pb-3"ip>'
                                                    });
                                                });
                                                function eliminar(id) {
                                                    if (confirm('¿Eliminar este documento?'))
                                                        window.location.href = 'DocumentoExpedidoServlet?accion=eliminar&id=' + id;
                                                }
        </script>
    </body>
</html>
