<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%@page import="com.mycompany.ferreteria.system.model.Producto"%>
<%@page import="com.mycompany.ferreteria.system.model.Cliente"%>
<%@page import="java.util.List"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"VENTAS".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    
    List<Producto> productos = (List<Producto>) request.getAttribute("productos");
    List<Cliente> clientes = (List<Cliente>) request.getAttribute("clientes");
    request.setAttribute("titulo", "Sistema de Ferretería - Nuevo Pedido");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-ventas.jsp"/>

<div class="content">
    <jsp:include page="../includes/messages.jsp"/>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">🛒 Crear Nuevo Pedido</h2>
        </div>
        
        <form id="pedidoForm">
            <div class="grid-2">
                <div class="form-group">
                    <label for="cliente">Cliente:</label>
                    <select id="cliente" name="cliente" required>
                        <option value="">Seleccionar cliente</option>
                        <% if (clientes != null) {
                            for (Cliente cliente : clientes) { %>
                                <option value="<%= cliente.getIdCliente() %>">
                                    <%= cliente.getNombre() %> - <%= cliente.getNit() != null ? cliente.getNit() : "CF" %>
                                </option>
                            <% }
                        } %>
                        <option value="nuevo">➕ Agregar nuevo cliente</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="fecha">Fecha y Hora:</label>
                    <input type="datetime-local" id="fecha" name="fecha" required>
                </div>
            </div>
            
            <div class="card">
                <h3>Agregar Productos al Pedido</h3>
                <div class="producto-grid" style="display: grid; grid-template-columns: 2fr 1fr 1fr 1fr auto; gap: 0.5rem; margin-bottom: 1rem; align-items: end;">
                    <div class="form-group">
                        <label>Producto:</label>
                        <select id="productoSelect" onchange="actualizarPrecio()">
                            <option value="">Seleccionar producto</option>
                            <% if (productos != null) {
                                for (Producto producto : productos) { %>
                                    <option value="<%= producto.getIdProducto() %>" 
                                            data-precio="<%= producto.getPrecio() %>" 
                                            data-stock="<%= producto.getStock() %>"
                                            data-nombre="<%= producto.getNombre() %>">
                                        <%= producto.getCodigo() %> - <%= producto.getNombre() %> (Stock: <%= producto.getStock() %>)
                                    </option>
                                <% }
                            } %>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Cantidad:</label>
                        <input type="number" id="cantidad" min="1" value="1" oninput="calcularSubtotal()">
                    </div>
                    <div class="form-group">
                        <label>Precio Unitario (Q):</label>
                        <input type="text" id="precioUnitario" readonly style="background: #f8f9fa;">
                    </div>
                    <div class="form-group">
                        <label>Subtotal (Q):</label>
                        <input type="text" id="subtotal" readonly style="background: #f8f9fa;">
                    </div>
                    <div class="form-group">
                        <button type="button" class="success" onclick="agregarProducto()" style="padding: 0.75rem;">➕ Agregar</button>
                    </div>
                </div>
            </div>
            
            <div class="card">
                <h3>Productos en el Pedido</h3>
                <table id="tablaProductos">
                    <thead>
                        <tr>
                            <th>Producto</th>
                            <th>Cantidad</th>
                            <th>Precio Unitario</th>
                            <th>Subtotal</th>
                            <th>Acciones</th>
                        </tr>
                    </thead>
                    <tbody>
                    </tbody>
                    <tfoot>
                        <tr style="background: #f8f9fa;">
                            <td colspan="3" style="text-align: right; font-weight: bold; font-size: 1.1rem;">Total del Pedido:</td>
                            <td id="totalPedido" style="font-weight: bold; font-size: 1.1rem; color: #28a745;">Q0.00</td>
                            <td></td>
                        </tr>
                    </tfoot>
                </table>
            </div>
            
            <div class="card">
                <h3>Información Adicional</h3>
                <div class="form-group">
                    <label for="observaciones">Observaciones:</label>
                    <textarea id="observaciones" name="observaciones" rows="3" placeholder="Observaciones del pedido..."></textarea>
                </div>
            </div>
            
            <div style="display: flex; gap: 1rem; margin-top: 1rem;">
                <button type="button" class="success" onclick="crearPedido()" style="padding: 1rem 2rem; font-size: 1.1rem;">
                    ✅ Crear Pedido
                </button>
                <button type="button" class="secondary" onclick="limpiarFormulario()" style="padding: 1rem 2rem; font-size: 1.1rem;">
                    🗑️ Limpiar
                </button>
            </div>
        </form>
    </div>
</div>

