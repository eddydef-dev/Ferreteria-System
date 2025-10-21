package com.mycompany.ferreteria.system.service;


import com.mycompany.ferreteria.system.dao.ProductoDAO;
import com.mycompany.ferreteria.system.model.Producto;
import java.sql.SQLException;
import java.util.List;

public class ProductoService {
    private ProductoDAO productoDAO = new ProductoDAO();
    
    public List<Producto> obtenerTodosProductos() throws SQLException {
        return productoDAO.obtenerTodos();
    }
    
    public void agregarProducto(Producto producto) throws SQLException {
        productoDAO.agregar(producto);
    }
    
    public void actualizarStock(int idProducto, int cantidad) throws SQLException {
        productoDAO.actualizarStock(idProducto, cantidad);
    }
    
    public Producto obtenerProductoPorId(int idProducto) throws SQLException {
        return productoDAO.obtenerPorId(idProducto);
    }
}