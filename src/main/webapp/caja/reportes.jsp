<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"CAJA".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Reportes de Caja");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-caja.jsp"/>

<div class="content">
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">📊 Reportes de Caja</h2>
        </div>
        
        <div class="grid-2">
            <div class="card" style="text-align: center;">
                <h3>💰 Reporte de Ventas Diarias</h3>
                <p>Ventas realizadas en un día específico</p>
                <form action="../reportes-caja" method="get" style="margin-top: 1rem;">
                    <input type="hidden" name="tipo" value="ventas-diarias">
                    <div class="form-group">
                        <label for="fechaVentas">Fecha:</label>
                        <input type="date" id="fechaVentas" name="fecha" required value="<%= new java.text.SimpleDateFormat("yyyy-MM-dd").format(new java.util.Date()) %>">
                    </div>
                    <button type="submit" class="danger">Generar Reporte PDF</button>
                </form>
            </div>
            
            <div class="card" style="text-align: center;">
                <h3>📈 Reporte de Ventas por Período</h3>
                <p>Ventas realizadas en un rango de fechas</p>
                <form action="../reportes-caja" method="get" style="margin-top: 1rem;">
                    <input type="hidden" name="tipo" value="ventas-periodo">
                    <div class="form-group">
                        <label for="fechaInicio">Fecha Inicio:</label>
                        <input type="date" id="fechaInicio" name="fechaInicio" required>
                    </div>
                    <div class="form-group">
                        <label for="fechaFin">Fecha Fin:</label>
                        <input type="date" id="fechaFin" name="fechaFin" required>
                    </div>
                    <button type="submit" class="danger">Generar Reporte PDF</button>
                </form>
            </div>
            
            <div class="card" style="text-align: center;">
                <h3>💳 Reporte de Formas de Pago</h3>
                <p>Distribución de pagos por tipo</p>
                <form action="../reportes-caja" method="get" style="margin-top: 1rem;">
                    <input type="hidden" name="tipo" value="formas-pago">
                    <div class="form-group">
                        <label for="fechaPagoInicio">Fecha Inicio:</label>
                        <input type="date" id="fechaPagoInicio" name="fechaInicio" required>
                    </div>
                    <div class="form-group">
                        <label for="fechaPagoFin">Fecha Fin:</label>
                        <input type="date" id="fechaPagoFin" name="fechaFin" required>
                    </div>
                    <button type="submit" class="danger">Generar Reporte PDF</button>
                </form>
            </div>
            
            <div class="card" style="text-align: center;">
                <h3>🧾 Reporte de Facturación</h3>
                <p>Facturas emitidas y estado</p>
                <form action="../reportes-caja" method="get" style="margin-top: 1rem;">
                    <input type="hidden" name="tipo" value="facturacion">
                    <div class="form-group">
                        <label for="fechaFactInicio">Fecha Inicio:</label>
                        <input type="date" id="fechaFactInicio" name="fechaInicio" required>
                    </div>
                    <div class="form-group">
                        <label for="fechaFactFin">Fecha Fin:</label>
                        <input type="date" id="fechaFactFin" name="fechaFin" required>
                    </div>
                    <button type="submit" class="danger">Generar Reporte PDF</button>
                </form>
            </div>
        </div>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h3 style="margin: 0;">Estadísticas de Caja - Hoy</h3>
        </div>
        
        <div class="grid-4">
            <div style="background: #d4edda; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Ventas Totales</h4>
                <p style="font-size: 2rem; font-weight: bold; margin: 0; color: #155724;">Q2,580.00</p>
                <small>Hoy</small>
            </div>
            <div style="background: #cce7ff; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>N° de Transacciones</h4>
                <p style="font-size: 2rem; font-weight: bold; margin: 0; color: #004085;">12</p>
                <small>Facturas emitidas</small>
            </div>
            <div style="background: #fff3cd; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Ticket Promedio</h4>
                <p style="font-size: 2rem; font-weight: bold; margin: 0; color: #856404;">Q215.00</p>
                <small>Por transacción</small>
            </div>
            <div style="background: #f8d7da; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Efectivo en Caja</h4>
                <p style="font-size: 2rem; font-weight: bold; margin: 0; color: #721c24;">Q1,250.00</p>
                <small>Saldo actual</small>
            </div>
        </div>
        
        <div style="margin-top: 2rem;">
            <h4>Distribución de Formas de Pago - Hoy</h4>
            <div style="display: grid; grid-template-columns: repeat(4, 1fr); gap: 1rem; margin-top: 1rem;">
                <div style="background: #28a745; color: white; padding: 1rem; border-radius: 8px; text-align: center;">
                    <h5>Efectivo</h5>
                    <p style="font-size: 1.5rem; font-weight: bold; margin: 0;">Q1,250.00</p>
                    <small>48%</small>
                </div>
                <div style="background: #17a2b8; color: white; padding: 1rem; border-radius: 8px; text-align: center;">
                    <h5>Tarjeta</h5>
                    <p style="font-size: 1.5rem; font-weight: bold; margin: 0;">Q950.00</p>
                    <small>37%</small>
                </div>
                <div style="background: #6c757d; color: white; padding: 1rem; border-radius: 8px; text-align: center;">
                    <h5>Cheque</h5>
                    <p style="font-size: 1.5rem; font-weight: bold; margin: 0;">Q300.00</p>
                    <small>12%</small>
                </div>
                <div style="background: #ffc107; color: #333; padding: 1rem; border-radius: 8px; text-align: center;">
                    <h5>Otros</h5>
                    <p style="font-size: 1.5rem; font-weight: bold; margin: 0;">Q80.00</p>
                    <small>3%</small>
                </div>
            </div>
        </div>
        
        <div style="margin-top: 2rem;">
            <h4>Ventas por Hora - Hoy</h4>
            <table>
                <thead>
                    <tr>
                        <th>Hora</th>
                        <th>N° Transacciones</th>
                        <th>Total Ventas</th>
                        <th>Ticket Promedio</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>08:00 - 09:00</td>
                        <td>2</td>
                        <td>Q285.75</td>
                        <td>Q142.88</td>
                    </tr>
                    <tr>
                        <td>09:00 - 10:00</td>
                        <td>3</td>
                        <td>Q450.00</td>
                        <td>Q150.00</td>
                    </tr>
                    <tr>
                        <td>10:00 - 11:00</td>
                        <td>2</td>
                        <td>Q620.50</td>
                        <td>Q310.25</td>
                    </tr>
                    <tr>
                        <td>11:00 - 12:00</td>
                        <td>1</td>
                        <td>Q185.25</td>
                        <td>Q185.25</td>
                    </tr>
                    <tr>
                        <td>14:00 - 15:00</td>
                        <td>2</td>
                        <td>Q380.75</td>
                        <td>Q190.38</td>
                    </tr>
                    <tr>
                        <td>15:00 - 16:00</td>
                        <td>2</td>
                        <td>Q657.75</td>
                        <td>Q328.88</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script>
    // Establecer fechas por defecto
    const hoy = new Date().toISOString().split('T')[0];
    const primerDiaMes = new Date(new Date().getFullYear(), new Date().getMonth(), 1).toISOString().split('T')[0];
    
    document.getElementById('fechaInicio').value = primerDiaMes;
    document.getElementById('fechaFin').value = hoy;
    document.getElementById('fechaPagoInicio').value = primerDiaMes;
    document.getElementById('fechaPagoFin').value = hoy;
    document.getElementById('fechaFactInicio').value = primerDiaMes;
    document.getElementById('fechaFactFin').value = hoy;
</script>

<jsp:include page="../includes/footer.jsp"/>