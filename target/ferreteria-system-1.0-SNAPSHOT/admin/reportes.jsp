<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Reportes");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-admin.jsp"/>

<div class="content">
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Reportes del Sistema</h2>
        </div>
        <p>Genera reportes de inventario, ventas y operaciones del sistema.</p>
        
        <div class="grid-2">
            <div class="card" style="text-align: center;">
                <h3>📦 Reporte de Inventario</h3>
                <p>Estado actual del inventario de productos</p>
                <form action="../reportes" method="get" style="margin-top: 1rem;">
                    <input type="hidden" name="tipo" value="inventario">
                    <button type="submit" class="primary">Generar Reporte PDF</button>
                </form>
            </div>
            
            <div class="card" style="text-align: center;">
                <h3>💰 Reporte de Ventas</h3>
                <p>Ventas realizadas por período</p>
                <form action="../reportes" method="get" style="margin-top: 1rem;">
                    <input type="hidden" name="tipo" value="ventas">
                    <div class="form-group">
                        <label for="fechaInicio">Fecha Inicio:</label>
                        <input type="date" id="fechaInicio" name="fechaInicio" required>
                    </div>
                    <div class="form-group">
                        <label for="fechaFin">Fecha Fin:</label>
                        <input type="date" id="fechaFin" name="fechaFin" required>
                    </div>
                    <button type="submit" class="primary">Generar Reporte PDF</button>
                </form>
            </div>
            
            <div class="card" style="text-align: center;">
                <h3>⚠️ Productos con Stock Bajo</h3>
                <p>Productos que necesitan reposición</p>
                <form action="../reportes" method="get" style="margin-top: 1rem;">
                    <input type="hidden" name="tipo" value="stock-bajo">
                    <button type="submit" class="warning">Generar Reporte PDF</button>
                </form>
            </div>
            
            <div class="card" style="text-align: center;">
                <h3>👥 Reporte de Usuarios</h3>
                <p>Listado de usuarios del sistema</p>
                <form action="../reportes" method="get" style="margin-top: 1rem;">
                    <input type="hidden" name="tipo" value="usuarios">
                    <button type="submit" class="info">Generar Reporte PDF</button>
                </form>
            </div>
        </div>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Estadísticas del Sistema</h2>
        </div>
        <div class="grid-4">
            <div style="background: #d4edda; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Total Productos</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #155724;">25</p>
                <small>En inventario</small>
            </div>
            <div style="background: #cce7ff; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Ventas del Mes</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #004085;">48</p>
                <small>Pedidos procesados</small>
            </div>
            <div style="background: #fff3cd; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Stock Bajo</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #856404;">3</p>
                <small>Necesitan reposición</small>
            </div>
            <div style="background: #f8d7da; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Usuarios Activos</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #721c24;">4</p>
                <small>En el sistema</small>
            </div>
        </div>
        
        <div style="margin-top: 2rem;">
            <h3>Resumen de Actividad Reciente</h3>
            <table>
                <thead>
                    <tr>
                        <th>Fecha</th>
                        <th>Usuario</th>
                        <th>Actividad</th>
                        <th>Detalles</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>2024-01-15 10:30</td>
                        <td>admin</td>
                        <td>Nuevo producto</td>
                        <td>Martillo 16oz agregado</td>
                    </tr>
                    <tr>
                        <td>2024-01-15 09:15</td>
                        <td>ventas</td>
                        <td>Venta realizada</td>
                        <td>Pedido #00125 por Q450.00</td>
                    </tr>
                    <tr>
                        <td>2024-01-14 16:45</td>
                        <td>bodega</td>
                        <td>Ingreso a almacén</td>
                        <td>50 unidades de destornilladores</td>
                    </tr>
                    <tr>
                        <td>2024-01-14 14:20</td>
                        <td>caja</td>
                        <td>Factura generada</td>
                        <td>Factura #F-00124 por Q285.75</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script>
    // Establecer fechas por defecto para reportes
    document.getElementById('fechaInicio').value = new Date(new Date().getFullYear(), new Date().getMonth(), 1).toISOString().split('T')[0];
    document.getElementById('fechaFin').value = new Date().toISOString().split('T')[0];
</script>

<jsp:include page="../includes/footer.jsp"/>