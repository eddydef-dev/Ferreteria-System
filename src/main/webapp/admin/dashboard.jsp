<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Panel Admin");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-admin.jsp"/>

<div class="content">
    <div class="card">
        <h2>Bienvenido al Panel de Administración</h2>
        <p>Desde aquí puedes gestionar todos los aspectos del sistema.</p>
        
        <div style="display: grid; grid-template-columns: repeat(3, 1fr); gap: 1rem; margin-top: 2rem;">
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>📦 Productos</h3>
                <p style="font-size: 2rem; font-weight: bold; margin: 0;">25</p>
                <p>Gestionar inventario</p>
            </div>
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>👥 Usuarios</h3>
                <p style="font-size: 2rem; font-weight: bold; margin: 0;">4</p>
                <p>Gestionar usuarios del sistema</p>
            </div>
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>📊 Reportes</h3>
                <p style="font-size: 2rem; font-weight: bold; margin: 0;">5</p>
                <p>Ver reportes del sistema</p>
            </div>
        </div>
        
        <div style="margin-top: 2rem;">
            <h3>Acciones Rápidas</h3>
            <div style="display: flex; gap: 1rem; margin-top: 1rem;">
                <a href="productos?action=list">
                    <button style="padding: 0.75rem 1.5rem; background: #007bff; color: white; border: none; border-radius: 4px; cursor: pointer;">
                        ➕ Agregar Producto
                    </button>
                </a>
                <a href="usuarios?action=list">
                    <button style="padding: 0.75rem 1.5rem; background: #28a745; color: white; border: none; border-radius: 4px; cursor: pointer;">
                        👥 Crear Usuario
                    </button>
                </a>
                <a href="reportes.jsp">
                    <button style="padding: 0.75rem 1.5rem; background: #6c757d; color: white; border: none; border-radius: 4px; cursor: pointer;">
                        📈 Ver Reportes
                    </button>
                </a>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp"/>