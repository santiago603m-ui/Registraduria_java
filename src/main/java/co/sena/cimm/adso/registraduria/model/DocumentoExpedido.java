package co.sena.cimm.adso.registraduria.model;

import java.util.Date;

public class DocumentoExpedido {

    private int id;
    private int idCiudadano;
    private String tipoDocumento;
    private String numeroSerie;
    private Date fechaExpedicion;
    private Date fechaVencimiento;
    private String estado;
    private String observaciones;

    public DocumentoExpedido() {
    }

    public DocumentoExpedido(int id, int idCiudadano, String tipoDocumento, String numeroSerie, Date fechaExpedicion, Date fechaVencimiento, String estado, String observaciones) {
        this.id = id;
        this.idCiudadano = idCiudadano;
        this.tipoDocumento = tipoDocumento;
        this.numeroSerie = numeroSerie;
        this.fechaExpedicion = fechaExpedicion;
        this.fechaVencimiento = fechaVencimiento;
        this.estado = estado;
        this.observaciones = observaciones;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getIdCiudadano() {
        return idCiudadano;
    }

    public void setIdCiudadano(int idCiudadano) {
        this.idCiudadano = idCiudadano;
    }

    public String getTipoDocumento() {
        return tipoDocumento;
    }

    public void setTipoDocumento(String tipoDocumento) {
        this.tipoDocumento = tipoDocumento;
    }

    public String getNumeroSerie() {
        return numeroSerie;
    }

    public void setNumeroSerie(String numeroSerie) {
        this.numeroSerie = numeroSerie;
    }

    public Date getFechaExpedicion() {
        return fechaExpedicion;
    }

    public void setFechaExpedicion(Date fechaExpedicion) {
        this.fechaExpedicion = fechaExpedicion;
    }

    public Date getFechaVencimiento() {
        return fechaVencimiento;
    }

    public void setFechaVencimiento(Date fechaVencimiento) {
        this.fechaVencimiento = fechaVencimiento;
    }

    public String getEstado() {
        return estado;
    }

    public void setEstado(String estado) {
        this.estado = estado;
    }

    public String getObservaciones() {
        return observaciones;
    }

    public void setObservaciones(String observaciones) {
        this.observaciones = observaciones;
    }
}
