<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%@page import="com.mycompany.ferreteria.system.model.Producto"%>
<%@page import="java.util.List"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"BODEGUERO".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
    request.setAttribute("titulo", "Sistema de Ferretería - Gestión de Inventario");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-bodega.jsp"/>

<div class="content">
    <jsp:include page="../includes/messages.jsp"/>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Gestión de Inventario</h2>
        </div>
        <p>Actualiza las existencias de productos en el inventario.</p>
        
        <div class="card">
            <h3>Actualizar Stock de Productos</h3>
            <form action="../inventario" method="post">
                <input type="hidden" name="action" value="actualizar-stock">
                <div class="grid-2">
                    <div class="form-group">
                        <label for="producto">Producto:</label>
                        <select id="producto" name="idProducto" required>
                            <option value="">Seleccionar producto</option>
                            <% if (productos != null) {
                                for (Producto producto : productos) { %>
                                <option value="<%= producto.getIdProducto() %>">
                                    <%= producto.getCodigo() %> - <%= producto.getNombre() %> (Stock: <%= producto.getStock() %>)
                                </option>
                            <% }
                            } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="cantidad">Cantidad a agregar/restar:</label>
                        <input type="number" id="cantidad" name="cantidad" required 
                               placeholder="Use negativo para restar">
                    </div>
                </div>
                <div class="form-group">
                    <label for="motivo">Motivo del ajuste:</label>
                    <select id="motivo" name="motivo" required>
                        <option value="">Seleccionar motivo</option>
                        <option value="INGRESO">Ingreso de mercadería</option>
                        <option value="AJUSTE">Ajuste de inventario</option>
                        <option value="DANADO">Producto dañado</option>
                        <option value="ROBO">Pérdida/robo</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="observaciones">Observaciones:</label>
                    <textarea id="observaciones" name="observaciones" rows="3" 
                              placeholder="Detalles del ajuste de inventario..."></textarea>
                </div>
                <button type="submit" class="warning">📦 Actualizar Inventario</button>
            </form>
        </div>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Inventario Actual</h2>
        </div>
        <% if (productos != null && !productos.isEmpty()) { %>
            <table>
                <thead>
                    <tr>
                        <th>Código</th>
                        <th>Producto</th>
                        <th>Stock Actual</th>
                        <th>Stock Mínimo</th>
                        <th>Estado</th>
                        <th>Última Actualización</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Producto producto : productos) { 
                        String badgeClass = producto.getStock() <= 0 ? "badge-danger" : 
                                           producto.getStock() <= producto.getStockMinimo() ? "badge-warning" : "badge-success";
                        String estadoText = producto.getStock() <= 0 ? "Sin Stock" : 
                                           producto.getStock() <= producto.getStockMinimo() ? "Stock Bajo" : "Disponible";
                    %>
                        <tr>
                            <td><strong><%= producto.getCodigo() %></strong></td>
                            <td><%= producto.getNombre() %></td>
                            <td><%= producto.getStock() %></td>
                            <td><%= producto.getStockMinimo() %></td>
                            <td><span class="badge <%= badgeClass %>"><%= estadoText %></span></td>
                            <td>Hoy</td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <div style="text-align: center; padding: 2rem; color: #6c757d;">
                <h3>No hay productos en inventario</h3>
                <p>No se encontraron productos registrados en el sistema.</p>
            </div>
        <% } %>
    </div>
</div>

<jsp:include page="../includes/footer.jsp"/>