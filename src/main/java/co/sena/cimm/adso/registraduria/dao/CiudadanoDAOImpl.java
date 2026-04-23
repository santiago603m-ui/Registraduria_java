package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.config.ConexionGenerator;
import co.sena.cimm.adso.registraduria.model.Ciudadano;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CiudadanoDAOImpl implements CiudadanoDAO {

    @Override
    public boolean insertar(Ciudadano c) throws Exception {
        String sql = "INSERT INTO ciudadanos (numero_documento, nombres, apellidos, fecha_nacimiento, vereda_barrio, telefono, correo, id_mesa) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getNumeroDocumento());
            ps.setString(2, c.getNombres());
            ps.setString(3, c.getApellidos());
            ps.setDate(4, new java.sql.Date(c.getFechaNacimiento().getTime()));
            ps.setString(5, c.getVeredaBarrio());
            ps.setString(6, c.getTelefono());
            ps.setString(7, c.getCorreo());
            if (c.getIdMesa() != null) ps.setInt(8, c.getIdMesa()); else ps.setNull(8, Types.INTEGER);
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public List<Ciudadano> listarTodos() throws Exception {
        List<Ciudadano> lista = new ArrayList<>();
        String sql = "SELECT c.*, m.numero_mesa FROM ciudadanos c LEFT JOIN mesas_votacion m ON c.id_mesa = m.id";
        try (Connection con = ConexionGenerator.obtenerConexion();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                lista.add(mapearCiudadano(rs));
            }
        }
        return lista;
    }

    @Override
    public boolean actualizar(Ciudadano c) throws Exception {
        // CORREGIDO: Ahora actualiza fecha_nacimiento, vereda_barrio, telefono, correo e id_mesa
        String sql = "UPDATE ciudadanos SET nombres=?, apellidos=?, fecha_nacimiento=?, vereda_barrio=?, telefono=?, correo=?, id_mesa=? WHERE id=?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getNombres());
            ps.setString(2, c.getApellidos());
            ps.setDate(3, new java.sql.Date(c.getFechaNacimiento().getTime()));
            ps.setString(4, c.getVeredaBarrio());
            ps.setString(5, c.getTelefono());
            ps.setString(6, c.getCorreo());
            if (c.getIdMesa() != null) ps.setInt(7, c.getIdMesa()); else ps.setNull(7, Types.INTEGER);
            ps.setInt(8, c.getId());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean eliminar(int id) throws Exception {
        String sql = "DELETE FROM ciudadanos WHERE id = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public Ciudadano buscarPorDocumento(String numeroDocumento) throws Exception {
        String sql = "SELECT c.*, m.numero_mesa FROM ciudadanos c LEFT JOIN mesas_votacion m ON c.id_mesa = m.id WHERE c.numero_documento = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, numeroDocumento);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapearCiudadano(rs);
            }
        }
        return null;
    }

    @Override
    public Ciudadano buscarPorId(int id) throws Exception {
        String sql = "SELECT c.*, m.numero_mesa FROM ciudadanos c LEFT JOIN mesas_votacion m ON c.id_mesa = m.id WHERE c.id = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapearCiudadano(rs);
            }
        }
        return null;
    }

    private Ciudadano mapearCiudadano(ResultSet rs) throws SQLException {
        Ciudadano c = new Ciudadano(
            rs.getInt("id"), rs.getString("numero_documento"),
            rs.getString("nombres"), rs.getString("apellidos"),
            rs.getDate("fecha_nacimiento"), rs.getString("vereda_barrio"),
            rs.getString("telefono"), rs.getString("correo"),
            (Integer) rs.getObject("id_mesa"),
            rs.getTimestamp("fecha_registro")
        );
        // Intentar obtener el numero de mesa si está presente
        try {
            c.setNumeroMesa((Integer) rs.getObject("numero_mesa"));
        } catch (SQLException e) {
            // Columna no presente
        }
        return c;
    }
    @Override
    public int contar() throws Exception {
        String sql = "SELECT COUNT(*) FROM ciudadanos";
        try (Connection con = ConexionGenerator.obtenerConexion();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }
}