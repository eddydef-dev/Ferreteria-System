<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"CAJA".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Cierre de Caja");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-caja.jsp"/>

<div class="content">
    <jsp:include page="../includes/messages.jsp"/>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">🔒 Cierre de Caja</h2>
        </div>
        
        <div class="card">
            <h3>Resumen del Día - <%= new java.text.SimpleDateFormat("dd/MM/yyyy").format(new java.util.Date()) %></h3>
            
            <div class="grid-2">
                <div>
                    <h4>Ventas del Día</h4>
                    <table style="width: 100%;">
                        <tr>
                            <td><strong>Ventas Totales:</strong></td>
                            <td style="text-align: right; color: #28a745; font-weight: bold;">Q2,580.00</td>
                        </tr>
                        <tr>
                            <td>N° de Transacciones:</td>
                            <td style="text-align: right;">12</td>
                        </tr>
                        <tr>
                            <td>Ticket Promedio:</td>
                            <td style="text-align: right;">Q215.00</td>
                        </tr>
                    </table>
                </div>
                
                <div>
                    <h4>Formas de Pago</h4>
                    <table style="width: 100%;">
                        <tr>
                            <td>Efectivo:</td>
                            <td style="text-align: right;">Q1,250.00</td>
                        </tr>
                        <tr>
                            <td>Tarjeta:</td>
                            <td style="text-align: right;">Q950.00</td>
                        </tr>
                        <tr>
                            <td>Cheque:</td>
                            <td style="text-align: right;">Q300.00</td>
                        </tr>
                        <tr>
                            <td>Otros:</td>
                            <td style="text-align: right;">Q80.00</td>
                        </tr>
                    </table>
                </div>
            </div>
        </div>
        
        <div class="card">
            <h3>Conteo de Efectivo</h3>
            <form id="formCierre">
                <div class="grid-4">
                    <div class="form-group">
                        <label for="billetes200">Billetes Q200:</label>
                        <input type="number" id="billetes200" min="0" value="0" onchange="calcularTotalEfectivo()">
                    </div>
                    <div class="form-group">
                        <label for="billetes100">Billetes Q100:</label>
                        <input type="number" id="billetes100" min="0" value="5" onchange="calcularTotalEfectivo()">
                    </div>
                    <div class="form-group">
                        <label for="billetes50">Billetes Q50:</label>
                        <input type="number" id="billetes50" min="0" value="8" onchange="calcularTotalEfectivo()">
                    </div>
                    <div class="form-group">
                        <label for="billetes20">Billetes Q20:</label>
                        <input type="number" id="billetes20" min="0" value="12" onchange="calcularTotalEfectivo()">
                    </div>
                    <div class="form-group">
                        <label for="monedas10">Monedas Q10:</label>
                        <input type="number" id="monedas10" min="0" value="15" onchange="calcularTotalEfectivo()">
                    </div>
                    <div class="form-group">
                        <label for="monedas5">Monedas Q5:</label>
                        <input type="number" id="monedas5" min="0" value="20" onchange="calcularTotalEfectivo()">
                    </div>
                    <div class="form-group">
                        <label for="monedas1">Monedas Q1:</label>
                        <input type="number" id="monedas1" min="0" value="25" onchange="calcularTotalEfectivo()">
                    </div>
                    <div class="form-group">
                        <label for="monedas050">Monedas Q0.50:</label>
                        <input type="number" id="monedas050" min="0" value="30" onchange="calcularTotalEfectivo()">
                    </div>
                </div>
                
                <div class="form-group">
                    <label for="totalEfectivoContado">Total Efectivo Contado (Q):</label>
                    <input type="text" id="totalEfectivoContado" readonly style="background: #f8f9fa; font-size: 1.2rem; font-weight: bold;">
                </div>
                
                <div class="form-group">
                    <label for="diferencia">Diferencia (Q):</label>
                    <input type="text" id="diferencia" readonly style="background: #f8f9fa; font-size: 1.1rem;">
                </div>
            </form>
        </div>
        
        <div class="card">
            <h3>Información del Cierre</h3>
            <form>
                <div class="grid-2">
                    <div class="form-group">
                        <label for="fondoCaja">Fondo de Caja Inicial (Q):</label>
                        <input type="number" id="fondoCaja" step="0.01" min="0" value="500.00" readonly>
                    </div>
                    <div class="form-group">
                        <label for="efectivoSistema">Efectivo en Sistema (Q):</label>
                        <input type="text" id="efectivoSistema" value="Q1,250.00" readonly style="background: #f8f9fa;">
                    </div>
                    <div class="form-group">
                        <label for="observacionesCierre">Observaciones:</label>
                        <textarea id="observacionesCierre" rows="3" placeholder="Observaciones del cierre..."></textarea>
                    </div>
                </div>
            </form>
        </div>
        
        <div style="display: flex; gap: 1rem; margin-top: 1rem;">
            <button type="button" class="success" onclick="realizarCierre()" style="padding: 1rem 2rem; font-size: 1.1rem;">
                ✅ Realizar Cierre de Caja
            </button>
            <button type="button" class="warning" onclick="imprimirArqueo()" style="padding: 1rem 2rem; font-size: 1.1rem;">
                🖨️ Imprimir Arqueo
            </button>
            <button type="button" class="secondary" onclick="limpiarFormulario()" style="padding: 1rem 2rem; font-size: 1.1rem;">
                🗑️ Limpiar
            </button>
        </div>
    </div>
