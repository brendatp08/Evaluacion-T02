
<%@ page import="entidades.Sucursal" %>
<%@ page import="java.util.List" %>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="es">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Bembos - Gestión de Sucursales</title>


<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
<link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">

<style>
    body {
        background: #F1F5FB;
        font-family: 'Segoe UI', sans-serif;
    }

    .navbar, .card-header {
        background: #163B65;
        color: white;
    }

    .navbar {
        padding: 18px 30px;
        border-bottom: 4px solid #FFD43B;
    }

    .logo {
        background: #FFD43B;
        color: #163B65;
        font-size: 27px;
        font-weight: bold;
        padding: 5px 13px;
        border-radius: 8px;
    }

    .main-title, .form-label {
        color: #163B65;
        font-weight: bold;
    }

    .subtitle, .footer {
        color: #64748b;
    }

    .card {
        border: none;
        border-radius: 12px;
        box-shadow: 0 3px 12px #163B6515;
        overflow: hidden;
    }

    .card-header {
        padding: 18px;
        font-size: 17px;
        font-weight: bold;
        border-bottom: 4px solid #FFD43B;
    }

    .card-body {
        padding: 20px;
    }

    .form-label {
        font-size: 13px;
    }

    .form-control, .form-select {
        border-radius: 8px;
        padding: 10px;
    }

    .form-control:focus, .form-select:focus {
        border-color: #163B65;
        box-shadow: 0 0 0 3px #163B6520;
    }

    .btn-bembos {
        background: #FFD43B;
        color: #163B65;
        border: none;
        padding: 11px;
        font-weight: bold;
    }

    .btn-bembos:hover {
        background: #eabb20;
        color: #163B65;
    }

    .table thead th {
        background: #163B65;
        color: white;
        font-size: 12px;
        white-space: nowrap;
        border-bottom: 3px solid #FFD43B;
    }

    .table td {
        font-size: 13px;
        vertical-align: middle;
    }

    .badge-abierto, .badge-cerrado {
        padding: 6px 10px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: bold;
    }

    .badge-abierto {
        background: #DBEAFE;
        color: #1D4ED8;
    }

    .badge-cerrado {
        background: #FFF3BF;
        color: #805B00;
    }

    .icono {
        color: #FFD43B;
    }

    .footer {
        text-align: center;
        padding: 25px;
        font-size: 12px;
    }
</style>
</head>

<body>


<nav class="navbar">
    <div class="container-fluid d-flex align-items-center">

        <span class="logo">B</span>

        <div class="ms-3 text-white">
            <h5 class="mb-0 fw-bold">BEMBOS</h5>
            <small>Administración de sucursales</small>
        </div>

    </div>
</nav>


<div class="container-fluid px-4 px-lg-5 mt-4">

    <h3 class="main-title">Gestión de sucursales</h3>
    <p class="subtitle"> Registra y administra las sucursales de Bembos a nivel nacional.</p>

    <div class="row g-4">
        <div class="col-lg-4">
            <div class="card">
                <div class="card-header">
                    <i class="bi bi-shop icono"></i>
                    Registrar nueva sucursal
                </div>

                <div class="card-body">
                    <form action="SucursalServlet" method="post">
                    
                        <div class="mb-3">
                            <label class="form-label">Nombre de sucursal</label>
                            <input type="text" name="nombre" class="form-control" maxlength="100" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Región</label>
                            <input type="text" name="region" class="form-control" maxlength="50" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Provincia</label>
                            <input type="text" name="provincia" class="form-control" maxlength="50" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Distrito</label>
                            <input type="text" name="distrito" class="form-control" maxlength="50" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Dirección</label>
                            <input type="text" name="direccion" class="form-control" maxlength="150" required>
                        </div>

                        <hr>

                        <h6 class="main-title">
                            <i class="bi bi-person-badge icono"></i>
                            Información del gerente
                        </h6>

                        <div class="mb-3 mt-3">
                            <label class="form-label">Gerente asignado</label>
                            <input type="text" name="gerente" class="form-control"  maxlength="100" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">DNI del gerente</label>
                            <input type="text" name="dni" class="form-control" maxlength="8" pattern="[0-9]{8}" required>
                        </div>

                        <div class="mb-3">
                            <label class="form-label">Fecha de registro</label>
                            <input type="text" class="form-control" value="Automática del sistema" disabled>
                        </div>

                        <div class="mb-4">
                            <label class="form-label">Estado de sucursal</label>

                            <select name="estado" class="form-select" required>
                                <option value="true">Abierto</option>
                                <option value="false">Cerrado</option>
                            </select>
                        </div>

                        <button type="submit" class="btn btn-bembos w-100">
                            <i class="bi bi-save"></i>
                            Registrar sucursal
                        </button>

                    </form>

                </div>
            </div>

        </div>


        <div class="col-lg-8">
            <div class="card">
                <div class="card-header">
                    <i class="bi bi-list-ul icono"></i>
                    Sucursales registradas
                </div>

                <div class="card-body">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle">
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Nombre</th>
                                    <th>Región</th>
                                    <th>Provincia</th>
                                    <th>Distrito</th>
                                    <th>Dirección</th>
                                    <th>Fecha</th>
                                    <th>Gerente</th>
                                    <th>DNI</th>
                                    <th>Estado</th>
                                </tr>
                            </thead>

                            <tbody>
                                <%
                                List<Sucursal> lista =
                                    (List<Sucursal>) request.getAttribute("sucursal");
                                if (lista != null && !lista.isEmpty()) {
                                    for (Sucursal s : lista) {
                                %>
                                <tr>
                                    <td><%=s.getId()%></td>
                                    <td><%=s.getNombre()%></td>
                                    <td><%=s.getRegion()%></td>
                                    <td><%=s.getProvincia()%></td>
                                    <td><%=s.getDistrito()%></td>
                                    <td><%=s.getDireccion()%></td>
                                    <td><%=s.getFecha()%></td>
                                    <td><%=s.getGerente()%></td>
                                    <td><%=s.getDni()%></td>

                                    <td>
                                        <% if ("true".equalsIgnoreCase(s.getEstado())) { %>
                                            <span class="badge-abierto">Abierto</span>
                                        <% } else { %>
                                            <span class="badge-cerrado">Cerrado</span>
                                        <% } %>
                                    </td>
                                </tr>

                                <%
                                    }

                                } else {
                                %>

                                <tr>
                                    <td colspan="10" class="text-center py-5">
                                        <i class="bi bi-shop fs-2 text-secondary"></i>
                                        <p class="fw-bold mt-2 mb-1">
                                            No hay sucursales registradas
                                        </p>
                                        <small class="text-muted">
                                            Registra una sucursal para visualizarla aquí.
                                        </small>
                                    </td>
                                </tr>

                                <% } %>

                            </tbody>

                        </table>

                    </div>

                </div>
            </div>

        </div>

    </div>

</div>

<!-- PIE DE PÁGINA -->
<footer class="footer">
    Sistema de Gestión de Sucursales Bembos © 2026
</footer>

</body>
</html>


