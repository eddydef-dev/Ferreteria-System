<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"CAJA".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Procesar Pagos");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-caja.jsp"/>

<div class="content">
    <jsp:include page="../includes/messages.jsp"/>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">💳 Procesar Pagos</h2>
        </div>
        <p>Seleccione un pedido pendiente para procesar el pago.</p>
        
        <div class="card">
            <h3>Pedidos Pendientes de Pago</h3>
            <table id="tablaPedidosPendientes">
                <thead>
                    <tr>
                        <th># Pedido</th>
                        <th>Cliente</th>
                        <th>Fecha</th>
                        <th>Productos</th>
                        <th>Total</th>
                        <th>Acción</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>#00123</strong></td>
                        <td>Cliente Contado</td>
                        <td>Ayer 04:20 PM</td>
                        <td>1 producto</td>
                        <td><strong>Q120.50</strong></td>
                        <td>
                            <button class="success" onclick="procesarPago(00123, 120.50)" style="padding: 0.5rem 1rem;">
                                💰 Procesar Pago
                            </button>
                        </td>
                    </tr>
                    <tr>
                        <td><strong>#00122</strong></td>
                        <td>Constructora Proyecto SA</td>
                        <td>Ayer 02:45 PM</td>
                        <td>4 productos</td>
                        <td><strong>Q890.25</strong></td>
                        <td>
                            <button class="success" onclick="procesarPago(00122, 890.25)" style="padding: 0.5rem 1rem;">
                                💰 Procesar Pago
                            </button>
                        </td>
                    </tr>
                    <tr>
                        <td><strong>#00120</strong></td>
                        <td>Carpintería Moderna</td>
                        <td>15/01/2024 11:00 AM</td>
                        <td>3 productos</td>
                        <td><strong>Q345.80</strong></td>
                        <td>
                            <button class="success" onclick="procesarPago(00120, 345.80)" style="padding: 0.5rem 1rem;">
                                💰 Procesar Pago
                            </button>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
    
    <!-- Modal para procesar pago -->
    <div id="modalPago" class="modal" style="display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); z-index: 1000; justify-content: center; align-items: center;">
        <div class="card" style="background: white; width: 500px; max-width: 90%; max-height: 90%; overflow-y: auto;">
            <div class="card-header">
                <h3 style="margin: 0;">Procesar Pago</h3>
                <button type="button" onclick="cerrarModal()" style="background: none; border: none; font-size: 1.5rem; cursor: pointer;">&times;</button>
            </div>
            
            <form id="formPago">
                <input type="hidden" id="pedidoId">
                <input type="hidden" id="montoTotal">
                
                <div class="form-group">
                    <label for="numeroPedido">Número de Pedido:</label>
                    <input type="text" id="numeroPedido" readonly style="background: #f8f9fa;">
                </div>
                
                <div class="form-group">
                    <label for="clientePedido">Cliente:</label>
                    <input type="text" id="clientePedido" readonly style="background: #f8f9fa;">
                </div>
                
                <div class="form-group">
                    <label for="totalPagar">Total a Pagar (Q):</label>
                    <input type="text" id="totalPagar" readonly style="background: #f8f9fa; font-size: 1.2rem; font-weight: bold;">
                </div>
                
                <div class="form-group">
                    <label for="formaPago">Forma de Pago:</label>
                    <select id="formaPago" required onchange="cambiarFormaPago()">
                        <option value="">Seleccionar forma de pago</option>
                        <option value="EFECTIVO">Efectivo</option>
                        <option value="TARJETA">Tarjeta</option>
                        <option value="CHEQUE">Cheque</option>
                        <option value="OTRO">Otro</option>
                    </select>
                </div>
                
                <div id="seccionEfectivo" style="display: none;">
                    <div class="form-group">
                        <label for="montoRecibido">Monto Recibido (Q):</label>
                        <input type="number" id="montoRecibido" step="0.01" min="0" oninput="calcularCambio()">
                    </div>
                    
                    <div class="form-group">
                        <label for="cambio">Cambio (Q):</label>
                        <input type="text" id="cambio" readonly style="background: #f8f9fa;">
                    </div>
                </div>
                
                <div id="seccionTarjeta" style="display: none;">
                    <div class="form-group">
                        <label for="numeroTarjeta">Número de Tarjeta:</label>
                        <input type="text" id="numeroTarjeta" placeholder="1234 5678 9012 3456">
                    </div>
                    
                    <div class="grid-2">
                        <div class="form-group">
                            <label for="fechaVencimiento">Fecha Vencimiento:</label>
                            <input type="text" id="fechaVencimiento" placeholder="MM/AA">
                        </div>
                        <div class="form-group">
                            <label for="cvv">CVV:</label>
                            <input type="text" id="cvv" placeholder="123">
                        </div>
                    </div>
                </div>
                
                <div id="seccionCheque" style="display: none;">
                    <div class="form-group">
                        <label for="numeroCheque">Número de Cheque:</label>
                        <input type="text" id="numeroCheque">
                    </div>
                    
                    <div class="form-group">
                        <label for="banco">Banco:</label>
                        <input type="text" id="banco">
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="observacionesPago">Observaciones:</label>
                    <textarea id="observacionesPago" rows="2" placeholder="Observaciones del pago..."></textarea>
                </div>
                
                <div style="display: flex; gap: 1rem; margin-top: 1rem;">
                    <button type="button" class="success" onclick="confirmarPago()" style="flex: 1;">
                        ✅ Confirmar Pago
                    </button>
                    <button type="button" class="secondary" onclick="cerrarModal()" style="flex: 1;">
                        ❌ Cancelar
                    </button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
    let pedidoActual = null;
    
    function procesarPago(pedidoId, monto) {
        pedidoActual = {
            id: pedidoId,
            monto: monto,
            cliente: document.querySelector(`#tablaPedidosPendientes tr:has(button[onclick*="${pedidoId}"]) td:nth-child(2)`).textContent
        };
        
        document.getElementById('numeroPedido').value = `#${pedidoId.toString().padStart(5, '0')}`;
        document.getElementById('clientePedido').value = pedidoActual.cliente;
        document.getElementById('totalPagar').value = `Q${monto.toFixed(2)}`;
        document.getElementById('pedidoId').value = pedidoId;
        document.getElementById('montoTotal').value = monto;
        
        // Limpiar formulario
        document.getElementById('formaPago').value = '';
        document.getElementById('montoRecibido').value = '';
        document.getElementById('cambio').value = '';
        document.getElementById('observacionesPago').value = '';
        
        // Ocultar todas las secciones
        document.getElementById('seccionEfectivo').style.display = 'none';
        document.getElementById('seccionTarjeta').style.display = 'none';
        document.getElementById('seccionCheque').style.display = 'none';
        
        document.getElementById('modalPago').style.display = 'flex';
    }
    
    function cambiarFormaPago() {
        const formaPago = document.getElementById('formaPago').value;
        
        // Ocultar todas las secciones primero
        document.getElementById('seccionEfectivo').style.display = 'none';
        document.getElementById('seccionTarjeta').style.display = 'none';
        document.getElementById('seccionCheque').style.display = 'none';
        
        // Mostrar la sección correspondiente
        if (formaPago === 'EFECTIVO') {
            document.getElementById('seccionEfectivo').style.display = 'block';
        } else if (formaPago === 'TARJETA') {
            document.getElementById('seccionTarjeta').style.display = 'block';
        } else if (formaPago === 'CHEQUE') {
            document.getElementById('seccionCheque').style.display = 'block';
        }
    }
    
    function calcularCambio() {
        const montoRecibido = parseFloat(document.getElementById('montoRecibido').value) || 0;
        const totalPagar = parseFloat(document.getElementById('montoTotal').value) || 0;
        
        if (montoRecibido >= totalPagar) {
            const cambio = montoRecibido - totalPagar;
            document.getElementById('cambio').value = `Q${cambio.toFixed(2)}`;
        } else {
            document.getElementById('cambio').value = 'Q0.00';
        }
    }
    
    function confirmarPago() {
        const formaPago = document.getElementById('formaPago').value;
        const montoRecibido = parseFloat(document.getElementById('montoRecibido').value) || 0;
        const totalPagar = parseFloat(document.getElementById('montoTotal').value) || 0;
        
        if (!formaPago) {
            alert('Por favor seleccione una forma de pago');
            return;
        }
        
        if (formaPago === 'EFECTIVO' && montoRecibido < totalPagar) {
            alert('El monto recibido es menor al total a pagar');
            return;
        }
        
        if (confirm(`¿Confirmar pago del pedido ${document.getElementById('numeroPedido').value} por Q${totalPagar.toFixed(2)}?`)) {
            // Simular procesamiento del pago
            alert('✅ Pago procesado exitosamente. Factura generada.');
            
            // Aquí iría el envío real al servidor
            cerrarModal();
            
            // Actualizar la tabla (en una implementación real, esto se haría recargando la página o via AJAX)
            document.querySelector(`button[onclick*="${pedidoActual.id}"]`).closest('tr').remove();
        }
    }
    
    function cerrarModal() {
        document.getElementById('modalPago').style.display = 'none';
    }
</script>

<style>
    .modal .card-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
    }
</style>

<jsp:include page="../includes/footer.jsp"/>