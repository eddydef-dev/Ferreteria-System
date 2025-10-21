<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"VENTAS".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Panel de Ventas");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-ventas.jsp"/>

<div class="content">
    <div class="card">
        <h2>Bienvenido al Panel de Ventas</h2>
        <p>Desde aquí puedes gestionar las ventas y atender a los clientes.</p>
        
        <div class="grid-2">
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>🛒 Nuevo Pedido</h3>
                <p>Atender cliente y crear nuevo pedido</p>
                <a href="nuevo-pedido.jsp">
                    <button class="success">Crear Pedido</button>
                </a>
            </div>
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>📦 Consultar Productos</h3>
                <p>Ver inventario disponible</p>
                <a href="productos.jsp">
                    <button class="primary">Ver Productos</button>
                </a>
            </div>
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>👥 Gestión de Clientes</h3>
                <p>Administrar información de clientes</p>
                <a href="../clientes?action=list">
                    <button class="info">Gestionar Clientes</button>
                </a>
            </div>
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>📋 Pedidos Pendientes</h3>
                <p>Ver pedidos en espera de pago</p>
                <a href="pedidos.jsp">
                    <button class="warning">Ver Pedidos</button>
                </a>
            </div>
        </div>
        
        <div style="margin-top: 2rem;">
            <h3>Estadísticas de Hoy</h3>
            <div class="grid-4">
                <div style="background: #d4edda; padding: 1rem; border-radius: 4px; text-align: center;">
                    <h4>Pedidos Realizados</h4>
                    <p style="font-size: 2rem; font-weight: bold; margin: 0;">8</p>
                </div>
                <div style="background: #cce7ff; padding: 1rem; border-radius: 4px; text-align: center;">
                    <h4>Ventas Totales</h4>
                    <p style="font-size: 2rem; font-weight: bold; margin: 0;">Q1,250.00</p>
                </div>
                <div style="background: #fff3cd; padding: 1rem; border-radius: 4px; text-align: center;">
                    <h4>Clientes Atendidos</h4>
                    <p style="font-size: 2rem; font-weight: bold; margin: 0;">6</p>
                </div>
                <div style="background: #f8d7da; padding: 1rem; border-radius: 4px; text-align: center;">
                    <h4>Productos Vendidos</h4>
                    <p style="font-size: 2rem; font-weight: bold; margin: 0;">24</p>
                </div>
            </div>
        </div>
        
        <div style="margin-top: 2rem;">
            <h3>Pedidos Recientes</h3>
            <table>
                <thead>
                    <tr>
                        <th># Pedido</th>
                        <th>Cliente</th>
                        <th>Fecha</th>
                        <th>Total</th>
                        <th>Estado</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>#00125</strong></td>
                        <td>Constructora Proyecto SA</td>
                        <td>Hoy 10:30 AM</td>
                        <td>Q450.00</td>
                        <td><span class="badge badge-success">Pagado</span></td>
                    </tr>
                    <tr>
                        <td><strong>#00124</strong></td>
                        <td>Carpintería Moderna</td>
                        <td>Hoy 09:15 AM</td>
                        <td>Q285.75</td>
                        <td><span class="badge badge-success">Pagado</span></td>
                    </tr>
                    <tr>
                        <td><strong>#00123</strong></td>
                        <td>Cliente Contado</td>
                        <td>Ayer 04:20 PM</td>
                        <td>Q120.50</td>
                        <td><span class="badge badge-warning">Pendiente</span></td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp"/>