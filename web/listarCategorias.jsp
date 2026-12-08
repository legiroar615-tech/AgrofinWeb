<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.List"%>
<%@page import="modelo.CategoriaMovimiento"%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Listado de Categorías - Agrofin</title>
    <style>
        body {
            font-family: "Open Sans", Arial, sans-serif;
            background-color: #F3F3F3;
            color: #1F2933;
            margin: 0;
            padding: 24px;
        }
        .contenedor {
            max-width: 820px;
            margin: 0 auto;
            background-color: #FFFFFF;
            border: 1px solid #C8E6BE;
            border-radius: 10px;
            padding: 24px;
        }
        .encabezado {
            background-color: #E1FFD5;
            border-left: 6px solid #2B780D;
            padding: 14px 18px;
            border-radius: 6px;
            margin-bottom: 18px;
        }
        h1 {
            margin: 0;
            font-size: 22px;
            color: #2B780D;
        }
        .enlace-volver {
            display: inline-block;
            margin-bottom: 16px;
            color: #2B780D;
            font-weight: bold;
            text-decoration: none;
        }
        .enlace-volver:hover {
            text-decoration: underline;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 8px;
        }
        th, td {
            border: 1px solid #D9E2EC;
            padding: 10px 12px;
            text-align: left;
        }
        th {
            background-color: #E1FFD5;
            color: #2B780D;
        }
        tr:nth-child(even) {
            background-color: #F9FBF9;
        }
    </style>
</head>
<body>
    <div class="contenedor">
        <div class="encabezado">
            <h1>Listado de Categorías de Movimiento — Agrofin</h1>
        </div>

        <a class="enlace-volver" href="index.html">← Volver al formulario</a>

        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Nombre</th>
                    <th>Tipo</th>
                    <th>Descripción</th>
                    <th>Estado</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<CategoriaMovimiento> lista = (List<CategoriaMovimiento>) request.getAttribute("listaCategorias");
                    if (lista != null && !lista.isEmpty()) {
                        for (CategoriaMovimiento cat : lista) {
                %>
                <tr>
                    <td><%= cat.getIdCategoria() %></td>
                    <td><%= cat.getNombre() %></td>
                    <td><%= cat.getTipo() %></td>
                    <td><%= cat.getDescripcion() %></td>
                    <td><%= cat.getEstado() %></td>
                </tr>
                <%
                        }
                    } else {
                %>
                <tr>
                    <td colspan="5">No hay categorías registradas todavía.</td>
                </tr>
                <%
                    }
                %>
            </tbody>
        </table>
    </div>
</body>
</html>