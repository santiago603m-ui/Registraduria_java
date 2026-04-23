package co.sena.cimm.adso.registraduria.model;

public class Zona {

    private int id;
    private int idCiudad;
    private String nombreCiudad; // Para visualización
    private String nombreZona;
    private String puestoVotacion;
    private String direccion;

    public Zona() {
    }

    public Zona(int id, int idCiudad, String nombreZona, String puestoVotacion, String direccion) {
        this.id = id;
        this.idCiudad = idCiudad;
        this.nombreZona = nombreZona;
        this.puestoVotacion = puestoVotacion;
        this.direccion = direccion;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getIdCiudad() {
        return idCiudad;
    }

    public void setIdCiudad(int idCiudad) {
        this.idCiudad = idCiudad;
    }

    public String getNombreCiudad() {
        return nombreCiudad;
    }

    public void setNombreCiudad(String nombreCiudad) {
        this.nombreCiudad = nombreCiudad;
    }

    public String getNombreZona() {
        return nombreZona;
    }

    public void setNombreZona(String nombreZona) {
        this.nombreZona = nombreZona;
    }

    public String getPuestoVotacion() {
        return puestoVotacion;
    }

    public void setPuestoVotacion(String puestoVotacion) {
        this.puestoVotacion = puestoVotacion;
    }

    public String getDireccion() {
        return direccion;
    }

    public void setDireccion(String direccion) {
        this.direccion = direccion;
    }
}
