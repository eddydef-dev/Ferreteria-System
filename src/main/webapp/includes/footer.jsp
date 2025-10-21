    <script>
        // Funciones JavaScript comunes
        function mostrarMensaje(mensaje, tipo) {
            const div = document.createElement('div');
            div.className = `alert alert-${tipo}`;
            div.innerHTML = `
                <span>${mensaje}</span>
                <button type="button" class="close" onclick="this.parentElement.remove()">&times;</button>
            `;
            document.body.insertBefore(div, document.body.firstChild);
            
            setTimeout(() => {
                if (div.parentElement) div.parentElement.removeChild(div);
            }, 5000);
        }
        
        function formatCurrency(amount) {
            return 'Q' + parseFloat(amount).toFixed(2);
        }
        
        function validarNumeroPositivo(input) {
            if (input.value < 0) input.value = 0;
        }
        
        // Estilos para mensajes
        const style = document.createElement('style');
        style.textContent = `
            .alert {
                padding: 1rem;
                margin: 1rem;
                border-radius: 4px;
                position: fixed;
                top: 80px;
                right: 20px;
                z-index: 1000;
                min-width: 300px;
                box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            }
            .alert-success {
                background-color: #d4edda;
                color: #155724;
                border: 1px solid #c3e6cb;
            }
            .alert-error {
                background-color: #f8d7da;
                color: #721c24;
                border: 1px solid #f5c6cb;
            }
            .alert-warning {
                background-color: #fff3cd;
                color: #856404;
                border: 1px solid #ffeaa7;
            }
            .close {
                float: right;
                background: none;
                border: none;
                font-size: 1.5rem;
                cursor: pointer;
                line-height: 1;
            }
        `;
        document.head.appendChild(style);
    </script>
</body>
</html>