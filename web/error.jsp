<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Error</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">
    <div class="container mt-5">
        <div class="alert alert-danger shadow-sm">
            <h4 class="alert-heading"><i class="bi bi-x-circle"></i> Ocurrió un error</h4>
            <p>${error}</p>
            <hr>
            <a href="productos" class="btn btn-outline-danger">Volver al catálogo</a>
        </div>
    </div>
</body>
</html>
