package co.sena.cimm.adso.registraduria.servlet;

import co.sena.cimm.adso.registraduria.dao.CiudadDAO;
import co.sena.cimm.adso.registraduria.dao.CiudadDAOImpl;
import co.sena.cimm.adso.registraduria.dao.DepartamentoDAO;
import co.sena.cimm.adso.registraduria.dao.DepartamentoDAOImpl;
import co.sena.cimm.adso.registraduria.model.Ciudad;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "CiudadServlet", urlPatterns = {"/CiudadServlet"})
public class CiudadServlet extends HttpServlet {

    private final CiudadDAO dao = new CiudadDAOImpl();
    private final DepartamentoDAO depDao = new DepartamentoDAOImpl();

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
        request.setAttribute("ciudades", dao.listarTodos());
        request.setAttribute("departamentos", depDao.listarTodos());
        request.getRequestDispatcher("ciudades.jsp").forward(request, response);
    }

    private void prepararEdicion(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Ciudad c = dao.buscarPorId(id);
        request.setAttribute("ciudadEditar", c);
        request.setAttribute("ciudades", dao.listarTodos());
        request.setAttribute("departamentos", depDao.listarTodos());
        request.getRequestDispatcher("ciudades.jsp").forward(request, response);
    }

    private void insertar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String nom = request.getParameter("txtNombre");
        int idDep = Integer.parseInt(request.getParameter("txtIdDepartamento"));
        String dan = request.getParameter("txtDane");
        dao.insertar(new Ciudad(0, nom, idDep, null, dan));
        response.sendRedirect("CiudadServlet?accion=listar");
    }

    private void actualizar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("txtId"));
        String nom = request.getParameter("txtNombre");
        int idDep = Integer.parseInt(request.getParameter("txtIdDepartamento"));
        String dan = request.getParameter("txtDane");
        dao.actualizar(new Ciudad(id, nom, idDep, null, dan));
        response.sendRedirect("CiudadServlet?accion=listar");
    }

    private void eliminar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        dao.eliminar(id);
        response.sendRedirect("CiudadServlet?accion=listar");
    }
}