<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"CAJA".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Panel de Caja");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-caja.jsp"/>

<div class="content">
    <div class="card">
        <h2>Bienvenido al Panel de Caja</h2>
        <p>Desde aquí puedes procesar pagos y gestionar facturas.</p>
        
        <div class="grid-2">
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>💳 Procesar Pagos</h3>
                <p>Atender pedidos pendientes de pago</p>
                <a href="pagos.jsp">
                    <button class="danger">Procesar Pagos</button>
                </a>
            </div>
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>🧾 Historial de Facturas</h3>
                <p>Consultar facturas generadas</p>
                <a href="facturas.jsp">
                    <button class="danger">Ver Facturas</button>
                </a>
            </div>
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>📊 Reportes de Ventas</h3>
                <p>Generar reportes de cierre de caja</p>
                <a href="reportes.jsp">
                    <button class="danger">Ver Reportes</button>
                </a>
            </div>
            <div class="card" style="text-align: center; background: #e9ecef;">
                <h3>🔒 Cierre de Caja</h3>
                <p>Realizar cierre diario de operaciones</p>
                <a href="cierre.jsp">
                    <button class="danger">Cerrar Caja</button>
                </a>
            </div>
        </div>
        
        <div style="margin-top: 2rem;">
            <h3>Resumen del Día</h3>
            <div class="grid-4">
                <div style="background: #d4edda; padding: 1rem; border-radius: 4px; text-align: center;">
                    <h4>Facturas Emitidas</h4>
                    <p style="font-size: 2rem; font-weight: bold; margin: 0;">12</p>
                </div>
                <div style="background: #cce7ff; padding: 1rem; border-radius: 4px; text-align: center;">
                    <h4>Total Ventas</h4>
                    <p style="font-size: 2rem; font-weight: bold; margin: 0;">Q2,580.00</p>
                </div>
                <div style="background: #fff3cd; padding: 1rem; border-radius: 4px; text-align: center;">
                    <h4>Pedidos Pendientes</h4>
                    <p style="font-size: 2rem; font-weight: bold; margin: 0;">3</p>
                </div>
                <div style="background: #f8d7da; padding: 1rem; border-radius: 4px; text-align: center;">
                    <h4>Efectivo en Caja</h4>
                    <p style="font-size: 2rem; font-weight: bold; margin: 0;">Q1,250.00</p>
                </div>
            </div>
        </div>
        
        <div style="margin-top: 2rem;">
            <h3>Transacciones Recientes</h3>
            <table>
                <thead>
                    <tr>
                        <th># Factura</th>
                        <th>Cliente</th>
                        <th>Fecha</th>
                        <th>Total</th>
                        <th>Forma de Pago</th>
                        <th>Estado</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>F-00125</strong></td>
                        <td>Constructora Proyecto SA</td>
                        <td>Hoy 10:45 AM</td>
                        <td>Q450.00</td>
                        <td>Tarjeta</td>
                        <td><span class="badge badge-success">Pagado</span></td>
                    </tr>
                    <tr>
                        <td><strong>F-00124</strong></td>
                        <td>Carpintería Moderna</td>
                        <td>Hoy 09:30 AM</td>
                        <td>Q285.75</td>
                        <td>Efectivo</td>
                        <td><span class="badge badge-success">Pagado</span></td>
                    </tr>
                    <tr>
                        <td><strong>F-00123</strong></td>
                        <td>Cliente Contado</td>
                        <td>Ayer 04:45 PM</td>
                        <td>Q120.50</td>
                        <td>Efectivo</td>
                        <td><span class="badge badge-warning">Pendiente</span></td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</div>

<jsp:include page="../includes/footer.jsp"/>