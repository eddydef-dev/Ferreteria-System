<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%@page import="com.mycompany.ferreteria.system.model.Producto"%>
<%@page import="java.util.List"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"VENTAS".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
    request.setAttribute("titulo", "Sistema de Ferretería - Catálogo de Productos");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-ventas.jsp"/>

<div class="content">
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">📦 Catálogo de Productos</h2>
        </div>
        
        <div style="display: flex; gap: 1rem; margin-bottom: 1rem;">
            <input type="text" id="buscarProducto" placeholder="🔍 Buscar producto..." 
                   style="flex: 1; padding: 0.75rem; border: 1px solid #ddd; border-radius: 4px;">
            <select id="filtrarCategoria" style="padding: 0.75rem; border: 1px solid #ddd; border-radius: 4px;">
                <option value="">Todas las categorías</option>
                <option value="HERRAMIENTAS">Herramientas</option>
                <option value="MATERIALES">Materiales</option>
                <option value="ELECTRICOS">Eléctricos</option>
                <option value="FERRETERIA">Ferretería General</option>
            </select>
            <select id="filtrarStock" style="padding: 0.75rem; border: 1px solid #ddd; border-radius: 4px;">
                <option value="">Todo el stock</option>
                <option value="disponible">Disponible</option>
                <option value="bajo">Stock Bajo</option>
                <option value="agotado">Agotado</option>
            </select>
        </div>
        
        <% if (productos != null && !productos.isEmpty()) { %>
            <div class="grid-3" id="gridProductos">
                <% for (Producto producto : productos) { 
                    String badgeClass = producto.getStock() <= 0 ? "badge-danger" : 
                                       producto.getStock() <= producto.getStockMinimo() ? "badge-warning" : "badge-success";
                    String estadoText = producto.getStock() <= 0 ? "Agotado" : 
                                       producto.getStock() <= producto.getStockMinimo() ? "Stock Bajo" : "Disponible";
                %>
                    <div class="card producto-card" 
                         data-nombre="<%= producto.getNombre().toLowerCase() %>"
                         data-stock="<%= producto.getStock() %>"
                         data-categoria="HERRAMIENTAS">
                        <div style="text-align: center; margin-bottom: 1rem;">
                            <div style="font-size: 2rem; margin-bottom: 0.5rem;">🔨</div>
                            <h3 style="margin: 0; color: #333;"><%= producto.getNombre() %></h3>
                            <p style="color: #6c757d; margin: 0.25rem 0;"><%= producto.getCodigo() %></p>
                        </div>
                        
                        <div style="margin-bottom: 1rem;">
                            <p style="color: #666; font-size: 0.9rem; margin: 0.5rem 0;">
                                <%= producto.getDescripcion() != null && !producto.getDescripcion().isEmpty() ? 
                                    producto.getDescripcion() : "Producto de ferretería" %>
                            </p>
                        </div>
                        
                        <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 1rem;">
                            <span style="font-size: 1.25rem; font-weight: bold; color: #28a745;">
                                Q<%= String.format("%.2f", producto.getPrecio()) %>
                            </span>
                            <span class="badge <%= badgeClass %>">
                                <%= estadoText %>
                            </span>
                        </div>
                        
                        <div style="margin-bottom: 1rem;">
                            <div style="display: flex; justify-content: space-between; font-size: 0.9rem;">
                                <span>Stock:</span>
                                <span><strong><%= producto.getStock() %> unidades</strong></span>
                            </div>
                            <div style="display: flex; justify-content: space-between; font-size: 0.9rem;">
                                <span>Mínimo:</span>
                                <span><%= producto.getStockMinimo() %> unidades</span>
                            </div>
                        </div>
                        
                        <button class="success" style="width: 100%;" 
                                onclick='agregarAlCarrito(<%= producto.getIdProducto() %>, "<%= producto.getNombre() %>", <%= producto.getPrecio() %>, <%= producto.getStock() %>)'
                                <%= producto.getStock() <= 0 ? "disabled" : "" %>>
                            🛒 Agregar al Pedido
                        </button>
                    </div>
                <% } %>
            </div>
        <% } else { %>
            <div style="text-align: center; padding: 3rem; color: #6c757d;">
                <h3>No hay productos disponibles</h3>
                <p>No se encontraron productos en el catálogo.</p>
            </div>
        <% } %>
    </div>
</div>

<script>
    // Filtrado de productos
    document.getElementById('buscarProducto').addEventListener('input', filtrarProductos);
    document.getElementById('filtrarCategoria').addEventListener('change', filtrarProductos);
    document.getElementById('filtrarStock').addEventListener('change', filtrarProductos);
    
    function filtrarProductos() {
        const buscar = document.getElementById('buscarProducto').value.toLowerCase();
        const categoria = document.getElementById('filtrarCategoria').value;
        const stock = document.getElementById('filtrarStock').value;
        
        const productos = document.querySelectorAll('.producto-card');
        
        productos.forEach(producto => {
            const nombre = producto.getAttribute('data-nombre');
            const stockActual = parseInt(producto.getAttribute('data-stock'));
            const productoCategoria = producto.getAttribute('data-categoria');
            
            let mostrar = true;
            
            // Filtro por búsqueda
            if (buscar && !nombre.includes(buscar)) {
                mostrar = false;
            }
            
            // Filtro por categoría
            if (categoria && productoCategoria !== categoria) {
                mostrar = false;
            }
            
            // Filtro por stock
            if (stock === 'disponible' && stockActual <= 0) {
                mostrar = false;
            } else if (stock === 'bajo' && stockActual > 5) {
                mostrar = false;
            } else if (stock === 'agotado' && stockActual > 0) {
                mostrar = false;
            }
            
            producto.style.display = mostrar ? 'block' : 'none';
        });
    }
    
    function agregarAlCarrito(id, nombre, precio, stock) {
        // Aquí iría la lógica para agregar al carrito de compras
        alert(`Producto "${nombre}" agregado al pedido.\nPrecio: Q${precio.toFixed(2)}\nStock disponible: ${stock}`);
        
        // Redirigir a nuevo pedido con el producto seleccionado
        window.location.href = 'nuevo-pedido.jsp?producto=' + id;
    }
</script>

<style>
    .grid-3 {
        display: grid;
        grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
        gap: 1.5rem;
    }
    
    .producto-card {
        transition: transform 0.2s, box-shadow 0.2s;
        cursor: pointer;
    }
    
    .producto-card:hover {
        transform: translateY(-5px);
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
    }
</style>

<jsp:include page="../includes/footer.jsp"/>