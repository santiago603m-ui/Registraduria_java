package co.sena.cimm.adso.registraduria.filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;


@WebFilter(filterName = "FiltroAuth", urlPatterns = {
    "/ciudadanos.jsp", "/zonas.jsp", "/mesas.jsp", "/ciudades.jsp", "/documentos.jsp",
    "/CiudadanoServlet", "/ZonaServlet", "/MesaServlet", "/CiudadServlet", 
    "/DocumentoExpedidoServlet", "/resultadoBusqueda.jsp"
})
public class FiltroAuth implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse res = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);
        String path = req.getRequestURI();
        
        // Permitir recursos públicos
        if (path.contains("index.jsp") || path.contains("AuthServlet") || 
            path.contains("ConsultaPublicaServlet") || path.contains("LogoutServlet") ||
            path.contains("css") || path.contains("js") || path.contains("images")) {
            chain.doFilter(request, response);
            return;
        }

        if (session != null && session.getAttribute("usuario") != null) {
            chain.doFilter(request, response);
        } else {
            res.sendRedirect("index.jsp?error=sesion");
        }
    }
}