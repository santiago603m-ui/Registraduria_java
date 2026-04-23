package co.sena.cimm.adso.registraduria.dao;

import co.sena.cimm.adso.registraduria.model.Departamento;
import java.util.List;

public interface DepartamentoDAO {
    List<Departamento> listarTodos() throws Exception;
    Departamento buscarPorId(int id) throws Exception;
}
