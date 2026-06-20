package dao;

import conexion.Conexion;
import modelo.TipoProducto;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class TipoProductoDAO {

    public List<TipoProducto> listarTodos() throws SQLException {
        List<TipoProducto> lista = new ArrayList<>();
        String sql = "SELECT id, nombre FROM tipos_producto ORDER BY id";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                lista.add(new TipoProducto(rs.getInt("id"), rs.getString("nombre")));
            }
        }
        return lista;
    }

    public TipoProducto buscarPorId(int id) throws SQLException {
        String sql = "SELECT id, nombre FROM tipos_producto WHERE id = ?";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new TipoProducto(rs.getInt("id"), rs.getString("nombre"));
                }
            }
        }
        return null;
    }
}
