<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"CAJA".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Historial de Facturas");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-caja.jsp"/>

<div class="content">
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">🧾 Historial de Facturas</h2>
        </div>
        
        <div style="display: flex; gap: 1rem; margin-bottom: 1rem;">
            <input type="text" id="buscarFactura" placeholder="🔍 Buscar por número o cliente..." 
                   style="flex: 1; padding: 0.75rem; border: 1px solid #ddd; border-radius: 4px;">
            <input type="date" id="fechaDesde" style="padding: 0.75rem; border: 1px solid #ddd; border-radius: 4px;">
            <input type="date" id="fechaHasta" style="padding: 0.75rem; border: 1px solid #ddd; border-radius: 4px;">
            <select id="filtrarEstado" style="padding: 0.75rem; border: 1px solid #ddd; border-radius: 4px;">
                <option value="">Todos los estados</option>
                <option value="PAGADO">Pagado</option>
                <option value="PENDIENTE">Pendiente</option>
                <option value="ANULADO">Anulado</option>
            </select>
            <button class="primary" onclick="filtrarFacturas()">Filtrar</button>
            <button class="secondary" onclick="limpiarFiltros()">Limpiar</button>
        </div>
        
        <table id="tablaFacturas">
            <thead>
                <tr>
                    <th># Factura</th>
                    <th># Pedido</th>
                    <th>Cliente</th>
                    <th>Fecha</th>
                    <th>Total</th>
                    <th>Forma de Pago</th>
                    <th>Estado</th>
                    <th>Acciones</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><strong>F-00125</strong></td>
                    <td>#00125</td>
                    <td>Constructora Proyecto SA</td>
                    <td>15/01/2024 10:45</td>
                    <td>Q450.00</td>
                    <td>Tarjeta</td>
                    <td><span class="badge badge-success">Pagado</span></td>
                    <td>
                        <button class="primary" onclick="verFactura('F-00125')" style="padding: 0.5rem; margin-right: 0.5rem;">👁️ Ver</button>
                        <button class="warning" onclick="reimprimirFactura('F-00125')" style="padding: 0.5rem;">🖨️ Reimprimir</button>
                    </td>
                </tr>
                <tr>
                    <td><strong>F-00124</strong></td>
                    <td>#00124</td>
                    <td>Carpintería Moderna</td>
                    <td>15/01/2024 09:30</td>
                    <td>Q285.75</td>
                    <td>Efectivo</td>
                    <td><span class="badge badge-success">Pagado</span></td>
                    <td>
                        <button class="primary" onclick="verFactura('F-00124')" style="padding: 0.5rem; margin-right: 0.5rem;">👁️ Ver</button>
                        <button class="warning" onclick="reimprimirFactura('F-00124')" style="padding: 0.5rem;">🖨️ Reimprimir</button>
                    </td>
                </tr>
                <tr>
                    <td><strong>F-00123</strong></td>
                    <td>#00123</td>
                    <td>Cliente Contado</td>
                    <td>14/01/2024 16:45</td>
                    <td>Q120.50</td>
                    <td>Efectivo</td>
                    <td><span class="badge badge-warning">Pendiente</span></td>
                    <td>
                        <button class="primary" onclick="verFactura('F-00123')" style="padding: 0.5rem; margin-right: 0.5rem;">👁️ Ver</button>
                        <button class="success" onclick="procesarPagoFactura('F-00123')" style="padding: 0.5rem; margin-right: 0.5rem;">💰 Pagar</button>
                        <button class="warning" onclick="reimprimirFactura('F-00123')" style="padding: 0.5rem;">🖨️ Reimprimir</button>
                    </td>
                </tr>
                <tr>
                    <td><strong>F-00122</strong></td>
                    <td>#00122</td>
                    <td>Constructora Proyecto SA</td>
                    <td>14/01/2024 14:20</td>
                    <td>Q890.25</td>
                    <td>-</td>
                    <td><span class="badge badge-warning">Pendiente</span></td>
                    <td>
                        <button class="primary" onclick="verFactura('F-00122')" style="padding: 0.5rem; margin-right: 0.5rem;">👁️ Ver</button>
                        <button class="success" onclick="procesarPagoFactura('F-00122')" style="padding: 0.5rem; margin-right: 0.5rem;">💰 Pagar</button>
                        <button class="warning" onclick="reimprimirFactura('F-00122')" style="padding: 0.5rem;">🖨️ Reimprimir</button>
                    </td>
                </tr>
                <tr>
                    <td><strong>F-00121</strong></td>
                    <td>#00121</td>
                    <td>Cliente Contado</td>
                    <td>14/01/2024 11:30</td>
                    <td>Q75.80</td>
                    <td>Efectivo</td>
                    <td><span class="badge badge-danger">Anulado</span></td>
                    <td>
                        <button class="primary" onclick="verFactura('F-00121')" style="padding: 0.5rem; margin-right: 0.5rem;">👁️ Ver</button>
                        <button class="warning" onclick="reimprimirFactura('F-00121')" style="padding: 0.5rem;">🖨️ Reimprimir</button>
                    </td>
                </tr>
            </tbody>
        </table>
        
        <div style="display: flex; justify-content: space-between; align-items: center; margin-top: 1rem;">
            <div>
                <span>Mostrando 5 de 15 facturas</span>
            </div>
            <div style="display: flex; gap: 0.5rem;">
                <button class="secondary">⬅️ Anterior</button>
                <button class="secondary">Siguiente ➡️</button>
            </div>
        </div>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h3 style="margin: 0;">Resumen de Facturación</h3>
        </div>
        <div class="grid-4">
            <div style="background: #d4edda; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Total Facturado</h4>
                <p style="font-size: 2rem; font-weight: bold; margin: 0; color: #155724;">Q1,822.30</p>
                <small>Este mes</small>
            </div>
            <div style="background: #fff3cd; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Facturas Pendientes</h4>
                <p style="font-size: 2rem; font-weight: bold; margin: 0; color: #856404;">2</p>
                <small>Por cobrar</small>
            </div>
            <div style="background: #d4edda; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Facturas Pagadas</h4>
                <p style="font-size: 2rem; font-weight: bold; margin: 0; color: #155724;">12</p>
                <small>Este mes</small>
            </div>
            <div style="background: #f8d7da; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Facturas Anuladas</h4>
                <p style="font-size: 2rem; font-weight: bold; margin: 0; color: #721c24;">1</p>
                <small>Este mes</small>
            </div>
        </div>
    </div>
