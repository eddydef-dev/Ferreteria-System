<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"BODEGUERO".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Reportes de Bodega");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-bodega.jsp"/>

<div class="content">
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Reportes de Bodega</h2>
        </div>
        
        <div class="grid-2">
            <div class="card" style="text-align: center;">
                <h3>📦 Reporte de Inventario</h3>
                <p>Estado completo del inventario</p>
                <form action="../reportes-bodega" method="get" style="margin-top: 1rem;">
                    <input type="hidden" name="tipo" value="inventario-completo">
                    <button type="submit" class="warning">Generar Reporte PDF</button>
                </form>
            </div>
            
            <div class="card" style="text-align: center;">
                <h3>📥 Reporte de Ingresos</h3>
                <p>Ingresos a almacén por período</p>
                <form action="../reportes-bodega" method="get" style="margin-top: 1rem;">
                    <input type="hidden" name="tipo" value="ingresos">
                    <div class="form-group">
                        <label for="fechaInicio">Fecha Inicio:</label>
                        <input type="date" id="fechaInicio" name="fechaInicio" required>
                    </div>
                    <div class="form-group">
                        <label for="fechaFin">Fecha Fin:</label>
                        <input type="date" id="fechaFin" name="fechaFin" required>
                    </div>
                    <button type="submit" class="warning">Generar Reporte PDF</button>
                </form>
            </div>
            
            <div class="card" style="text-align: center;">
                <h3>⚠️ Productos con Stock Bajo</h3>
                <p>Productos que necesitan reposición urgente</p>
                <form action="../reportes-bodega" method="get" style="margin-top: 1rem;">
                    <input type="hidden" name="tipo" value="stock-bajo">
                    <button type="submit" class="danger">Generar Reporte PDF</button>
                </form>
            </div>
            
            <div class="card" style="text-align: center;">
                <h3>📊 Movimiento de Productos</h3>
                <p>Movimientos de inventario detallados</p>
                <form action="../reportes-bodega" method="get" style="margin-top: 1rem;">
                    <input type="hidden" name="tipo" value="movimientos">
                    <div class="form-group">
                        <label for="fechaMovInicio">Fecha Inicio:</label>
                        <input type="date" id="fechaMovInicio" name="fechaInicio" required>
                    </div>
                    <div class="form-group">
                        <label for="fechaMovFin">Fecha Fin:</label>
                        <input type="date" id="fechaMovFin" name="fechaFin" required>
                    </div>
                    <button type="submit" class="warning">Generar Reporte PDF</button>
                </form>
            </div>
        </div>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Estadísticas de Bodega</h2>
        </div>
        
        <div class="grid-4">
            <div style="background: #d4edda; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Total Productos</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #155724;">25</p>
                <small>En inventario</small>
            </div>
            <div style="background: #fff3cd; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Stock Bajo</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #856404;">3</p>
                <small>Necesitan reposición</small>
            </div>
            <div style="background: #f8d7da; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Sin Stock</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #721c24;">1</p>
                <small>Urgente reponer</small>
            </div>
            <div style="background: #cce7ff; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Ingresos Mes</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #004085;">15</p>
                <small>Ingresos registrados</small>
            </div>
        </div>
        
        <div style="margin-top: 2rem;">
            <h3>Productos con Stock Bajo</h3>
            <table>
                <thead>
                    <tr>
                        <th>Producto</th>
                        <th>Stock Actual</th>
                        <th>Stock Mínimo</th>
                        <th>Diferencia</th>
                        <th>Estado</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td><strong>ALIC-001 - Alicate Universal</strong></td>
                        <td>2</td>
                        <td>5</td>
                        <td>-3</td>
                        <td><span class="badge badge-danger">URGENTE</span></td>
                    </tr>
                    <tr>
                        <td><strong>LLAV-001 - Juego de Llaves</strong></td>
                        <td>3</td>
                        <td>5</td>
                        <td>-2</td>
                        <td><span class="badge badge-warning">BAJO</span></td>
                    </tr>
                    <tr>
                        <td><strong>DEST-001 - Destornillador Plano</strong></td>
                        <td>8</td>
                        <td>10</td>
                        <td>-2</td>
                        <td><span class="badge badge-warning">BAJO</span></td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>
</div>

<script>
    // Establecer fechas por defecto
    const today = new Date().toISOString().split('T')[0];
    const firstDay = new Date(new Date().getFullYear(), new Date().getMonth(), 1).toISOString().split('T')[0];
    
    document.getElementById('fechaInicio').value = firstDay;
    document.getElementById('fechaFin').value = today;
    document.getElementById('fechaMovInicio').value = firstDay;
    document.getElementById('fechaMovFin').value = today;
</script>

<jsp:include page="../includes/footer.jsp"/>                                    