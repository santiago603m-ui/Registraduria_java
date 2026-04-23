package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.model.Mesa;
import java.util.List;

public interface MesaDAO {
    boolean insertar(Mesa mesa) throws Exception;
    List<Mesa> listarTodos() throws Exception;
    boolean actualizar(Mesa mesa) throws Exception;
    boolean eliminar(int id) throws Exception;
    List<Mesa> listarPorZona(int idZona) throws Exception;
    Mesa buscarPorId(int id) throws Exception; 
    int contar() throws Exception;
}