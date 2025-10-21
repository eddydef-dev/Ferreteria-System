package com.mycompany.ferreteria.system.controller;


import com.mycompany.ferreteria.system.model.Usuario;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        Usuario usuario = (session != null) ? (Usuario) session.getAttribute("usuario") : null;
        
        if (usuario == null) {
            response.sendRedirect(request.getContextPath() + "/index.jsp");
            return;
        }
        
        String destino = "/admin/dashboard.jsp"; // Por defecto
        
        switch (usuario.getRol()) {
            case "ADMIN":
                destino = "/admin/dashboard.jsp";
                break;
            case "BODEGUERO":
                destino = "/bodega/dashboard.jsp";
                break;
            case "VENTAS":
                destino = "/ventas/dashboard.jsp";
                break;
            case "CAJA":
                destino = "/caja/dashboard.jsp";
                break;
        }
        
        request.getRequestDispatcher(destino).forward(request, response);
    }
}