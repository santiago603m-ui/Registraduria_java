package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.model.Ciudadano;
import java.util.List;

public interface CiudadanoDAO {
    boolean insertar(Ciudadano ciudadano) throws Exception;
    List<Ciudadano> listarTodos() throws Exception;
    boolean actualizar(Ciudadano ciudadano) throws Exception;
    boolean eliminar(int id) throws Exception;
    Ciudadano buscarPorDocumento(String numeroDocumento) throws Exception;
    Ciudadano buscarPorId(int id) throws Exception; 
    int contar() throws Exception;
}