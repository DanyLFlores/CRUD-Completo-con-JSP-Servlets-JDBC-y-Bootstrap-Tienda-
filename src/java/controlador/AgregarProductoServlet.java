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

@WebServlet(name = "AgregarProductoServlet", urlPatterns = {"/agregarProducto"})
public class AgregarProductoServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        TipoProductoDAO tipoDao = new TipoProductoDAO();

        try {
            List<TipoProducto> listaCategorias = tipoDao.listarTodos();
            request.setAttribute("listaCategorias", listaCategorias);

            String idTipoParam = request.getParameter("id_tipo");
            if (idTipoParam != null && !idTipoParam.isEmpty()) {
                request.setAttribute("idTipoPreseleccionado", Integer.parseInt(idTipoParam));
            }

            request.getRequestDispatcher("agregarProducto.jsp").forward(request, response);

        } catch (SQLException e) {
            request.setAttribute("error", "Error al cargar categorias: " + e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }
}
