package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.config.ConexionGenerator;
import co.sena.cimm.adso.registraduria.model.Zona;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ZonaDAOImpl implements ZonaDAO {

    @Override
    public boolean insertar(Zona z) throws Exception {
        String sql = "INSERT INTO zonas_votacion (id_ciudad, nombre_zona, puesto_votacion, direccion) VALUES (?, ?, ?, ?)";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, z.getIdCiudad());
            ps.setString(2, z.getNombreZona());
            ps.setString(3, z.getPuestoVotacion());
            ps.setString(4, z.getDireccion());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public List<Zona> listarTodos() throws Exception {
        List<Zona> lista = new ArrayList<>();
        String sql = "SELECT z.*, c.nombre as nombre_ciudad FROM zonas_votacion z " +
                     "LEFT JOIN ciudades c ON z.id_ciudad = c.id";
        try (Connection con = ConexionGenerator.obtenerConexion();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                lista.add(mapearZona(rs));
            }
        }
        return lista;
    }

    @Override
    public boolean actualizar(Zona z) throws Exception {
        // CORREGIDO: Ahora incluye id_ciudad
        String sql = "UPDATE zonas_votacion SET id_ciudad=?, nombre_zona=?, puesto_votacion=?, direccion=? WHERE id=?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, z.getIdCiudad());
            ps.setString(2, z.getNombreZona());
            ps.setString(3, z.getPuestoVotacion());
            ps.setString(4, z.getDireccion());
            ps.setInt(5, z.getId());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean eliminar(int id) throws Exception {
        String sql = "DELETE FROM zonas_votacion WHERE id = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public List<Zona> listarPorCiudad(int idCiudad) throws Exception {
        List<Zona> lista = new ArrayList<>();
        String sql = "SELECT z.*, c.nombre as nombre_ciudad FROM zonas_votacion z " +
                     "LEFT JOIN ciudades c ON z.id_ciudad = c.id WHERE z.id_ciudad = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idCiudad);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearZona(rs));
                }
            }
        }
        return lista;
    }

    @Override
    public Zona buscarPorId(int id) throws Exception {
        String sql = "SELECT z.*, c.nombre as nombre_ciudad FROM zonas_votacion z " +
                     "LEFT JOIN ciudades c ON z.id_ciudad = c.id WHERE z.id = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapearZona(rs);
            }
        }
        return null;
    }

    private Zona mapearZona(ResultSet rs) throws SQLException {
        Zona z = new Zona(
            rs.getInt("id"), rs.getInt("id_ciudad"),
            rs.getString("nombre_zona"), rs.getString("puesto_votacion"),
            rs.getString("direccion")
        );
        // Intentar obtener el nombre de la ciudad si está presente en el ResultSet
        try {
            z.setNombreCiudad(rs.getString("nombre_ciudad"));
        } catch (SQLException e) {
            // No existe la columna en este ResultSet
        }
        return z;
    }
    @Override
    public int contar() throws Exception {
        String sql = "SELECT COUNT(*) FROM zonas_votacion";
        try (Connection con = ConexionGenerator.obtenerConexion();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            if (rs.next()) return rs.getInt(1);
        }
        return 0;
    }
}