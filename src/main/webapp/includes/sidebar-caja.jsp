<div class="sidebar">
    <a href="<%= request.getContextPath() %>/caja/dashboard.jsp" 
       class="<%= request.getRequestURI().contains("dashboard.jsp") ? "active" : "" %>">
        Dashboard
    </a>
    <a href="<%= request.getContextPath() %>/caja/pagos.jsp" 
       class="<%= request.getRequestURI().contains("pagos.jsp") ? "active" : "" %>">
        Procesar Pagos
    </a>
    <a href="<%= request.getContextPath() %>/caja/facturas.jsp" 
       class="<%= request.getRequestURI().contains("facturas.jsp") ? "active" : "" %>">
        Historial de Facturas
    </a>
    <a href="<%= request.getContextPath() %>/caja/reportes.jsp" 
       class="<%= request.getRequestURI().contains("reportes.jsp") ? "active" : "" %>">
        Reportes de Ventas
    </a>
    <a href="<%= request.getContextPath() %>/caja/cierre.jsp" 
       class="<%= request.getRequestURI().contains("cierre.jsp") ? "active" : "" %>">
        Cierre de Caja
    </a>
</div>