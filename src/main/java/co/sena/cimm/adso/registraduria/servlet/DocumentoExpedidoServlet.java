package co.sena.cimm.adso.registraduria.servlet;

import co.sena.cimm.adso.registraduria.dao.CiudadanoDAO;
import co.sena.cimm.adso.registraduria.dao.CiudadanoDAOImpl;
import co.sena.cimm.adso.registraduria.dao.DocumentoExpedidoDAO;
import co.sena.cimm.adso.registraduria.dao.DocumentoExpedidoDAOImpl;
import co.sena.cimm.adso.registraduria.model.DocumentoExpedido;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;

@WebServlet(name = "DocumentoExpedidoServlet", urlPatterns = {"/DocumentoExpedidoServlet"})
public class DocumentoExpedidoServlet extends HttpServlet {

    private final DocumentoExpedidoDAO dao = new DocumentoExpedidoDAOImpl();
    private final CiudadanoDAO ciudadanoDao = new CiudadanoDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        try {
            switch (accion) {
                case "eliminar":
                    eliminar(request, response);
                    break;
                case "editar":
                    prepararEdicion(request, response);
                    break;
                default:
                    listar(request, response);
                    break;
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        String accion = request.getParameter("accion");
        try {
            if ("insertar".equals(accion)) {
                insertar(request, response);
            } else if ("actualizar".equals(accion)) {
                actualizar(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", e.getMessage());
            request.getRequestDispatcher("error.jsp").forward(request, response);
        }
    }

    private void listar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        request.setAttribute("documentos", dao.listarTodos());
        request.setAttribute("listaCiudadanos", ciudadanoDao.listarTodos());
        request.getRequestDispatcher("documentos.jsp").forward(request, response);
    }

    private void prepararEdicion(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        DocumentoExpedido d = dao.buscarPorId(id);
        request.setAttribute("documentoEditar", d);
        request.setAttribute("documentos", dao.listarTodos());
        request.setAttribute("listaCiudadanos", ciudadanoDao.listarTodos());
        request.getRequestDispatcher("documentos.jsp").forward(request, response);
    }

    private void insertar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        int idCiu = Integer.parseInt(request.getParameter("txtIdCiudadano"));
        String tipo = request.getParameter("txtTipo");
        String serie = request.getParameter("txtSerie");
        java.util.Date fecExp = sdf.parse(request.getParameter("txtFechaExp"));
        
        java.util.Date fecVenc = null;
        String fecVencStr = request.getParameter("txtFechaVenc");
        if (fecVencStr != null && !fecVencStr.isEmpty()) {
            fecVenc = sdf.parse(fecVencStr);
        }
        
        String est = request.getParameter("txtEstado");
        String obs = request.getParameter("txtObservaciones");
        
        dao.insertar(new DocumentoExpedido(0, idCiu, tipo, serie, fecExp, fecVenc, est, obs));
        response.sendRedirect("DocumentoExpedidoServlet?accion=listar");
    }

    private void actualizar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("txtId"));
        String est = request.getParameter("txtEstado");
        String obs = request.getParameter("txtObservaciones");
        
        DocumentoExpedido d = dao.buscarPorId(id);
        d.setEstado(est);
        d.setObservaciones(obs);
        dao.actualizar(d);
        response.sendRedirect("DocumentoExpedidoServlet?accion=listar");
    }

    private void eliminar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        dao.eliminar(id);
        response.sendRedirect("DocumentoExpedidoServlet?accion=listar");
    }
}