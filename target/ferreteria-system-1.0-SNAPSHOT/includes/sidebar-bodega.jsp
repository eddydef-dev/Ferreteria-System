<div class="sidebar">
    <a href="<%= request.getContextPath() %>/bodega/dashboard.jsp" 
       class="<%= request.getRequestURI().contains("dashboard.jsp") ? "active" : "" %>">
        Dashboard
    </a>
    <a href="<%= request.getContextPath() %>/bodega/inventario.jsp" 
       class="<%= request.getRequestURI().contains("inventario.jsp") ? "active" : "" %>">
        Gestión de Inventario
    </a>
    <a href="<%= request.getContextPath() %>/bodega/ingresos.jsp" 
       class="<%= request.getRequestURI().contains("ingresos.jsp") ? "active" : "" %>">
        Ingresos a Almacén
    </a>
    <a href="<%= request.getContextPath() %>/bodega/reportes.jsp" 
       class="<%= request.getRequestURI().contains("reportes.jsp") ? "active" : "" %>">
        Reportes de Stock
    </a>
    <a href="<%= request.getContextPath() %>/bodega/stock-bajo.jsp" 
       class="<%= request.getRequestURI().contains("stock-bajo.jsp") ? "active" : "" %>">
        Productos con Stock Bajo
    </a>
</div>