package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.config.ConexionGenerator;
import co.sena.cimm.adso.registraduria.model.Mesa;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MesaDAOImpl implements MesaDAO {

    @Override
    public boolean insertar(Mesa m) throws Exception {
        String sql = "INSERT INTO mesas_votacion (id_zona, numero_mesa, capacidad) VALUES (?, ?, ?)";
        try (Connection con = ConexionGenerator.obtenerConexion();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, m.getIdZona());
            ps.setInt(2, m.getNumeroMesa());
            ps.setInt(3, m.getCapacidad());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public List<Mesa> listarTodos() throws Exception {
        List<Mesa> lista = new ArrayList<>();
        String sql = "SELECT * FROM mesas_votacion ORDER BY id_zona ASC";
        try (Connection con = ConexionGenerator.obtenerConexion();
                Statement st = con.createStatement();
                ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                lista.add(mapearMesa(rs));
            }
        }
        return lista;
    }

    @Override
    public boolean actualizar(Mesa m) throws Exception {
        // Se incluye id_zona por si se requiere corregir la asignación de zona
        String sql = "UPDATE mesas_votacion SET id_zona=?, numero_mesa=?, capacidad=? WHERE id=?";
        try (Connection con = ConexionGenerator.obtenerConexion();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, m.getIdZona());
            ps.setInt(2, m.getNumeroMesa());
            ps.setInt(3, m.getCapacidad());
            ps.setInt(4, m.getId());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean eliminar(int id) throws Exception {
        String sql = "DELETE FROM mesas_votacion WHERE id = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public List<Mesa> listarPorZona(int idZona) throws Exception {
        List<Mesa> lista = new ArrayList<>();
        String sql = "SELECT * FROM mesas_votacion WHERE id_zona = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idZona);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearMesa(rs));
                }
            }
        }
        return lista;
    }

    @Override
    public Mesa buscarPorId(int id) throws Exception {
        String sql = "SELECT * FROM mesas_votacion WHERE id = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
                PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next())
                    return mapearMesa(rs);
            }
        }
        return null;
    }

    private Mesa mapearMesa(ResultSet rs) throws SQLException {
        return new Mesa(
                rs.getInt("id"), rs.getInt("id_zona"),
                rs.getInt("numero_mesa"), rs.getInt("capacidad"));
    }
    @Override
    public int contar() throws Exception {
        String sql = "SELECT COUNT(*) FROM mesas_votacion";
        try (Connection con = ConexionGenerator.obtenerConexion();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }
}