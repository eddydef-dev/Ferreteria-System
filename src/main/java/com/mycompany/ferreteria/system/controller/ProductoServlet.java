package com.mycompany.ferreteria.system.controller;


import com.mycompany.ferreteria.system.model.Producto;
import com.mycompany.ferreteria.system.service.ProductoService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;

@WebServlet("/productos")
public class ProductoServlet extends HttpServlet {
    private ProductoService productoService = new ProductoService();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            String action = request.getParameter("action");
            
            if ("list".equals(action)) {
                request.setAttribute("productos", productoService.obtenerTodosProductos());
                request.getRequestDispatcher("/admin/productos.jsp").forward(request, response);
            } else {
                // Por defecto mostrar lista de productos
                request.setAttribute("productos", productoService.obtenerTodosProductos());
                request.getRequestDispatcher("/admin/productos.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error al obtener productos: " + e.getMessage());
            request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            String action = request.getParameter("action");
            
            if ("create".equals(action)) {
                Producto producto = new Producto();
                producto.setCodigo(request.getParameter("codigo"));
                producto.setNombre(request.getParameter("nombre"));
                producto.setDescripcion(request.getParameter("descripcion"));
                producto.setPrecio(new BigDecimal(request.getParameter("precio")));
                producto.setStock(Integer.parseInt(request.getParameter("stock")));
                producto.setStockMinimo(Integer.parseInt(request.getParameter("stockMinimo")));
                
                productoService.agregarProducto(producto);
                request.setAttribute("success", "Producto agregado exitosamente");
            }
            
            // Redirigir correctamente después de POST
            response.sendRedirect(request.getContextPath() + "/productos?action=list");
        } catch (Exception e) {
            request.setAttribute("error", "Error al procesar producto: " + e.getMessage());
            request.getRequestDispatcher("/admin/productos.jsp").forward(request, response);
        }
    }
}