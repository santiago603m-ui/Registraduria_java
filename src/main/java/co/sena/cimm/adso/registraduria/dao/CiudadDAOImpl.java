package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.config.ConexionGenerator;
import co.sena.cimm.adso.registraduria.model.Ciudad;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CiudadDAOImpl implements CiudadDAO {

    @Override
    public boolean insertar(Ciudad c) throws Exception {
        String sql = "INSERT INTO ciudades (nombre, id_departamento, codigo_dane) VALUES (?, ?, ?)";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getNombre());
            ps.setInt(2, c.getIdDepartamento());
            ps.setString(3, c.getCodigoDane());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public List<Ciudad> listarTodos() throws Exception {
        List<Ciudad> lista = new ArrayList<>();
        String sql = "SELECT c.*, d.nombre as nombre_departamento FROM ciudades c INNER JOIN departamentos d ON c.id_departamento = d.id";
        try (Connection con = ConexionGenerator.obtenerConexion();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                lista.add(mapearCiudad(rs));
            }
        }
        return lista;
    }

    @Override
    public boolean actualizar(Ciudad c) throws Exception {
        String sql = "UPDATE ciudades SET nombre=?, id_departamento=?, codigo_dane=? WHERE id=?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, c.getNombre());
            ps.setInt(2, c.getIdDepartamento());
            ps.setString(3, c.getCodigoDane());
            ps.setInt(4, c.getId());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean eliminar(int id) throws Exception {
        String sql = "DELETE FROM ciudades WHERE id = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public Ciudad buscarPorId(int id) throws Exception {
        String sql = "SELECT c.*, d.nombre as nombre_departamento FROM ciudades c INNER JOIN departamentos d ON c.id_departamento = d.id WHERE c.id = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapearCiudad(rs);
            }
        }
        return null;
    }

    private Ciudad mapearCiudad(ResultSet rs) throws SQLException {
        return new Ciudad(
            rs.getInt("id"), 
            rs.getString("nombre"),
            rs.getInt("id_departamento"), 
            rs.getString("nombre_departamento"),
            rs.getString("codigo_dane")
        );
    }
}