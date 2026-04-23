package co.sena.cimm.adso.registraduria.config;

import java.sql.Connection;
import java.sql.SQLException;

public class ConexionGenerator {

    public static Connection obtenerConexion() throws SQLException {
        ConexionFactory factory = new PostgresConexionFactory();
        return factory.crearConexion();
    }
}