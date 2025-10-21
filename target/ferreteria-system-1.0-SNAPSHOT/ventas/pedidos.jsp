<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"VENTAS".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Pedidos");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-ventas.jsp"/>

<div class="content">
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">📋 Gestión de Pedidos</h2>
        </div>
        
        <div style="display: flex; gap: 1rem; margin-bottom: 1rem;">
            <button class="success" onclick="filtrarPedidos('todos')">Todos</button>
            <button class="warning" onclick="filtrarPedidos('pendientes')">Pendientes</button>
            <button class="primary" onclick="filtrarPedidos('pagados')">Pagados</button>
            <button class="secondary" onclick="filtrarPedidos('cancelados')">Cancelados</button>
        </div>
        
        <table id="tablaPedidos">
            <thead>
                <tr>
                    <th># Pedido</th>
                    <th>Cliente</th>
                    <th>Fecha</th>
                    <th>Productos</th>
                    <th>Total</th>
                    <th>Estado</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><strong>#00125</strong></td>
                    <td>Constructora Proyecto SA</td>
                    <td>Hoy 10:30 AM</td>
                    <td>3 productos</td>
                    <td>Q450.00</td>
                    <td><span class="badge badge-success">Pagado</span></td>
                    <td>
                        <button class="primary" style="padding: 0.5rem; margin-right: 0.5rem;">👁️</button>
                        <button class="warning" style="padding: 0.5rem;">📝</button>
                    </td>
                </tr>
                <tr>
                    <td><strong>#00124</strong></td>
                    <td>Carpintería Moderna</td>
                    <td>Hoy 09:15 AM</td>
                    <td>2 productos</td>
                    <td>Q285.75</td>
                    <td><span class="badge badge-success">Pagado</span></td>
                    <td>
                        <button class="primary" style="padding: 0.5rem; margin-right: 0.5rem;">👁️</button>
                        <button class="warning" style="padding: 0.5rem;">📝</button>
                    </td>
                </tr>
                <tr>
                    <td><strong>#00123</strong></td>
                    <td>Cliente Contado</td>
                    <td>Ayer 04:20 PM</td>
                    <td>1 producto</td>
                    <td>Q120.50</td>
                    <td><span class="badge badge-warning">Pendiente</span></td>
                    <td>
                        <button class="primary" style="padding: 0.5rem; margin-right: 0.5rem;">👁️</button>
                        <button class="success" style="padding: 0.5rem; margin-right: 0.5rem;">💰</button>
                        <button class="warning" style="padding: 0.5rem;">📝</button>
                    </td>
                </tr>
                <tr>
                    <td><strong>#00122</strong></td>
                    <td>Constructora Proyecto SA</td>
                    <td>Ayer 02:45 PM</td>
                    <td>4 productos</td>
                    <td>Q890.25</td>
                    <td><span class="badge badge-warning">Pendiente</span></td>
                    <td>
                        <button class="primary" style="padding: 0.5rem; margin-right: 0.5rem;">👁️</button>
                        <button class="success" style="padding: 0.5rem; margin-right: 0.5rem;">💰</button>
                        <button class="warning" style="padding: 0.5rem;">📝</button>
                    </td>
                </tr>
                <tr>
                    <td><strong>#00121</strong></td>
                    <td>Cliente Contado</td>
                    <td>Ayer 11:30 AM</td>
                    <td>2 productos</td>
                    <td>Q75.80</td>
                    <td><span class="badge badge-danger">Cancelado</span></td>
                    <td>
                        <button class="primary" style="padding: 0.5rem; margin-right: 0.5rem;">👁️</button>
                        <button class="warning" style="padding: 0.5rem;">📝</button>
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h3 style="margin: 0;">Resumen de Pedidos</h3>
        </div>
        <div class="grid-4">
            <div style="background: #d4edda; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Total Pedidos</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #155724;">15</p>
                <small>Este mes</small>
            </div>
            <div style="background: #fff3cd; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Pendientes</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #856404;">2</p>
                <small>Esperando pago</small>
            </div>
            <div style="background: #d4edda; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Pagados</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #155724;">12</p>
                <small>Completados</small>
            </div>
            <div style="background: #f8d7da; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Cancelados</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #721c24;">1</p>
                <small>Este mes</small>
            </div>
        </div>
    </div>
</div>

<script>
    function filtrarPedidos(estado) {
        const filas = document.querySelectorAll('#tablaPedidos tbody tr');
        filas.forEach(fila => {
            const badge = fila.querySelector('.badge');
            if (estado === 'todos') {
                fila.style.display = '';
            } else if (estado === 'pendientes' && badge.classList.contains('badge-warning')) {
                fila.style.display = '';
            } else if (estado === 'pagados' && badge.classList.contains('badge-success')) {
                fila.style.display = '';
            } else if (estado === 'cancelados' && badge.classList.contains('badge-danger')) {
                fila.style.display = '';
            } else if (estado !== 'todos') {
                fila.style.display = 'none';
            }
        });
    }
</script>

<jsp:include page="../includes/footer.jsp"/>