<%@page contentType="text/html" pageEncoding="UTF-8" isErrorPage="true"%>
<%@taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Error del Sistema | Registraduría</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css">
        <style>
            body {
                background-color: #f8f9fc;
                height: 100vh;
                display: flex;
                align-items: center;
            }
            .error-container {
                max-width: 500px;
                margin: auto;
                text-align: center;
                background: white;
                padding: 40px;
                border-radius: 15px;
                box-shadow: 0 10px 30px rgba(0,0,0,0.05);
            }
            .error-icon {
                font-size: 80px;
                color: #e74c3c;
            }
            .btn-home {
                background-color: #003366;
                color: white;
                padding: 12px 30px;
                border-radius: 8px;
                text-decoration: none;
                font-weight: bold;
            }
            .btn-home:hover {
                background-color: #1155cc;
                color: white;
            }
        </style>
    </head>
    <body>

        <div class="error-container">
            <div class="error-icon mb-4">
                <i class="bi bi-exclamation-triangle-fill"></i>
            </div>
            <h1 class="fw-bold text-dark">¡Ups! Algo salió mal</h1>
            <p class="text-muted mb-4">
                Lo sentimos, ha ocurrido un error inesperado en el servidor. 
                Por favor, intenta volver a la página principal.
            </p>

            <div class="alert alert-light border small text-start mb-4">
                <strong>Detalle técnico:</strong><br>
                <span class="text-danger">${pageContext.exception.message}</span>
            </div>

            <a href="index.jsp" class="btn btn-home">
                <i class="bi bi-house-door me-2"></i>Volver al Inicio
            </a>
        </div>

    </body>
</html>