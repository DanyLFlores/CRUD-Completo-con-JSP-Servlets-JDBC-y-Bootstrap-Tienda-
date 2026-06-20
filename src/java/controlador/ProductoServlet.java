package controlador;

import dao.ProductoDAO;
import dao.TipoProductoDAO;
import modelo.Producto;
import modelo.TipoProducto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "ProductoServlet", urlPatterns = {"/productos"})
public class ProductoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ProductoDAO dao = new ProductoDAO();
        TipoProductoDAO tipoDao = new TipoProductoDAO();

        String idTipoParam = request.getParameter("id_tipo");

        try {
            List<Producto> listaProductos;

            if (idTipoParam != null && !idTipoParam.isEmpty()) {
                int idTipo = Integer.parseInt(idTipoParam);
                listaProductos = dao.listarPorTipo(idTipo);

                TipoProducto categoria = tipoDao.buscarPorId(idTipo);
                request.setAttribute("categoria", categoria);
            } else {
                listaProductos = dao.listarTodos();
            }

            request.setAttribute("listaProductos", listaProductos);
            request.getRequestDispatcher("productos.jsp").forward(request, response);

        } catch (SQLException e) {
            request.setAttribute("error", "Error al consultar la base de datos: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "El identificador de categoria no es valido.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        ProductoDAO dao = new ProductoDAO();

        try {
            String nombre = request.getParameter("nombre");
            double precio = Double.parseDouble(request.getParameter("precio"));
            int stock = Integer.parseInt(request.getParameter("stock"));
            int idTipo = Integer.parseInt(request.getParameter("id_tipo"));

            Producto nuevo = new Producto();
            nuevo.setNombre(nombre);
            nuevo.setPrecio(precio);
            nuevo.setStock(stock);
            nuevo.setIdTipo(idTipo);

            dao.insertar(nuevo);

            response.sendRedirect("productos?id_tipo=" + idTipo);

        } catch (SQLException e) {
            request.setAttribute("error", "Error al guardar el producto: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Verifica que precio y stock sean numeros validos.");
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
