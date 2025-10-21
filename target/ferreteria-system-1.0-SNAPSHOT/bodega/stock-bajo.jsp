<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"BODEGUERO".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Stock Bajo");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-bodega.jsp"/>

<div class="content">
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">⚠️ Productos con Stock Bajo</h2>
        </div>
        <p>Productos que necesitan reposición urgente.</p>
        
        <div class="grid-3">
            <div style="background: #f8d7da; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Productos Sin Stock</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #721c24;">1</p>
                <small>Urgente reponer</small>
            </div>
            <div style="background: #fff3cd; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Stock por Debajo del Mínimo</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #856404;">3</p>
                <small>Necesitan atención</small>
            </div>
            <div style="background: #d4edda; padding: 1.5rem; border-radius: 8px; text-align: center;">
                <h4>Productos en Rango</h4>
                <p style="font-size: 2.5rem; font-weight: bold; margin: 0; color: #155724;">21</p>
                <small>Stock suficiente</small>
            </div>
        </div>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h3 style="margin: 0; color: #dc3545;">🚨 Productos Sin Stock</h3>
        </div>
        <table>
            <thead>
                <tr>
                    <th>Código</th>
                    <th>Producto</th>
                    <th>Stock Actual</th>
                    <th>Stock Mínimo</th>
                    <th>Días Sin Stock</th>
                    <th>Acción</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><strong>ALIC-001</strong></td>
                    <td>Alicate Universal</td>
                    <td>0</td>
                    <td>5</td>
                    <td>3</td>
                    <td>
                        <button class="danger" style="padding: 0.5rem 1rem;">Solicitar Reposición</button>
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h3 style="margin: 0; color: #ffc107;">⚠️ Productos con Stock Bajo</h3>
        </div>
        <table>
            <thead>
                <tr>
                    <th>Código</th>
                    <th>Producto</th>
                    <th>Stock Actual</th>
                    <th>Stock Mínimo</th>
                    <th>Diferencia</th>
                    <th>Estado</th>
                    <th>Acción</th>
                </tr>
            </thead>
            <tbody>
                <tr>
                    <td><strong>LLAV-001</strong></td>
                    <td>Juego de Llaves</td>
                    <td>3</td>
                    <td>5</td>
                    <td>-2</td>
                    <td><span class="badge badge-warning">CRÍTICO</span></td>
                    <td>
                        <button class="warning" style="padding: 0.5rem 1rem;">Planificar Reposición</button>
                    </td>
                </tr>
                <tr>
                    <td><strong>DEST-001</strong></td>
                    <td>Destornillador Plano</td>
                    <td>8</td>
                    <td>10</td>
                    <td>-2</td>
                    <td><span class="badge badge-warning">BAJO</span></td>
                    <td>
                        <button class="warning" style="padding: 0.5rem 1rem;">Monitorear</button>
                    </td>
                </tr>
                <tr>
                    <td><strong>TUER-001</strong></td>
                    <td>Juego de Tuercas</td>
                    <td>12</td>
                    <td>15</td>
                    <td>-3</td>
                    <td><span class="badge badge-warning">ATENCIÓN</span></td>
                    <td>
                        <button class="warning" style="padding: 0.5rem 1rem;">Monitorear</button>
                    </td>
                </tr>
            </tbody>
        </table>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h3 style="margin: 0;">Solicitud de Reposición</h3>
        </div>
        <form action="../reposicion" method="post">
            <div class="grid-2">
                <div class="form-group">
                    <label for="productoReponer">Producto a Reponer:</label>
                    <select id="productoReponer" name="idProducto" required>
                        <option value="">Seleccionar producto</option>
                        <option value="1">ALIC-001 - Alicate Universal</option>
                        <option value="4">LLAV-001 - Juego de Llaves</option>
                        <option value="2">DEST-001 - Destornillador Plano</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="cantidadReponer">Cantidad a Reponer:</label>
                    <input type="number" id="cantidadReponer" name="cantidad" min="1" required value="10">
                </div>
                <div class="form-group">
                    <label for="proveedorReponer">Proveedor Preferido:</label>
                    <select id="proveedorReponer" name="idProveedor" required>
                        <option value="">Seleccionar proveedor</option>
                        <option value="1">Ferretería Central</option>
                        <option value="2">Distribuidora Herramientas SA</option>
                        <option value="3">Mayorista de Construcción</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="urgencia">Nivel de Urgencia:</label>
                    <select id="urgencia" name="urgencia" required>
                        <option value="BAJA">Baja</option>
                        <option value="MEDIA">Media</option>
                        <option value="ALTA" selected>Alta</option>
                        <option value="URGENTE">Urgente</option>
                    </select>
                </div>
            </div>
            <div class="form-group">
                <label for="justificacion">Justificación:</label>
                <textarea id="justificacion" name="justificacion" rows="3" 
                          placeholder="Justifique la necesidad de reposición..."></textarea>
            </div>
            <button type="submit" class="danger">🚨 Solicitar Reposición Urgente</button>
        </form>
    </div>
</div>

<jsp:include page="../includes/footer.jsp"/>