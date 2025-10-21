<%@page import="com.mycompany.ferreteria.system.model.Usuario"%>
<%
    Usuario usuario = (Usuario) session.getAttribute("usuario");
    String titulo = (String) request.getAttribute("titulo");
    if (titulo == null) {
        titulo = "Sistema de Ferretería";
    }

    String colorHeader = "#343a40"; // Color por defecto (Admin)
    String userRole = usuario != null ? usuario.getRol() : "";

    switch (userRole) {
        case "BODEGUERO":
            colorHeader = "#ffc107";
            break;
        case "VENTAS":
            colorHeader = "#28a745";
            break;
        case "CAJA":
            colorHeader = "#dc3545";
            break;
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title><%= titulo%></title>
        <style>
            body {
                font-family: Arial, sans-serif;
                margin: 0;
                padding: 0;
                background-color: #f4f4f4;
            }
            .header {
                background-color: <%= colorHeader%>;
                color: <%= userRole.equals("BODEGUERO") ? "#333" : "white"%>;
                padding: 1rem;
                display: flex;
                justify-content: space-between;
                align-items: center;
                box-shadow: 0 2px 4px rgba(0,0,0,0.1);
            }
            .sidebar {
                background-color: #495057;
                color: white;
                width: 200px;
                height: calc(100vh - 60px);
                position: fixed;
                overflow-y: auto;
            }
            .sidebar a {
                color: white;
                padding: 1rem;
                text-decoration: none;
                display: block;
                border-bottom: 1px solid #6c757d;
                transition: background-color 0.3s;
            }
            .sidebar a:hover {
                background-color: #6c757d;
            }
            .sidebar a.active {
                background-color: #007bff;
                font-weight: bold;
            }
            .content {
                margin-left: 200px;
                padding: 2rem;
                min-height: calc(100vh - 60px);
            }
            .card {
                background: white;
                padding: 1.5rem;
                border-radius: 8px;
                box-shadow: 0 0 10px rgba(0,0,0,0.1);
                margin-bottom: 1rem;
            }
            .user-info {
                display: flex;
                align-items: center;
                gap: 0.5rem;
            }
            .logout-btn {
                color: <%= userRole.equals("BODEGUERO") ? "#333" : "white"%>;
                text-decoration: none;
                padding: 0.5rem 1rem;
                border: 1px solid <%= userRole.equals("BODEGUERO") ? "#333" : "white"%>;
                border-radius: 4px;
                transition: all 0.3s;
            }
            .logout-btn:hover {
                background-color: <%= userRole.equals("BODEGUERO") ? "#333" : "white"%>;
                color: <%= userRole.equals("BODEGUERO") ? "#ffc107" : colorHeader%>;
            }
            /* Botones con colores específicos */
            button.primary {
                background-color: #007bff;
            }
            button.primary:hover {
                background-color: #0056b3;
            }

            button.success {
                background-color: #28a745;
            }
            button.success:hover {
                background-color: #218838;
            }

            button.warning {
                background-color: #ffc107;
                color: #333;
            }
            button.warning:hover {
                background-color: #e0a800;
            }

            button.danger {
                background-color: #dc3545;
            }
            button.danger:hover {
                background-color: #c82333;
            }

            button.info {
                background-color: #17a2b8;
            }
            button.info:hover {
                background-color: #138496;
            }

            /* Badges mejorados */
            .badge {
                display: inline-block;
                padding: 0.25rem 0.5rem;
                border-radius: 4px;
                font-size: 0.875rem;
                font-weight: bold;
            }

            .badge-success {
                background: #d4edda;
                color: #155724;
            }
            .badge-warning {
                background: #fff3cd;
                color: #856404;
            }
            .badge-danger {
                background: #f8d7da;
                color: #721c24;
            }
            .badge-info {
                background: #cce7ff;
                color: #004085;
            }
        </style>
    </head>
    <body>
        <div class="header">
            <h1 style="margin: 0; font-size: 1.5rem;"><%= titulo%></h1>
            <div class="user-info">
                <span>Bienvenido, <strong><%= usuario != null ? usuario.getUsername() : ""%></strong></span>
                <span style="background: rgba(255,255,255,0.2); padding: 0.25rem 0.5rem; border-radius: 4px;">
                    <%= usuario != null ? usuario.getRol() : ""%>
                </span>
                <a href="<%= request.getContextPath() %>/login" class="logout-btn">Cerrar Sesión</a>
            </div>
        </div>