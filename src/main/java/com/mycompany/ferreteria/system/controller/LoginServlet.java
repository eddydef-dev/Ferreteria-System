package com.mycompany.ferreteria.system.controller;


import com.mycompany.ferreteria.system.model.Usuario;
import com.mycompany.ferreteria.system.service.UsuarioService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    private UsuarioService usuarioService = new UsuarioService();
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        
        try {
            Usuario usuario = usuarioService.autenticar(username, password);
            
            if (usuario != null && usuario.isActivo()) {
                HttpSession session = request.getSession();
                session.setAttribute("usuario", usuario);
                
                // Redirigir según el rol
                switch (usuario.getRol()) {
                    case "ADMIN":
                        response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
                        break;
                    case "BODEGUERO":
                        response.sendRedirect(request.getContextPath() + "/bodega/dashboard.jsp");
                        break;
                    case "VENTAS":
                        response.sendRedirect(request.getContextPath() + "/ventas/dashboard.jsp");
                        break;
                    case "CAJA":
                        response.sendRedirect(request.getContextPath() + "/caja/dashboard.jsp");
                        break;
                    default:
                        response.sendRedirect(request.getContextPath() + "/index.jsp");
                }
            } else {
                request.setAttribute("error", "Credenciales inválidas o usuario inactivo");
                request.getRequestDispatcher("index.jsp").forward(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("error", "Error en el sistema: " + e.getMessage());
            request.getRequestDispatcher("index.jsp").forward(request, response);
        }
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }
}