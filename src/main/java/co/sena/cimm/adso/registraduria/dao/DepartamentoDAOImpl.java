package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.config.ConexionGenerator;
import co.sena.cimm.adso.registraduria.model.Departamento;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class DepartamentoDAOImpl implements DepartamentoDAO {

    @Override
    public List<Departamento> listarTodos() throws Exception {
        List<Departamento> lista = new ArrayList<>();
        String sql = "SELECT * FROM departamentos";
        try (Connection con = ConexionGenerator.obtenerConexion();
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                lista.add(new Departamento(
                    rs.getInt("id"),
                    rs.getString("nombre"),
                    rs.getString("codigo_dane")
                ));
            }
        }
        return lista;
    }

    @Override
    public Departamento buscarPorId(int id) throws Exception {
        String sql = "SELECT * FROM departamentos WHERE id = ?";
        try (Connection con = ConexionGenerator.obtenerConexion();
             PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Departamento(
                        rs.getInt("id"),
                        rs.getString("nombre"),
                        rs.getString("codigo_dane")
                    );
                }
            }
        }
        return null;
    }
}
