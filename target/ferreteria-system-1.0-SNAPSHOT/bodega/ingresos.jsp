<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    if (usuario == null || !"BODEGUERO".equals(usuario.getRol())) {
        response.sendRedirect("../index.jsp");
        return;
    }
    request.setAttribute("titulo", "Sistema de Ferretería - Ingresos a Almacén");
%>

<jsp:include page="../includes/header.jsp"/>
<jsp:include page="../includes/sidebar-bodega.jsp"/>

<div class="content">
    <jsp:include page="../includes/messages.jsp"/>
    
    <div class="card">
        <div class="card-header">
            <h2 style="margin: 0;">Registro de Ingresos a Almacén</h2>
        </div>
        
        <form action="../ingresos" method="post">
            <input type="hidden" name="action" value="crear-ingreso">
            
            <div class="card">
                <h3>Información del Proveedor</h3>
                <div class="grid-2">
                    <div class="form-group">
                        <label for="proveedor">Proveedor:</label>
                        <select id="proveedor" name="idProveedor" required>
                            <option value="">Seleccionar proveedor</option>
                            <option value="1">Ferretería Central</option>
                            <option value="2">Distribuidora Herramientas SA</option>
                            <option value="3">Mayorista de Construcción</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="numeroFactura">Número de Factura:</label>
                        <input type="text" id="numeroFactura" name="numeroFactura" required 
                               placeholder="Número de factura del proveedor">
                    </div>
                    <div class="form-group">
                        <label for="ordenCompra">Orden de Compra:</label>
                        <input type="text" id="ordenCompra" name="ordenCompra" 
                               placeholder="Número de orden de compra">
                    </div>
                    <div class="form-group">
                        <label for="fechaRecepcion">Fecha de Recepción:</label>
                        <input type="datetime-local" id="fechaRecepcion" name="fechaRecepcion" required>
                    </div>
                </div>
            </div>
            
            <div class="card">
                <h3>Detalle de Productos Recibidos</h3>
                <div id="detalleProductos">
                    <div class="producto-item grid-4" style="margin-bottom: 1rem; gap: 0.5rem;">
                        <div class="form-group">
                            <label>Producto:</label>
                            <select name="productos[]" required>
                                <option value="">Seleccionar producto</option>
                                <option value="1">MART-001 - Martillo 16oz</option>
                                <option value="2">DEST-001 - Destornillador Plano</option>
                                <option value="3">TUER-001 - Juego de Tuercas</option>
                            </select>
                        </div>
                        <div class="form-group">
                            <label>Cantidad:</label>
                            <input type="number" name="cantidades[]" min="1" required value="1">
                        </div>
                        <div class="form-group">
                            <label>Precio Compra (Q):</label>
                            <input type="number" name="precios[]" step="0.01" min="0" required 
                                   placeholder="0.00">
                        </div>
                        <div class="form-group" style="display: flex; align-items: end;">
                            <button type="button" class="danger" onclick="eliminarProducto(this)" 
                                    style="padding: 0.5rem;">🗑️</button>
                        </div>
                    </div>
                </div>
                
                <button type="button" class="secondary" onclick="agregarProducto()" 
                        style="margin-top: 1rem;">
                    ➕ Agregar Otro Producto
                </button>
            </div>
            
            <div class="form-group">
                <label for="observaciones">Observaciones:</label>
                <textarea id="observaciones" name="observaciones" rows="3" 
                          placeholder="Observaciones sobre el ingreso..."></textarea>
            </div>
            
            <button type="submit" class="success">📥 Registrar Ingreso</button>
        </form>
    </div>
</div>

<script>
    function agregarProducto() {
        const contenedor = document.getElementById('detalleProductos');
        const nuevoProducto = document.createElement('div');
        nuevoProducto.className = 'producto-item grid-4';
        nuevoProducto.style.marginBottom = '1rem';
        nuevoProducto.style.gap = '0.5rem';
        nuevoProducto.innerHTML = `
            <div class="form-group">
                <label>Producto:</label>
                <select name="productos[]" required>
                    <option value="">Seleccionar producto</option>
                    <option value="1">MART-001 - Martillo 16oz</option>
                    <option value="2">DEST-001 - Destornillador Plano</option>
                    <option value="3">TUER-001 - Juego de Tuercas</option>
                </select>
            </div>
            <div class="form-group">
                <label>Cantidad:</label>
                <input type="number" name="cantidades[]" min="1" required value="1">
            </div>
            <div class="form-group">
                <label>Precio Compra (Q):</label>
                <input type="number" name="precios[]" step="0.01" min="0" required placeholder="0.00">
            </div>
            <div class="form-group" style="display: flex; align-items: end;">
                <button type="button" class="danger" onclick="eliminarProducto(this)" style="padding: 0.5rem;">🗑️</button>
            </div>
        `;
        contenedor.appendChild(nuevoProducto);
    }
    
    function eliminarProducto(boton) {
        const item = boton.closest('.producto-item');
        if (document.querySelectorAll('.producto-item').length > 1) {
            item.remove();
        } else {
            alert('Debe haber al menos un producto en el ingreso.');
        }
    }
    
    // Establecer fecha y hora actual por defecto
    document.getElementById('fechaRecepcion').value = new Date().toISOString().slice(0, 16);
</script>

<jsp:include page="../includes/footer.jsp"/>