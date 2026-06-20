<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="modelo.TipoProducto" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Agregar Producto</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css" rel="stylesheet">

    <style>
        body { background-color: #f4f6f9; }
        .navbar-brand i { margin-right: 8px; }
        .form-card {
            background-color: #ffffff;
            border-radius: 14px;
            box-shadow: 0 4px 16px rgba(0,0,0,0.08);
            padding: 35px;
            max-width: 560px;
            margin: 40px auto;
        }
        .form-card h2 { color: #2c3e50; margin-bottom: 25px; }
        label.form-label { font-weight: 600; color: #495057; }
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
                        <a class="nav-link" href="categorias"><i class="bi bi-grid"></i> Categorías</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link" href="productos"><i class="bi bi-list-ul"></i> Todos los productos</a>
                    </li>
                </ul>
            </div>
        </div>
    </nav>

    <div class="container">
        <%
            List<TipoProducto> listaCategorias = (List<TipoProducto>) request.getAttribute("listaCategorias");
            Integer idTipoPreseleccionado = (Integer) request.getAttribute("idTipoPreseleccionado");
        %>

        <div class="form-card">
            <h2 class="text-center"><i class="bi bi-plus-circle"></i> Agregar Producto</h2>

            <form action="productos" method="post">

                <div class="mb-3">
                    <label for="nombre" class="form-label">Nombre del producto</label>
                    <input type="text" class="form-control" id="nombre" name="nombre"
                           placeholder="Ej: Arroz" required maxlength="100">
                </div>

                <div class="mb-3">
                    <label for="precio" class="form-label">Precio (&#8353;)</label>
                    <input type="number" class="form-control" id="precio" name="precio"
                           placeholder="Ej: 1200.50" step="0.01" min="0" required>
                </div>

                <div class="mb-3">
                    <label for="stock" class="form-label">Stock (unidades)</label>
                    <input type="number" class="form-control" id="stock" name="stock"
                           placeholder="Ej: 50" min="0" required>
                </div>

                <div class="mb-4">
                    <label for="id_tipo" class="form-label">Categoría</label>
                    <select class="form-select" id="id_tipo" name="id_tipo" required>
                        <option value="" disabled <%= idTipoPreseleccionado == null ? "selected" : "" %>>
                            Selecciona una categoría
                        </option>
                        <% if (listaCategorias != null) {
                               for (TipoProducto cat : listaCategorias) { %>
                            <option value="<%= cat.getId() %>"
                                <%= (idTipoPreseleccionado != null && idTipoPreseleccionado == cat.getId()) ? "selected" : "" %>>
                                <%= cat.getNombre() %>
                            </option>
                        <% } } %>
                    </select>
                </div>

                <div class="d-flex justify-content-between">
                    <a href="categorias" class="btn btn-outline-secondary">
                        <i class="bi bi-arrow-left"></i> Cancelar
                    </a>
                    <button type="submit" class="btn btn-primary">
                        <i class="bi bi-check-circle"></i> Guardar producto
                    </button>
                </div>

            </form>
        </div>
    </div>

    <footer>
        <p>&copy; 2026 Tienda de Productos &mdash; Yuleys Daniela López Flores</p>
    </footer>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
