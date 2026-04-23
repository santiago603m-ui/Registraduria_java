package co.sena.cimm.adso.registraduria.config;

import java.io.IOException;
import java.io.InputStream;
import java.util.Properties;


public class ConfigLoader {
    private static final Properties props = new Properties();
    private static final String CONFIG_FILE = "properties.properties";

    static {
        try (InputStream input = ConfigLoader.class.getClassLoader().getResourceAsStream(CONFIG_FILE)) {
            if (input != null) {
                props.load(input);
            } else {
                System.err.println("ADVERTENCIA: No se encontró " + CONFIG_FILE + " en el classpath.");
            }
        } catch (IOException e) {
            e.printStackTrace();
        }
    }

    public static String get(String key) {
        return props.getProperty(key);
    }
}