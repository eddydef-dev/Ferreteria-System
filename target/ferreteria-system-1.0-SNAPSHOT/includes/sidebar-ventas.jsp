<div class="sidebar">
    <a href="<%= request.getContextPath() %>/ventas/dashboard.jsp" 
       class="<%= request.getRequestURI().contains("dashboard.jsp") ? "active" : "" %>">
        Dashboard
    </a>
    <a href="<%= request.getContextPath() %>/ventas/nuevo-pedido.jsp" 
       class="<%= request.getRequestURI().contains("nuevo-pedido.jsp") ? "active" : "" %>">
        Nuevo Pedido
    </a>
    <a href="<%= request.getContextPath() %>/ventas/pedidos.jsp" 
       class="<%= request.getRequestURI().contains("pedidos.jsp") ? "active" : "" %>">
        Pedidos
    </a>
    <a href="<%= request.getContextPath() %>/ventas/clientes.jsp" 
       class="<%= request.getRequestURI().contains("clientes.jsp") ? "active" : "" %>">
        Gestión de Clientes
    </a>
    <a href="<%= request.getContextPath() %>/ventas/productos.jsp" 
       class="<%= request.getRequestURI().contains("productos.jsp") ? "active" : "" %>">
        Productos
    </a>
</div>