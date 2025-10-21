package com.mycompany.ferreteria.system.controller;


import com.mycompany.ferreteria.system.model.Cliente;
import com.mycompany.ferreteria.system.service.ClienteService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/clientes")
public class ClienteServlet extends HttpServlet {
    private ClienteService clienteService = new ClienteService();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            String action = request.getParameter("action");
            
            if ("list".equals(action)) {
                request.setAttribute("clientes", clienteService.obtenerTodosClientes());
                request.getRequestDispatcher("/admin/clientes.jsp").forward(request, response);
            } else {
                request.setAttribute("clientes", clienteService.obtenerTodosClientes());
                request.getRequestDispatcher("/admin/clientes.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error al obtener clientes: " + e.getMessage());
            request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            String action = request.getParameter("action");
            
            if ("create".equals(action)) {
                Cliente cliente = new Cliente();
                cliente.setNombre(request.getParameter("nombre"));
                cliente.setNit(request.getParameter("nit"));
                cliente.setTelefono(request.getParameter("telefono"));
                cliente.setEmail(request.getParameter("email"));
                cliente.setDireccion(request.getParameter("direccion"));
                
                clienteService.agregarCliente(cliente);
                request.setAttribute("success", "Cliente agregado exitosamente");
            }
            
            response.sendRedirect(request.getContextPath() + "/clientes?action=list");
        } catch (Exception e) {
            request.setAttribute("error", "Error al procesar cliente: " + e.getMessage());
            request.getRequestDispatcher("/admin/clientes.jsp").forward(request, response);
        }
    }
}