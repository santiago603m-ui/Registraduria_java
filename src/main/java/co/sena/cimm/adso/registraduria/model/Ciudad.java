package co.sena.cimm.adso.registraduria.model;

public class Ciudad {

    private int id;
    private String nombre;
    private int idDepartamento;
    private String nombreDepartamento;
    private String codigoDane;

    public Ciudad() {
    }

    public Ciudad(int id, String nombre, int idDepartamento, String nombreDepartamento, String codigoDane) {
        this.id = id;
        this.nombre = nombre;
        this.idDepartamento = idDepartamento;
        this.nombreDepartamento = nombreDepartamento;
        this.codigoDane = codigoDane;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre;
    }

    public void setNombre(String nombre) {
        this.nombre = nombre;
    }

    public int getIdDepartamento() {
        return idDepartamento;
    }

    public void setIdDepartamento(int idDepartamento) {
        this.idDepartamento = idDepartamento;
    }

    public String getNombreDepartamento() {
        return nombreDepartamento;
    }

    public void setNombreDepartamento(String nombreDepartamento) {
        this.nombreDepartamento = nombreDepartamento;
    }

    public String getCodigoDane() {
        return codigoDane;
    }

    public void setCodigoDane(String codigoDane) {
        this.codigoDane = codigoDane;
    }
}
