package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.model.Ciudad;
import java.util.List;

public interface CiudadDAO {
    boolean insertar(Ciudad ciudad) throws Exception;
    List<Ciudad> listarTodos() throws Exception;
    boolean actualizar(Ciudad ciudad) throws Exception;
    boolean eliminar(int id) throws Exception;
    Ciudad buscarPorId(int id) throws Exception;
}