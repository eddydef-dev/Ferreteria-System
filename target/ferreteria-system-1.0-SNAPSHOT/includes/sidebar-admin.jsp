<div class="sidebar">
    <a href="<%= request.getContextPath() %>/admin/dashboard.jsp" 
       class="<%= request.getRequestURI().contains("dashboard.jsp") ? "active" : "" %>">
        Dashboard
    </a>
    <a href="<%= request.getContextPath() %>/productos?action=list" 
       class="<%= request.getRequestURI().contains("productos") ? "active" : "" %>">
        Gestión de Productos
    </a>
    <a href="<%= request.getContextPath() %>/usuarios?action=list" 
       class="<%= request.getRequestURI().contains("usuarios") ? "active" : "" %>">
        Gestión de Usuarios
    </a>
    <a href="<%= request.getContextPath() %>/clientes?action=list" 
       class="<%= request.getRequestURI().contains("clientes") ? "active" : "" %>">
        Gestión de Clientes
    </a>
    <a href="<%= request.getContextPath() %>/admin/reportes.jsp" 
       class="<%= request.getRequestURI().contains("reportes.jsp") ? "active" : "" %>">
        Reportes
    </a>
</div>