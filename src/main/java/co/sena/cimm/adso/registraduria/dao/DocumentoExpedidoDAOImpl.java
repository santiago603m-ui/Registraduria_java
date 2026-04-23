package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.config.ConexionGenerator;
import co.sena.cimm.adso.registraduria.model.DocumentoExpedido;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class DocumentoExpedidoDAOImpl implements DocumentoExpedidoDAO {

    @Override
    public boolean insertar(DocumentoExpedido d) throws Exception {
        // CORREGIDO: Ahora incluye fecha_vencimiento
        String sql = "INSERT INTO documentos_expedidos (id_ciudadano, tipo_documento, numero_serie, fecha_expedicion, fecha_vencimiento, estado, observaciones) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, d.getIdCiudadano());
            ps.setString(2, d.getTipoDocumento());
            ps.setString(3, d.getNumeroSerie());
            ps.setDate(4, new java.sql.Date(d.getFechaExpedicion().getTime()));
            if (d.getFechaVencimiento() != null) 
                ps.setDate(5, new java.sql.Date(d.getFechaVencimiento().getTime()));
            else 
                ps.setNull(5, Types.DATE);
            ps.setString(6, d.getEstado());
            ps.setString(7, d.getObservaciones());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public List<DocumentoExpedido> listarTodos() throws Exception {
        List<DocumentoExpedido> lista = new ArrayList<>();
        String sql = "SELECT * FROM documentos_expedidos";
        try (Connection con = ConexionGenerator.obtenerConexion();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                lista.add(mapearDocumento(rs));
            }
        }
        return lista;
    }

    @Override
    public boolean actualizar(DocumentoExpedido d) throws Exception {
        // Se mantienen solo estado y observaciones editables por reglas de negocio
        String sql = "UPDATE documentos_expedidos SET estado=?, observaciones=? WHERE id=?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setString(1, d.getEstado());
            ps.setString(2, d.getObservaciones());
            ps.setInt(3, d.getId());
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public boolean eliminar(int id) throws Exception {
        String sql = "DELETE FROM documentos_expedidos WHERE id = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        }
    }

    @Override
    public List<DocumentoExpedido> listarPorCiudadano(int idCiudadano) throws Exception {
        List<DocumentoExpedido> lista = new ArrayList<>();
        String sql = "SELECT * FROM documentos_expedidos WHERE id_ciudadano = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, idCiudadano);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    lista.add(mapearDocumento(rs));
                }
            }
        }
        return lista;
    }

    @Override
    public DocumentoExpedido buscarPorId(int id) throws Exception {
        String sql = "SELECT * FROM documentos_expedidos WHERE id = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return mapearDocumento(rs);
            }
        }
        return null;
    }

    private DocumentoExpedido mapearDocumento(ResultSet rs) throws SQLException {
        return new DocumentoExpedido(
            rs.getInt("id"), rs.getInt("id_ciudadano"),
            rs.getString("tipo_documento"), rs.getString("numero_serie"),
            rs.getDate("fecha_expedicion"), rs.getDate("fecha_vencimiento"),
            rs.getString("estado"), rs.getString("observaciones")
        );
    }
}