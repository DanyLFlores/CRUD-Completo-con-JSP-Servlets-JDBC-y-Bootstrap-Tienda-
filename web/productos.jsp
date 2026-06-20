<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="modelo.Producto" %>
<%@ page import="modelo.TipoProducto" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tienda de Productos</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body { background-color: #f4f6f9; }
        .navbar-brand i { margin-right: 8px; }
        .categoria-titulo {
            border-left: 5px solid #0d6efd;
            padding-left: 12px;
            margin-top: 35px;
            margin-bottom: 15px;
            color: #2c3e50;
        }
        .table-container {
            background-color: #ffffff;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
            padding: 20px;
        }
        .badge-stock-bajo { background-color: #dc3545; }
        .badge-stock-ok { background-color: #198754; }
        .page-header-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 10px;
        }
        footer { margin-top: 50px; padding: 20px 0; text-align: center; color: #6c757d; }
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
                        <a class="nav-link" href="categorias">
                            <i class="bi bi-grid"></i> Categorías
                        </a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link active" href="productos">
                            <i class="bi bi-list-ul"></i> Todos los productos
                        </a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">

        <%
            TipoProducto categoria = (TipoProducto) request.getAttribute("categoria");
            List<Producto> listaProductos = (List<Producto>) request.getAttribute("listaProductos");
            String categoriaActual = "";
            boolean tablaAbierta = false;
        %>

        <div class="page-header-row mt-4">
            <div>
                <% if (categoria != null) { %>
                    <h1 class="fw-bold"><i class="bi bi-tag-fill"></i> <%= categoria.getNombre() %></h1>
                    <p class="text-muted">Productos de esta categoría</p>
                <% } else { %>
                    <h1 class="fw-bold"><i class="bi bi-box-seam"></i> Catálogo de Productos</h1>
                    <p class="text-muted">Listado completo agrupado por categoría</p>
                <% } %>
            </div>

            <a href="agregarProducto<%= categoria != null ? "?id_tipo=" + categoria.getId() : "" %>" class="btn btn-success">
                <i class="bi bi-plus-circle"></i> Agregar producto
            </a>
        </div>

        <% if (listaProductos == null || listaProductos.isEmpty()) { %>
            <div class="alert alert-warning mt-4" role="alert">
                <i class="bi bi-exclamation-triangle"></i> No hay productos registrados en esta categoría.
            </div>
        <% } else { %>

            <% for (Producto p : listaProductos) { %>

                <% if (categoria == null && !p.getNombreTipo().equals(categoriaActual)) {
                       categoriaActual = p.getNombreTipo();
                %>
                    <% if (tablaAbierta) { %>
                        </tbody></table></div>
                    <% } %>
                    <h3 class="categoria-titulo">
                        <i class="bi bi-tag-fill"></i> <%= categoriaActual %>
                    </h3>
                    <div class="table-container">
                    <table class="table table-striped table-hover align-middle mb-0">
                        <thead class="table-dark">
                            <tr><th>#</th><th>Nombre</th><th>Precio</th><th>Stock</th></tr>
                        </thead>
                        <tbody>
                <% tablaAbierta = true; %>
                <% } else if (categoria != null && !tablaAbierta) { %>
                    <div class="table-container mt-3">
                    <table class="table table-striped table-hover align-middle mb-0">
                        <thead class="table-dark">
                            <tr><th>#</th><th>Nombre</th><th>Precio</th><th>Stock</th></tr>
                        </thead>
                        <tbody>
                <% tablaAbierta = true; %>
                <% } %>

                        <tr>
                            <td><%= p.getId() %></td>
                            <td><%= p.getNombre() %></td>
                            <td>&#8353;<%= String.format("%,.2f", p.getPrecio()) %></td>
                            <td>
                                <% if (p.getStock() < 20) { %>
                                    <span class="badge badge-stock-bajo"><%= p.getStock() %> unid.</span>
                                <% } else { %>
                                    <span class="badge badge-stock-ok"><%= p.getStock() %> unid.</span>
                                <% } %>
                            </td>
                        </tr>

            <% } %>

            <% if (tablaAbierta) { %>
                </tbody></table></div>
            <% } %>

        <% } %>

    </div>

    <footer>
        <p>&copy; 2026 Tienda de Productos &mdash; Yuleys Daniela López Flores</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>