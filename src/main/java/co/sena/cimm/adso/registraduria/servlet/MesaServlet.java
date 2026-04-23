package co.sena.cimm.adso.registraduria.servlet;

import co.sena.cimm.adso.registraduria.dao.MesaDAO;
import co.sena.cimm.adso.registraduria.dao.MesaDAOImpl;
import co.sena.cimm.adso.registraduria.dao.ZonaDAO;
import co.sena.cimm.adso.registraduria.dao.ZonaDAOImpl;
import co.sena.cimm.adso.registraduria.model.Mesa;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "MesaServlet", urlPatterns = {"/MesaServlet"})
public class MesaServlet extends HttpServlet {

    private final MesaDAO dao = new MesaDAOImpl();
    private final ZonaDAO zonaDao = new ZonaDAOImpl();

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
        request.setAttribute("mesas", dao.listarTodos());
        request.setAttribute("zonas", zonaDao.listarTodos());
        request.getRequestDispatcher("mesas.jsp").forward(request, response);
    }

    private void prepararEdicion(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Mesa m = dao.buscarPorId(id);
        request.setAttribute("mesaEditar", m);
        request.setAttribute("mesas", dao.listarTodos());
        request.setAttribute("zonas", zonaDao.listarTodos());
        request.getRequestDispatcher("mesas.jsp").forward(request, response);
    }

    private void insertar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int idZon = Integer.parseInt(request.getParameter("txtIdZona"));
        int num = Integer.parseInt(request.getParameter("txtNumero"));
        int cap = Integer.parseInt(request.getParameter("txtCapacidad"));
        dao.insertar(new Mesa(0, idZon, num, cap));
        response.sendRedirect("MesaServlet?accion=listar");
    }

    private void actualizar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("txtId"));
        int idZon = Integer.parseInt(request.getParameter("txtIdZona"));
        int num = Integer.parseInt(request.getParameter("txtNumero"));
        int cap = Integer.parseInt(request.getParameter("txtCapacidad"));
        dao.actualizar(new Mesa(id, idZon, num, cap));
        response.sendRedirect("MesaServlet?accion=listar");
    }

    private void eliminar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        dao.eliminar(id);
        response.sendRedirect("MesaServlet?accion=listar");
    }
}