<%-- Mostrar mensajes de éxito/error --%>
<% if (request.getAttribute("success") != null) { %>
    <div class="alert alert-success">
        <span><%= request.getAttribute("success") %></span>
        <button type="button" class="close" onclick="this.parentElement.remove()">&times;</button>
    </div>
<% } %>

<% if (request.getAttribute("error") != null) { %>
    <div class="alert alert-error">
        <span><%= request.getAttribute("error") %></span>
        <button type="button" class="close" onclick="this.parentElement.remove()">&times;</button>
    </div>
<% } %>

<% if (request.getAttribute("warning") != null) { %>
    <div class="alert alert-warning">
        <span><%= request.getAttribute("warning") %></span>
        <button type="button" class="close" onclick="this.parentElement.remove()">&times;</button>
    </div>
<% } %>