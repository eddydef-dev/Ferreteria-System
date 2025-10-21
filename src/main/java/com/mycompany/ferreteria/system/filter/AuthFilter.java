package com.mycompany.ferreteria.system.filter;


import com.mycompany.ferreteria.system.model.Usuario;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        String requestURI = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        
        // URLs públicas que no requieren autenticación
        boolean isPublicResource = requestURI.equals(contextPath + "/") ||
                                 requestURI.equals(contextPath + "/index.jsp") ||
                                 requestURI.equals(contextPath + "/login") ||
                                 requestURI.contains("/css/") ||
                                 requestURI.contains("/js/") ||
                                 requestURI.contains("/images/");
        
        if (isPublicResource) {
            chain.doFilter(request, response);
            return;
        }
        
        Usuario usuario = (session != null) ? (Usuario) session.getAttribute("usuario") : null;
        
        if (usuario == null) {
            httpResponse.sendRedirect(contextPath + "/index.jsp");
            return;
        }
        
        // Verificar permisos según el rol
        if (!tienePermiso(usuario, requestURI, contextPath)) {
            httpResponse.sendError(HttpServletResponse.SC_FORBIDDEN, "No tiene permisos para acceder a este recurso");
            return;
        }
        
        chain.doFilter(request, response);
    }
    
    private boolean tienePermiso(Usuario usuario, String requestURI, String contextPath) {
        String role = usuario.getRol();
        
        if (requestURI.startsWith(contextPath + "/admin/")) {
            return "ADMIN".equals(role);
        } else if (requestURI.startsWith(contextPath + "/bodega/")) {
            return "BODEGUERO".equals(role) || "ADMIN".equals(role);
        } else if (requestURI.startsWith(contextPath + "/ventas/")) {
            return "VENTAS".equals(role) || "ADMIN".equals(role);
        } else if (requestURI.startsWith(contextPath + "/caja/")) {
            return "CAJA".equals(role) || "ADMIN".equals(role);
        }
        
        return true;
    }
}
