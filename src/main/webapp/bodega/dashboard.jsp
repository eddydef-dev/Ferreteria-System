<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"BODEGUERO".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Panel de Bodega");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-bodega.jsp"/>

<div class="content">
    <div class="card">
        <h2>Bienvenido al Panel de Bodega</h2>
        <p>Desde aquí puedes gestionar el inventario y los ingresos de productos.</p>
        
        <div class="grid-2">
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>📊 Gestión de Inventario</h3>
                <p>Ver y actualizar existencias de productos</p>
                <a href="inventario.jsp">
                    <button class="warning">Gestionar Inventario</button>
                </a>
            </div>
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>📥 Ingresos a Almacén</h3>
                <p>Registrar nuevos ingresos de productos</p>
                <a href="ingresos.jsp">
                    <button class="warning">Registrar Ingresos</button>
                </a>
            </div>
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>📈 Reportes de Stock</h3>
                <p>Generar reportes de inventario</p>
                <a href="reportes.jsp">
                    <button class="warning">Ver Reportes</button>
                </a>
            </div>
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>⚠️ Productos con Stock Bajo</h3>
                <p>Monitorear productos que necesitan reposición</p>
                <a href="stock-bajo.jsp">
                    <button class="warning">Ver Alertas</button>
                </a>
            </div>
        </div>
        
        <div style="margin-top: 2rem;">
            <h3>Resumen de Inventario</h3>
            <div class="grid-4">
                <div style="background: #d4edda; padding: 1rem; border-radius: 4px; text-align: center;">
                    <h4>Total Productos</h4>
                    <p style="font-size: 2rem; font-weight: bold; margin: 0;">25</p>
                </div>
                <div style="background: #fff3cd; padding: 1rem; border-radius: 4px; text-align: center;">
                    <h4>Stock Bajo</h4>
                    <p style="font-size: 2rem; font-weight: bold; margin: 0;">3</p>
                </div>
                <div style="background: #f8d7da; padding: 1rem; border-radius: 4px; text-align: center;">
                    <h4>Sin Stock</h4>
                    <p style="font-size: 2rem; font-weight: bold; margin: 0;">1</p>
                </div>
                <div style="background: #cce7ff; padding: 1rem; border-radius: 4px; text-align: center;">
                    <h4>Ingresos Hoy</h4>
                    <p style="font-size: 2rem; font-weight: bold; margin: 0;">2</p>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp"/>