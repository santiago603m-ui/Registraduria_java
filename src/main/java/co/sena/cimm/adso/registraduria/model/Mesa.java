package co.sena.cimm.adso.registraduria.model;

public class Mesa {

    private int id;
    private int idZona;
    private int numeroMesa;
    private int capacidad;

    public Mesa() {
    }

    public Mesa(int id, int idZona, int numeroMesa, int capacidad) {
        this.id = id;
        this.idZona = idZona;
        this.numeroMesa = numeroMesa;
        this.capacidad = capacidad;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getIdZona() {
        return idZona;
    }

    public void setIdZona(int idZona) {
        this.idZona = idZona;
    }

    public int getNumeroMesa() {
        return numeroMesa;
    }

    public void setNumeroMesa(int numeroMesa) {
        this.numeroMesa = numeroMesa;
    }

    public int getCapacidad() {
        return capacidad;
    }

    public void setCapacidad(int capacidad) {
        this.capacidad = capacidad;
    }
}
