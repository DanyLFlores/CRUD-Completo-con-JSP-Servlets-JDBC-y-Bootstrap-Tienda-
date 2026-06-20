package controlador;

import dao.TipoProductoDAO;
import modelo.TipoProducto;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

@WebServlet(name = "CategoriaServlet", urlPatterns = {"/categorias"})
public class CategoriaServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        TipoProductoDAO dao = new TipoProductoDAO();

        try {
            List<TipoProducto> listaCategorias = dao.listarTodos();
            request.setAttribute("listaCategorias", listaCategorias);
            request.getRequestDispatcher("categorias.jsp").forward(request, response);

        } catch (SQLException e) {
            request.setAttribute("error", "Error al consultar las categorías: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