</div>

<script>
    function filtrarFacturas() {
        const buscar = document.getElementById('buscarFactura').value.toLowerCase();
        const fechaDesde = document.getElementById('fechaDesde').value;
        const fechaHasta = document.getElementById('fechaHasta').value;
        const estado = document.getElementById('filtrarEstado').value;
        
        const filas = document.querySelectorAll('#tablaFacturas tbody tr');
        
        filas.forEach(fila => {
            const numeroFactura = fila.cells[0].textContent.toLowerCase();
            const cliente = fila.cells[2].textContent.toLowerCase();
            const fecha = fila.cells[3].textContent;
            const estadoFactura = fila.cells[6].querySelector('.badge').textContent;
            
            let mostrar = true;
            
            // Filtro por búsqueda
            if (buscar && !numeroFactura.includes(buscar) && !cliente.includes(buscar)) {
                mostrar = false;
            }
            
            // Filtro por fecha (simplificado)
            if (fechaDesde && fecha < fechaDesde) {
                mostrar = false;
            }
            
            if (fechaHasta && fecha > fechaHasta) {
                mostrar = false;
            }
            
            // Filtro por estado
            if (estado) {
                const estadoMap = {
                    'PAGADO': 'Pagado',
                    'PENDIENTE': 'Pendiente', 
                    'ANULADO': 'Anulado'
                };
                if (estadoFactura !== estadoMap[estado]) {
                    mostrar = false;
                }
            }
            
            fila.style.display = mostrar ? '' : 'none';
        });
    }
    
    function limpiarFiltros() {
        document.getElementById('buscarFactura').value = '';
        document.getElementById('fechaDesde').value = '';
        document.getElementById('fechaHasta').value = '';
        document.getElementById('filtrarEstado').value = '';
        filtrarFacturas();
    }
    
    function verFactura(numeroFactura) {
        alert(`Mostrando detalles de la factura: ${numeroFactura}`);
        // Aquí iría la lógica para mostrar el detalle completo de la factura
    }
    
    function reimprimirFactura(numeroFactura) {
        if (confirm(`¿Reimprimir factura ${numeroFactura}?`)) {
            alert(`🖨️ Factura ${numeroFactura} enviada a impresión`);
            // Aquí iría la lógica para reimprimir la factura
        }
    }
    
    function procesarPagoFactura(numeroFactura) {
        alert(`Redirigiendo a procesar pago de la factura: ${numeroFactura}`);
        // Redirigir a la página de pagos con la factura seleccionada
        window.location.href = 'pagos.jsp?factura=' + numeroFactura;
    }
    
    // Establecer fechas por defecto (últimos 7 días)
    const hoy = new Date();
    const hace7Dias = new Date(hoy);
    hace7Dias.setDate(hoy.getDate() - 7);
    
    document.getElementById('fechaDesde').value = hace7Dias.toISOString().split('T')[0];
    document.getElementById('fechaHasta').value = hoy.toISOString().split('T')[0];
</script>

<jsp:include page="../includes/footer.jsp"/>