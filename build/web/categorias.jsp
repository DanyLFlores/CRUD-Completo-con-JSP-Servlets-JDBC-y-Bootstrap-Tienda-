<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="modelo.TipoProducto" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tienda - Categorías</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body { background-color: #f4f6f9; }
        .navbar-brand i { margin-right: 8px; }
        .card-categoria {
            border: none;
            border-radius: 14px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
            height: 100%;
        }
        .card-categoria:hover {
            transform: translateY(-6px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.12);
        }
        .card-icon-wrap {
            width: 64px;
            height: 64px;
            border-radius: 50%;
            background: linear-gradient(135deg, #0d6efd, #0a58ca);
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 16px;
        }
        .card-icon-wrap i {
            color: #fff;
            font-size: 28px;
        }
        footer {
            margin-top: 60px;
            padding: 20px 0;
            text-align: center;
            color: #6c757d;
        }
    </style>
</head>
<body>

    <nav class="navbar navbar-expand-lg navbar-dark bg-dark shadow-sm">
        <div class="container">
            <a class="navbar-brand" href="categorias">
                <i class="bi bi-shop"></i>Tienda
            </a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav ms-auto">
                    <li class="nav-item">
                        <a class="nav-link active" href="categorias">
                            <i class="bi bi-grid"></i> Categorías
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="productos">
                            <i class="bi bi-list-ul"></i> Todos los productos
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="agregarProducto">
                            <i class="bi bi-plus-circle"></i> Agregar producto
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">

        <div class="text-center mt-5 mb-4">
            <h1 class="fw-bold">Categorías de Productos</h1>
            <p class="text-muted">Selecciona una categoría para ver y administrar sus productos</p>
        </div>

        <%
            List<TipoProducto> listaCategorias = (List<TipoProducto>) request.getAttribute("listaCategorias");
        %>

        <% if (listaCategorias == null || listaCategorias.isEmpty()) { %>
            <div class="alert alert-warning" role="alert">
                <i class="bi bi-exclamation-triangle"></i> No hay categorías registradas.
            </div>
        <% } else { %>

            <div class="row g-4">
                <% for (TipoProducto cat : listaCategorias) { %>
                    <div class="col-md-4">
                        <div class="card card-categoria p-4 text-center">
                            <div class="d-flex flex-column align-items-center">
                                <div class="card-icon-wrap">
                                    <i class="bi bi-box-seam"></i>
                                </div>
                                <h4 class="fw-bold"><%= cat.getNombre() %></h4>
                                <p class="text-muted">Productos de la categoría <%= cat.getNombre() %></p>
                                <a href="productos?id_tipo=<%= cat.getId() %>" class="btn btn-primary mt-2">
                                    <i class="bi bi-eye"></i> Ver productos
                                </a>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>

        <% } %>

    </div>

    <footer>
      <p>&copy; 2026 Tienda de Productos &mdash; Yuleys Daniela López Flores</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>