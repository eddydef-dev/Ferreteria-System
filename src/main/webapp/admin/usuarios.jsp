<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%@page import="java.util.List"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"ADMIN".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    
    List<Usuario> usuarios = (List<Usuario>) request.getAttribute("usuarios");
    request.setAttribute("titulo", "Sistema de Ferretería - Gestión de Usuarios");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-admin.jsp"/>

<div class="content">
    <jsp:include page="../includes/messages.jsp"/>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Agregar Nuevo Usuario</h2>
        </div>
        <form action="<%= request.getContextPath() %>/usuarios" method="post">
            <input type="hidden" name="action" value="create">
            <div class="grid-2">
                <div class="form-group">
                    <label for="username">Usuario:</label>
                    <input type="text" id="username" name="username" required placeholder="Nombre de usuario">
                </div>
                <div class="form-group">
                    <label for="password">Contraseña:</label>
                    <input type="password" id="password" name="password" required placeholder="Contraseña">
                </div>
                <div class="form-group">
                    <label for="email">Email:</label>
                    <input type="email" id="email" name="email" required placeholder="correo@ejemplo.com">
                </div>
                <div class="form-group">
                    <label for="rol">Rol:</label>
                    <select id="rol" name="rol" required>
                        <option value="">Seleccionar rol</option>
                        <option value="ADMIN">Administrador</option>
                        <option value="BODEGUERO">Bodeguero</option>
                        <option value="VENTAS">Ventas</option>
                        <option value="CAJA">Caja</option>
                    </select>
                </div>
            </div>
            <button type="submit" class="success">👥 Crear Usuario</button>
        </form>
    </div>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Lista de Usuarios del Sistema</h2>
        </div>
        <% if (usuarios != null && !usuarios.isEmpty()) { %>
            <table>
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Usuario</th>
                        <th>Email</th>
                        <th>Rol</th>
                        <th>Estado</th>
                        <th>Fecha Creación</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (Usuario user : usuarios) { %>
                        <tr>
                            <td><%= user.getIdUsuario() %></td>
                            <td>
                                <strong><%= user.getUsername() %></strong>
                                <% if (user.getIdUsuario() == usuario.getIdUsuario()) { %>
                                    <span class="badge badge-info">Tú</span>
                                <% } %>
                            </td>
                            <td><%= user.getEmail() %></td>
                            <td>
                                <span class="badge 
                                    <%= "ADMIN".equals(user.getRol()) ? "badge-danger" : 
                                         "BODEGUERO".equals(user.getRol()) ? "badge-warning" : 
                                         "VENTAS".equals(user.getRol()) ? "badge-success" : "badge-info" %>">
                                    <%= user.getRol() %>
                                </span>
                            </td>
                            <td>
                                <% if (user.isActivo()) { %>
                                    <span class="badge badge-success">Activo</span>
                                <% } else { %>
                                    <span class="badge badge-danger">Inactivo</span>
                                <% } %>
                            </td>
                            <td><%= user.getFechaCreacion() != null ? user.getFechaCreacion().toLocalDate().toString() : "N/A" %></td>
                        </tr>
                    <% } %>
                </tbody>
            </table>
        <% } else { %>
            <div style="text-align: center; padding: 2rem; color: #6c757d;">
                <h3>No hay usuarios registrados</h3>
                <p>Comienza agregando el primer usuario usando el formulario superior.</p>
            </div>
        <% } %>
    </div>
</div>

<jsp:include page="../includes/footer.jsp"/>