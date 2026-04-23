package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.model.DocumentoExpedido;
import java.util.List;

public interface DocumentoExpedidoDAO {
    boolean insertar(DocumentoExpedido documento) throws Exception;
    List<DocumentoExpedido> listarTodos() throws Exception;
    boolean actualizar(DocumentoExpedido documento) throws Exception;
    boolean eliminar(int id) throws Exception;
    List<DocumentoExpedido> listarPorCiudadano(int idCiudadano) throws Exception;
    DocumentoExpedido buscarPorId(int id) throws Exception;
}