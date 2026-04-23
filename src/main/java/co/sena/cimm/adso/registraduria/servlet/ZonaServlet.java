package co.sena.cimm.adso.registraduria.servlet;

import co.sena.cimm.adso.registraduria.dao.CiudadDAO;
import co.sena.cimm.adso.registraduria.dao.CiudadDAOImpl;
import co.sena.cimm.adso.registraduria.dao.ZonaDAO;
import co.sena.cimm.adso.registraduria.dao.ZonaDAOImpl;
import co.sena.cimm.adso.registraduria.model.Zona;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "ZonaServlet", urlPatterns = {"/ZonaServlet"})
public class ZonaServlet extends HttpServlet {

    private final ZonaDAO dao = new ZonaDAOImpl();
    private final CiudadDAO ciudadDao = new CiudadDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        try {
            switch (accion) {
                case "listarPorCiudad":
                    listarPorCiudad(request, response);
                    break;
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
            if (!response.isCommitted()) {
                request.setAttribute("error", e.getMessage());
                request.getRequestDispatcher("error.jsp").forward(request, response);
            }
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
            if (!response.isCommitted()) {
                request.setAttribute("error", e.getMessage());
                request.getRequestDispatcher("error.jsp").forward(request, response);
            }
        }
    }

    private void listar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        request.setAttribute("zonas", dao.listarTodos());
        request.setAttribute("ciudades", ciudadDao.listarTodos());
        request.getRequestDispatcher("zonas.jsp").forward(request, response);
    }

    private void listarPorCiudad(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int idCiu = Integer.parseInt(request.getParameter("idCiudad"));
        request.setAttribute("zonas", dao.listarPorCiudad(idCiu));
        request.setAttribute("ciudades", ciudadDao.listarTodos());
        request.getRequestDispatcher("zonas.jsp").forward(request, response);
    }

    private void prepararEdicion(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Zona z = dao.buscarPorId(id);
        request.setAttribute("zonaEditar", z);
        request.setAttribute("zonas", dao.listarTodos());
        request.setAttribute("ciudades", ciudadDao.listarTodos());
        request.getRequestDispatcher("zonas.jsp").forward(request, response);
    }

    private void insertar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int idCiu = Integer.parseInt(request.getParameter("txtIdCiudad"));
        String nom = request.getParameter("txtNombreZona");
        String pue = request.getParameter("txtPuesto");
        String dir = request.getParameter("txtDireccion");
        dao.insertar(new Zona(0, idCiu, nom, pue, dir));
        response.sendRedirect("ZonaServlet?accion=listar");
    }

    private void actualizar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("txtId"));
        int idCiu = Integer.parseInt(request.getParameter("txtIdCiudad"));
        String nom = request.getParameter("txtNombreZona");
        String pue = request.getParameter("txtPuesto");
        String dir = request.getParameter("txtDireccion");
        dao.actualizar(new Zona(id, idCiu, nom, pue, dir));
        response.sendRedirect("ZonaServlet?accion=listar");
    }

    private void eliminar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        dao.eliminar(id);
        response.sendRedirect("ZonaServlet?accion=listar");
    }
}