</div>

<script>
    const EFECTIVO_SISTEMA = 1250.00;
    const FONDO_CAJA = 500.00;
    
    function calcularTotalEfectivo() {
        const billetes200 = parseInt(document.getElementById('billetes200').value) || 0;
        const billetes100 = parseInt(document.getElementById('billetes100').value) || 0;
        const billetes50 = parseInt(document.getElementById('billetes50').value) || 0;
        const billetes20 = parseInt(document.getElementById('billetes20').value) || 0;
        const monedas10 = parseInt(document.getElementById('monedas10').value) || 0;
        const monedas5 = parseInt(document.getElementById('monedas5').value) || 0;
        const monedas1 = parseInt(document.getElementById('monedas1').value) || 0;
        const monedas050 = parseInt(document.getElementById('monedas050').value) || 0;
        
        const total = (billetes200 * 200) + (billetes100 * 100) + (billetes50 * 50) + 
                     (billetes20 * 20) + (monedas10 * 10) + (monedas5 * 5) + 
                     (monedas1 * 1) + (monedas050 * 0.5);
        
        document.getElementById('totalEfectivoContado').value = `Q${total.toFixed(2)}`;
        
        // Calcular diferencia
        const diferencia = total - EFECTIVO_SISTEMA;
        document.getElementById('diferencia').value = `Q${diferencia.toFixed(2)}`;
        
        // Colorear la diferencia
        if (Math.abs(diferencia) <= 1.00) {
            document.getElementById('diferencia').style.color = '#28a745';
        } else if (Math.abs(diferencia) <= 10.00) {
            document.getElementById('diferencia').style.color = '#ffc107';
        } else {
            document.getElementById('diferencia').style.color = '#dc3545';
        }
    }
    
    function realizarCierre() {
        const totalContado = parseFloat(document.getElementById('totalEfectivoContado').value.replace('Q', '')) || 0;
        const diferencia = totalContado - EFECTIVO_SISTEMA;
        const observaciones = document.getElementById('observacionesCierre').value;
        
        if (totalContado === 0) {
            alert('Por favor realice el conteo de efectivo antes de cerrar caja.');
            return;
        }
        
        let mensaje = `¿Confirmar cierre de caja?\n\n`;
        mensaje += `Efectivo en sistema: Q${EFECTIVO_SISTEMA.toFixed(2)}\n`;
        mensaje += `Efectivo contado: Q${totalContado.toFixed(2)}\n`;
        mensaje += `Diferencia: Q${diferencia.toFixed(2)}\n\n`;
        
        if (Math.abs(diferencia) > 10.00) {
            mensaje += `⚠️ ATENCIÓN: Diferencia significativa detectada.\n`;
        }
        
        mensaje += `¿Desea proceder con el cierre?`;
        
        if (confirm(mensaje)) {
            // Simular envío al servidor
            alert('✅ Cierre de caja realizado exitosamente.\n\nSe ha generado el reporte de cierre.');
            
            // Aquí iría el envío real al servidor
            console.log('Cierre realizado:', {
                fecha: new Date().toISOString(),
                efectivoSistema: EFECTIVO_SISTEMA,
                efectivoContado: totalContado,
                diferencia: diferencia,
                observaciones: observaciones
            });
        }
    }
    
    function imprimirArqueo() {
        alert('🖨️ Generando reporte de arqueo para impresión...');
        // Aquí iría la lógica para generar e imprimir el reporte
    }
    
    function limpiarFormulario() {
        if (confirm('¿Está seguro de que desea limpiar todo el formulario?')) {
            document.getElementById('formCierre').reset();
            document.getElementById('observacionesCierre').value = '';
            calcularTotalEfectivo();
        }
    }
    
    // Calcular total inicial
    calcularTotalEfectivo();
</script>

<jsp:include page="../includes/footer.jsp"/>