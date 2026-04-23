package co.sena.cimm.adso.registraduria.servlet;

import co.sena.cimm.adso.registraduria.dao.CiudadanoDAO;
import co.sena.cimm.adso.registraduria.dao.CiudadanoDAOImpl;
import co.sena.cimm.adso.registraduria.dao.MesaDAO;
import co.sena.cimm.adso.registraduria.dao.MesaDAOImpl;
import co.sena.cimm.adso.registraduria.dao.ZonaDAO;
import co.sena.cimm.adso.registraduria.dao.ZonaDAOImpl;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "HomeServlet", urlPatterns = {"/inicio", ""})
public class HomeServlet extends HttpServlet {

    private final CiudadanoDAO ciudadanoDao = new CiudadanoDAOImpl();
    private final MesaDAO mesaDao = new MesaDAOImpl();
    private final ZonaDAO zonaDao = new ZonaDAOImpl();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("totalCiudadanos", ciudadanoDao.contar());
            request.setAttribute("totalMesas", mesaDao.contar());
            request.setAttribute("totalZonas", zonaDao.contar());
        } catch (Exception e) {
            e.printStackTrace();
            // Si falla el conteo, enviamos 0 o valores por defecto
            request.setAttribute("totalCiudadanos", 0);
            request.setAttribute("totalMesas", 0);
            request.setAttribute("totalZonas", 0);
        }
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}
