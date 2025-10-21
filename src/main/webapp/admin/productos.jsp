<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%@page import="com.mycompany.ferreteria.system.model.Producto"%>
<%@page import="java.util.List"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
    request.setAttribute("titulo", "Sistema de Ferretería - Gestión de Productos");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-admin.jsp"/>

<div class="content">
    <jsp:include page="../includes/messages.jsp"/>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Agregar Nuevo Producto</h2>
        </div>
        <form action="<%= request.getContextPath() %>/productos" method="post">
            <input type="hidden" name="action" value="create">
            <div class="grid-2">
                <div class="form-group">
                    <label for="codigo">Código:</label>
                    <input type="text" id="codigo" name="codigo" required placeholder="Ej: MART-001">
                </div>
                <div class="form-group">
                    <label for="nombre">Nombre:</label>
                    <input type="text" id="nombre" name="nombre" required placeholder="Ej: Martillo 16oz">
                </div>
                <div class="form-group">
                    <label for="precio">Precio (Q):</label>
                    <input type="number" id="precio" name="precio" step="0.01" min="0" required placeholder="0.00">
                </div>
                <div class="form-group">
                    <label for="stock">Stock Inicial:</label>
                    <input type="number" id="stock" name="stock" min="0" required value="0">
                </div>
                <div class="form-group">
                    <label for="stockMinimo">Stock Mínimo:</label>
                    <input type="number" id="stockMinimo" name="stockMinimo" min="0" required value="5">
                </div>
            </div>
            <div class="form-group">
                <label for="descripcion">Descripción:</label>
                <textarea id="descripcion" name="descripcion" rows="3" placeholder="Descripción del producto..."></textarea>
            </div>
            <button type="submit" class="success">➕ Agregar Producto</button>
        </form>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Lista de Productos</h2>
        </div>
        <% if (productos != null && !productos.isEmpty()) { %>
            <table>
                <thead>
                    <tr>
                        <th>Código</th>
                        <th>Nombre</th>
                        <th>Descripción</th>
                        <th>Precio</th>
                        <th>Stock</th>
                        <th>Stock Mínimo</th>
                        <th>Estado</th>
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
                            <td><%= producto.getDescripcion() != null ? producto.getDescripcion() : "N/A" %></td>
                            <td>Q<%= String.format("%.2f", producto.getPrecio()) %></td>
                            <td><%= producto.getStock() %></td>
                            <td><%= producto.getStockMinimo() %></td>
                            <td><span class="badge <%= badgeClass %>"><%= estadoText %></span></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <div style="text-align: center; padding: 2rem; color: #6c757d;">
                <h3>No hay productos registrados</h3>
                <p>Comienza agregando tu primer producto usando el formulario superior.</p>
            </div>
        <% } %>
    </div>
</div>

<jsp:include page="../includes/footer.jsp"/>