package co.sena.cimm.adso.registraduria.servlet;

import co.sena.cimm.adso.registraduria.config.ConfigLoader;
import co.sena.cimm.adso.registraduria.dao.*;
import co.sena.cimm.adso.registraduria.model.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.net.URLEncoder;
import java.nio.charset.StandardCharsets;

@WebServlet(name = "ConsultaPublicaServlet", urlPatterns = {"/ConsultaPublicaServlet"})
public class ConsultaPublicaServlet extends HttpServlet {

    private final CiudadanoDAO ciudadanoDao = new CiudadanoDAOImpl();
    private final MesaDAO mesaDao = new MesaDAOImpl();
    private final ZonaDAO zonaDao = new ZonaDAOImpl();
    private final CiudadDAO ciudadDao = new CiudadDAOImpl();
    private final DocumentoExpedidoDAO documentoDao = new DocumentoExpedidoDAOImpl();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String documento = request.getParameter("txtDocumento");
        String recaptchaResponse = request.getParameter("g-recaptcha-response");

        if (recaptchaResponse == null || !verificarRecaptcha(recaptchaResponse)) {
            request.setAttribute("error", "Verificación de humano fallida.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        try {
            Ciudadano c = ciudadanoDao.buscarPorDocumento(documento);
            if (c != null) {
                request.setAttribute("ciudadano", c);
                
                // Verificar estado del documento expedido del ciudadano
                java.util.List<DocumentoExpedido> docs = documentoDao.listarPorCiudadano(c.getId());
                if (!docs.isEmpty()) {
                    // Tomar el documento más reciente (último de la lista)
                    DocumentoExpedido docActivo = docs.get(docs.size() - 1);
                    String estadoDoc = docActivo.getEstado();
                    request.setAttribute("estadoDocumento", estadoDoc);
                    request.setAttribute("documentoExpedido", docActivo);
                }

                // Cargar información completa de votación
                if (c.getIdMesa() != null) {
                    Mesa mesa = mesaDao.buscarPorId(c.getIdMesa());
                    if (mesa != null) {
                        request.setAttribute("mesa", mesa);
                        Zona zona = zonaDao.buscarPorId(mesa.getIdZona());
                        if (zona != null) {
                            request.setAttribute("zona", zona);
                            Ciudad ciudad = ciudadDao.buscarPorId(zona.getIdCiudad());
                            request.setAttribute("ciudad", ciudad);
                        }
                    }
                }
                
                request.getRequestDispatcher("resultado_votante.jsp").forward(request, response);
            } else {
                request.setAttribute("error", "Documento no encontrado en el censo.");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Error de sistema: " + e.getMessage());
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }

    private boolean verificarRecaptcha(String res) {
        try {
            String secret = ConfigLoader.get("recaptcha.secret");
            if (secret == null || secret.isEmpty()) {
                System.err.println("ERROR: recaptcha.secret no configurado en app.properties");
                return false;
            }
            
            URL url = new URL("https://www.google.com/recaptcha/api/siteverify");
            HttpURLConnection conn = (HttpURLConnection) url.openConnection();
            conn.setRequestMethod("POST");
            conn.setDoOutput(true);
            conn.setRequestProperty("Content-Type", "application/x-www-form-urlencoded");
            
            String postParams = "secret=" + URLEncoder.encode(secret, StandardCharsets.UTF_8) 
                              + "&response=" + URLEncoder.encode(res, StandardCharsets.UTF_8);
            
            try (OutputStream os = conn.getOutputStream()) {
                os.write(postParams.getBytes(StandardCharsets.UTF_8));
            }
            
            try (InputStream is = conn.getInputStream()) {
                String json = new String(is.readAllBytes(), StandardCharsets.UTF_8);
                return json.contains("\"success\": true");
            }
        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}