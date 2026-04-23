package co.sena.cimm.adso.registraduria.servlet;

import co.sena.cimm.adso.registraduria.dao.CiudadanoDAO;
import co.sena.cimm.adso.registraduria.dao.CiudadanoDAOImpl;
import co.sena.cimm.adso.registraduria.dao.MesaDAO;
import co.sena.cimm.adso.registraduria.dao.MesaDAOImpl;
import co.sena.cimm.adso.registraduria.model.Ciudadano;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet(name = "CiudadanoServlet", urlPatterns = {"/CiudadanoServlet"})
public class CiudadanoServlet extends HttpServlet {

    private final CiudadanoDAO dao = new CiudadanoDAOImpl();
    private final MesaDAO mesaDao = new MesaDAOImpl();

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
                case "buscar":
                    buscar(request, response);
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
        request.setAttribute("lista", dao.listarTodos());
        request.setAttribute("mesas", mesaDao.listarTodos()); // Para selects
        request.getRequestDispatcher("ciudadanos.jsp").forward(request, response);
    }

    private void buscar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        String doc = request.getParameter("txtDocumento");
        Ciudadano c = dao.buscarPorDocumento(doc);
        request.setAttribute("resultado", c);
        request.getRequestDispatcher("resultadoBusqueda.jsp").forward(request, response);
    }

    private void prepararEdicion(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        Ciudadano c = dao.buscarPorId(id);
        request.setAttribute("ciudadanoEditar", c);
        request.setAttribute("lista", dao.listarTodos());
        request.setAttribute("mesas", mesaDao.listarTodos());
        request.getRequestDispatcher("ciudadanos.jsp").forward(request, response);
    }

    private void insertar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        Ciudadano c = capturarDatos(request);
        dao.insertar(c);
        response.sendRedirect("CiudadanoServlet?accion=listar");
    }

    private void actualizar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        Ciudadano c = capturarDatos(request);
        c.setId(Integer.parseInt(request.getParameter("txtId")));
        dao.actualizar(c);
        response.sendRedirect("CiudadanoServlet?accion=listar");
    }

    private void eliminar(HttpServletRequest request, HttpServletResponse response) throws Exception {
        int id = Integer.parseInt(request.getParameter("id"));
        dao.eliminar(id);
        response.sendRedirect("CiudadanoServlet?accion=listar");
    }

    private Ciudadano capturarDatos(HttpServletRequest request) throws Exception {
        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String doc = request.getParameter("txtDocumento");
        String nom = request.getParameter("txtNombres");
        String ape = request.getParameter("txtApellidos");
        Date fecha = sdf.parse(request.getParameter("txtFecha"));
        String bar = request.getParameter("txtBarrio");
        String tel = request.getParameter("txtTelefono");
        String cor = request.getParameter("txtCorreo");
        String mesaStr = request.getParameter("txtIdMesa");
        Integer mesa = (mesaStr != null && !mesaStr.isEmpty()) ? Integer.parseInt(mesaStr) : null;

        return new Ciudadano(0, doc, nom, ape, fecha, bar, tel, cor, mesa, null);
    }
}