package com.mycompany.ferreteria.system.controller;


import com.mycompany.ferreteria.system.model.Usuario;
import com.mycompany.ferreteria.system.service.UsuarioService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/usuarios")
public class UsuarioServlet extends HttpServlet {
    private UsuarioService usuarioService = new UsuarioService();
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            String action = request.getParameter("action");
            
            if ("list".equals(action)) {
                request.setAttribute("usuarios", usuarioService.obtenerTodosUsuarios());
                request.getRequestDispatcher("/admin/usuarios.jsp").forward(request, response);
            } else {
                request.setAttribute("usuarios", usuarioService.obtenerTodosUsuarios());
                request.getRequestDispatcher("/admin/usuarios.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error al obtener usuarios: " + e.getMessage());
            request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            String action = request.getParameter("action");
            
            if ("create".equals(action)) {
                Usuario usuario = new Usuario();
                usuario.setUsername(request.getParameter("username"));
                usuario.setPassword(request.getParameter("password"));
                usuario.setEmail(request.getParameter("email"));
                usuario.setRol(request.getParameter("rol"));
                
                usuarioService.crearUsuario(usuario);
                request.setAttribute("success", "Usuario agregado exitosamente");
            }
            
            response.sendRedirect(request.getContextPath() + "/usuarios?action=list");
        } catch (Exception e) {
            request.setAttribute("error", "Error al procesar usuario: " + e.getMessage());
            request.getRequestDispatcher("/admin/usuarios.jsp").forward(request, response);
        }
    }
}