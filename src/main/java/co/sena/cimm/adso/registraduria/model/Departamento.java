package co.sena.cimm.adso.registraduria.model;

public class Departamento {
    private int id;
    private String nombre;
    private String codigoDane;

    public Departamento() {
    }

    public Departamento(int id, String nombre, String codigoDane) {
        this.id = id;
        this.nombre = nombre;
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

    public String getCodigoDane() {
        return codigoDane;
    }

    public void setCodigoDane(String codigoDane) {
        this.codigoDane = codigoDane;
    }
}