<script>
    let productosPedido = [];
    
    function actualizarPrecio() {
        const productoSelect = document.getElementById('productoSelect');
        const selectedOption = productoSelect.options[productoSelect.selectedIndex];
        const precio = selectedOption.getAttribute('data-precio');
        const stock = selectedOption.getAttribute('data-stock');
        
        document.getElementById('precioUnitario').value = precio ? 'Q' + parseFloat(precio).toFixed(2) : '';
        document.getElementById('cantidad').setAttribute('max', stock);
        calcularSubtotal();
    }
    
    function calcularSubtotal() {
        const precio = document.getElementById('precioUnitario').value.replace('Q', '');
        const cantidad = document.getElementById('cantidad').value;
        
        if (precio && cantidad) {
            const subtotal = parseFloat(precio) * parseInt(cantidad);
            document.getElementById('subtotal').value = 'Q' + subtotal.toFixed(2);
        }
    }
    
    function agregarProducto() {
        const productoSelect = document.getElementById('productoSelect');
        const cantidadInput = document.getElementById('cantidad');
        
        const productoId = productoSelect.value;
        const productoText = productoSelect.options[productoSelect.selectedIndex].text;
        const productoNombre = productoSelect.options[productoSelect.selectedIndex].getAttribute('data-nombre');
        const cantidad = parseInt(cantidadInput.value);
        const precio = parseFloat(document.getElementById('precioUnitario').value.replace('Q', ''));
        
        if (!productoId || !cantidad || cantidad <= 0) {
            alert('Por favor complete todos los campos correctamente');
            return;
        }
        
        // Verificar stock
        const stock = parseInt(productoSelect.options[productoSelect.selectedIndex].getAttribute('data-stock'));
        if (cantidad > stock) {
            alert('No hay suficiente stock disponible. Stock actual: ' + stock);
            return;
        }
        
        const subtotal = precio * cantidad;
        const producto = {
            id: productoId,
            nombre: productoNombre,
            texto: productoText,
            cantidad: cantidad,
            precio: precio,
            subtotal: subtotal
        };
        
        productosPedido.push(producto);
        actualizarTablaProductos();
        limpiarCamposProducto();
    }
    
    function actualizarTablaProductos() {
        const tabla = document.getElementById('tablaProductos').getElementsByTagName('tbody')[0];
        tabla.innerHTML = '';
        
        let total = 0;
        
        productosPedido.forEach((producto, index) => {
            const fila = tabla.insertRow();
            fila.innerHTML = `
                <td>${producto.texto}</td>
                <td>${producto.cantidad}</td>
                <td>Q${producto.precio.toFixed(2)}</td>
                <td>Q${producto.subtotal.toFixed(2)}</td>
                <td>
                    <button type="button" class="danger" onclick="eliminarProducto(${index})" style="padding: 0.5rem;">
                        🗑️ Eliminar
                    </button>
                </td>
            `;
            total += producto.subtotal;
        });
        
        document.getElementById('totalPedido').textContent = 'Q' + total.toFixed(2);
    }
    
    function eliminarProducto(index) {
        productosPedido.splice(index, 1);
        actualizarTablaProductos();
    }
    
    function limpiarCamposProducto() {
        document.getElementById('productoSelect').value = '';
        document.getElementById('cantidad').value = '1';
        document.getElementById('precioUnitario').value = '';
        document.getElementById('subtotal').value = '';
    }
    
    function limpiarFormulario() {
        if (confirm('¿Está seguro de que desea limpiar todo el formulario? Se perderán todos los datos.')) {
            document.getElementById('pedidoForm').reset();
            productosPedido = [];
            actualizarTablaProductos();
            document.getElementById('fecha').value = new Date().toISOString().slice(0, 16);
        }
    }
    
    function crearPedido() {
        const cliente = document.getElementById('cliente').value;
        const fecha = document.getElementById('fecha').value;
        const observaciones = document.getElementById('observaciones').value;
        
        if (!cliente) {
            alert('Por favor seleccione un cliente');
            return;
        }
        
        if (productosPedido.length === 0) {
            alert('Por favor agregue al menos un producto al pedido');
            return;
        }
        
        if (cliente === 'nuevo') {
            alert('Redirigiendo a formulario de nuevo cliente...');
            // Aquí iría la redirección al formulario de nuevo cliente
            return;
        }
        
        // Simular envío del pedido
        const total = productosPedido.reduce((sum, producto) => sum + producto.subtotal, 0);
        
        if (confirm(`¿Confirmar creación del pedido por Q${total.toFixed(2)}?`)) {
            alert('✅ Pedido creado exitosamente. Total: Q' + total.toFixed(2));
            // Aquí iría el envío real al servidor
            limpiarFormulario();
        }
    }
    
    // Establecer fecha actual por defecto
    document.getElementById('fecha').value = new Date().toISOString().slice(0, 16);
    
    // Event listeners
    document.getElementById('productoSelect').addEventListener('change', actualizarPrecio);
    document.getElementById('cantidad').addEventListener('input', calcularSubtotal);
</script>

<jsp:include page="../includes/footer.jsp"/>