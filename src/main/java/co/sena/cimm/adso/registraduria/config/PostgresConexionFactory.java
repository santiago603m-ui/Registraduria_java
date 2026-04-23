package co.sena.cimm.adso.registraduria.config;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class PostgresConexionFactory implements ConexionFactory {

    private Properties props = new Properties();

    public PostgresConexionFactory() {
        try (InputStream input = getClass().getClassLoader().getResourceAsStream("db.properties")) {
            if (input == null) {
                System.err.println("Error: No se encontró el archivo db.properties");
                return;
            }
            props.load(input);
        } catch (IOException ex) {
            ex.printStackTrace();
        }
    }

    @Override
    public Connection crearConexion() throws SQLException {
        try {
            Class.forName(props.getProperty("db.driver"));
            return DriverManager.getConnection(
                props.getProperty("db.url"),
                props.getProperty("db.user"),
                props.getProperty("db.pass")
            );
        } catch (ClassNotFoundException e) {
            throw new SQLException("Error: Driver de PostgreSQL no encontrado", e);
        }
    }
}