package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.model.Zona;
import java.util.List;

public interface ZonaDAO {
    boolean insertar(Zona zona) throws Exception;
    List<Zona> listarTodos() throws Exception;
    boolean actualizar(Zona zona) throws Exception;
    boolean eliminar(int id) throws Exception;
    List<Zona> listarPorCiudad(int idCiudad) throws Exception;
    Zona buscarPorId(int id) throws Exception; 
    int contar() throws Exception;
}