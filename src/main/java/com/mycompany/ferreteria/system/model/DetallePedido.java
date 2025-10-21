package com.mycompany.ferreteria.system.model;


import java.io.Serializable;
import java.math.BigDecimal;

public class DetallePedido implements Serializable {
    private int idDetallePedido;
    private Pedido pedido;
    private Producto producto;
    private int cantidad;
    private BigDecimal precioVenta;
    private BigDecimal subtotal;
    
    public DetallePedido() {}
    
    // Getters y Setters
    public int getIdDetallePedido() { return idDetallePedido; }
    public void setIdDetallePedido(int idDetallePedido) { this.idDetallePedido = idDetallePedido; }
    
    public Pedido getPedido() { return pedido; }
    public void setPedido(Pedido pedido) { this.pedido = pedido; }
    
    public Producto getProducto() { return producto; }
    public void setProducto(Producto producto) { this.producto = producto; }
    
    public int getCantidad() { return cantidad; }
    public void setCantidad(int cantidad) { this.cantidad = cantidad; }
    
    public BigDecimal getPrecioVenta() { return precioVenta; }
    public void setPrecioVenta(BigDecimal precioVenta) { this.precioVenta = precioVenta; }
    
    public BigDecimal getSubtotal() { return subtotal; }
    public void setSubtotal(BigDecimal subtotal) { this.subtotal = subtotal; }
}