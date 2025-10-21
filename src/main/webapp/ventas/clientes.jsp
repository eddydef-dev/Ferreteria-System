<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%@page import="com.mycompany.ferreteria.system.model.Cliente"%>
<%@page import="java.util.List"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"VENTAS".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    
    List<Cliente> clientes = (List<Cliente>) request.getAttribute("clientes");
    request.setAttribute("titulo", "Sistema de Ferretería - Gestión de Clientes");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-ventas.jsp"/>

<div class="content">
    <jsp:include page="../includes/messages.jsp"/>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Agregar Nuevo Cliente</h2>
        </div>
        <form action="../clientes" method="post">
            <input type="hidden" name="action" value="create">
            <div class="grid-2">
                <div class="form-group">
                    <label for="nombre">Nombre:</label>
                    <input type="text" id="nombre" name="nombre" required placeholder="Nombre completo del cliente">
                </div>
                <div class="form-group">
                    <label for="nit">NIT:</label>
                    <input type="text" id="nit" name="nit" placeholder="Número de NIT">
                </div>
                <div class="form-group">
                    <label for="telefono">Teléfono:</label>
                    <input type="text" id="telefono" name="telefono" placeholder="Número de teléfono">
                </div>
                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" placeholder="correo@cliente.com">
                </div>
            </div>
            <div class="form-group">
                <label for="direccion">Dirección:</label>
                <textarea id="direccion" name="direccion" rows="2" placeholder="Dirección del cliente"></textarea>
            </div>
            <button type="submit" class="success">➕ Agregar Cliente</button>
        </form>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Lista de Clientes</h2>
        </div>
        <% if (clientes != null && !clientes.isEmpty()) { %>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Nombre</th>
                        <th>NIT</th>
                        <th>Teléfono</th>
                        <th>Email</th>
                        <th>Pedidos</th>
                        <th>Acciones</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Cliente cliente : clientes) { %>
                        <tr>
                            <td><%= cliente.getIdCliente() %></td>
                            <td><strong><%= cliente.getNombre() %></strong></td>
                            <td><%= cliente.getNit() != null ? cliente.getNit() : "<span class='badge badge-warning'>CF</span>" %></td>
                            <td>
                                <% if (cliente.getTelefono() != null && !cliente.getTelefono().isEmpty()) { %>
                                    <a href="tel:<%= cliente.getTelefono() %>"><%= cliente.getTelefono() %></a>
                                <% } else { %>
                                    N/A
                                <% } %>
                            </td>
                            <td>
                                <% if (cliente.getEmail() != null && !cliente.getEmail().isEmpty()) { %>
                                    <a href="mailto:<%= cliente.getEmail() %>"><%= cliente.getEmail() %></a>
                                <% } else { %>
                                    N/A
                                <% } %>
                            </td>
                            <td>
                                <span class="badge badge-info">5 pedidos</span>
                            </td>
                            <td>
                                <button class="primary" style="padding: 0.5rem; margin-right: 0.5rem;">📞</button>
                                <button class="success" style="padding: 0.5rem;">🛒</button>
                            </td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <div style="text-align: center; padding: 2rem; color: #6c757d;">
                <h3>No hay clientes registrados</h3>
                <p>Comienza agregando el primer cliente usando el formulario superior.</p>
            </div>
        <% } %>
    </div>
</div>

<jsp:include page="../includes/footer.jsp"/>