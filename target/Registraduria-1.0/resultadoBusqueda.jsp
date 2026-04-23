<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Resultado de Búsqueda</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="row justify-content-center">
            <div class="col-md-6">
                <div class="card shadow-sm">
                    <div class="card-header bg-primary text-white">
                        <h5 class="mb-0"><i class="bi bi-search me-2"></i>Resultado de Búsqueda</h5>
                    </div>
                    <div class="card-body p-4">
                        <c:choose>
                            <c:when test="${not empty resultado}">
                                <div class="mb-3">
                                    <label class="text-muted small fw-bold">DOCUMENTO</label>
                                    <div class="h5">${resultado.numeroDocumento}</div>
                                </div>
                                <div class="mb-3">
                                    <label class="text-muted small fw-bold">NOMBRE COMPLETO</label>
                                    <div class="h5">${resultado.nombres} ${resultado.apellidos}</div>
                                </div>
                                <div class="mb-3">
                                    <label class="text-muted small fw-bold">MESA ASIGNADA</label>
                                    <div class="h5">
                                        <c:choose>
                                            <c:when test="${not empty resultado.idMesa}">Mesa ${resultado.idMesa}</c:when>
                                            <c:otherwise><span class="text-warning">Sin asignar</span></c:otherwise>
                                        </c:choose>
                                    </div>
                                </div>
                                <a href="CiudadanoServlet?accion=listar" class="btn btn-primary w-100">
                                    <i class="bi bi-arrow-left me-2"></i>Volver al listado
                                </a>
                            </c:when>
                            <c:otherwise>
                                <div class="alert alert-warning">
                                    <i class="bi bi-exclamation-triangle-fill me-2"></i>
                                    No se encontró ningún ciudadano con ese documento.
                                </div>
                                <a href="CiudadanoServlet?accion=listar" class="btn btn-secondary w-100">Volver</a>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>