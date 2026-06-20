package dao;

import conexion.Conexion;
import modelo.Producto;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ProductoDAO {

    public List<Producto> listarTodos() throws SQLException {
        List<Producto> lista = new ArrayList<>();
        String sql = "SELECT p.id, p.nombre, p.precio, p.stock, p.id_tipo, tp.nombre AS nombre_tipo " +
                     "FROM productos p JOIN tipos_producto tp ON p.id_tipo = tp.id " +
                     "ORDER BY tp.id, p.id";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                lista.add(new Producto(rs.getInt("id"), rs.getString("nombre"),
                        rs.getDouble("precio"), rs.getInt("stock"),
                        rs.getInt("id_tipo"), rs.getString("nombre_tipo")));
            }
        }
        return lista;
    }

    public List<Producto> listarPorTipo(int idTipo) throws SQLException {
        List<Producto> lista = new ArrayList<>();
        String sql = "SELECT p.id, p.nombre, p.precio, p.stock, p.id_tipo, tp.nombre AS nombre_tipo " +
                     "FROM productos p JOIN tipos_producto tp ON p.id_tipo = tp.id " +
                     "WHERE p.id_tipo = ? ORDER BY p.id";

        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idTipo);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(new Producto(rs.getInt("id"), rs.getString("nombre"),
                            rs.getDouble("precio"), rs.getInt("stock"),
                            rs.getInt("id_tipo"), rs.getString("nombre_tipo")));
                }
            }
        }
        return lista;
    }

    public void insertar(Producto producto) throws SQLException {
        String sql = "INSERT INTO productos (nombre, precio, stock, id_tipo) VALUES (?, ?, ?, ?)";
        try (Connection con = Conexion.getConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, producto.getNombre());
            ps.setDouble(2, producto.getPrecio());
            ps.setInt(3, producto.getStock());
            ps.setInt(4, producto.getIdTipo());
            ps.executeUpdate();
        }
    }
}
