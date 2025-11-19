<%--
  Created by IntelliJ IDEA.
  User: 06alm
  Date: 11.11.2025
  Time: 19:35
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Админ панель - Task Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <style>
        body {
            background-color: #f8f9fa;
            color: #212529;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .main-content {
            flex: 1;
            padding: 2rem 0;
        }

        .footer {
            background-color: #f8f9fa;
            border-top: 1px solid #dee2e6;
            padding: 1rem 0;
            margin-top: auto;
        }

        .header-left {
            position: fixed;
            top: 1.5rem;
            left: 1.5rem;
            z-index: 1001;
        }

        .logo-link {
            font-size: 1.3rem;
            font-weight: bold;
            color: #000;
            text-decoration: none;
            display: block;
            margin-bottom: 0.8rem;
            transition: all 0.3s ease;
        }

        .logo-link:hover {
            color: #333;
            text-decoration: none;
            transform: translateX(-2px);
        }

        .back-to-home {
            position: fixed;
            bottom: 2rem;
            left: 2rem;
            z-index: 1001;
        }

        .back-to-home .logo-link {
            font-size: 1.1rem;
            margin-bottom: 0;
        }

        .page-header {
            background: linear-gradient(135deg, #343a40 0%, #495057 100%);
            border: 1px solid #dee2e6;
            border-radius: 1rem;
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.1);
            padding: 2rem;
            margin-bottom: 2rem;
            color: white;
        }

        .page-title {
            font-size: 2.5rem;
            font-weight: 700;
            margin-bottom: 0.5rem;
        }

        .page-subtitle {
            font-size: 1.1rem;
            opacity: 0.9;
        }

        /* Статистика */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .stat-card {
            background: #fff;
            border: 1px solid #e9ecef;
            border-radius: 1rem;
            padding: 1.5rem;
            text-align: center;
            transition: all 0.3s ease;
        }

        .stat-card:hover {
            border-color: #000;
            box-shadow: 0 0.5rem 1.5rem rgba(0, 0, 0, 0.1);
            transform: translateY(-2px);
        }

        .stat-number {
            font-size: 2.5rem;
            font-weight: 700;
            color: #000;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            font-size: 1rem;
            color: #6c757d;
            font-weight: 600;
        }

        /* Список пользователей */
        .users-section {
            background: #fff;
            border: 1px solid #dee2e6;
            border-radius: 1rem;
            padding: 1.5rem;
            margin-bottom: 2rem;
        }

        .section-title {
            font-size: 1.5rem;
            font-weight: 600;
            color: #000;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .users-table {
            width: 100%;
            border-collapse: collapse;
        }

        .users-table th,
        .users-table td {
            padding: 1rem;
            text-align: left;
            border-bottom: 1px solid #f1f3f4;
        }

        .users-table th {
            font-weight: 600;
            color: #495057;
            background-color: #f8f9fa;
        }

        .users-table tr:hover {
            background-color: #f8f9fa;
        }

        .user-role {
            padding: 0.25rem 0.75rem;
            border-radius: 1rem;
            font-size: 0.75rem;
            font-weight: 600;
            display: inline-block;
        }

        .role-admin {
            background-color: #dc3545;
            color: white;
        }

        .role-user {
            background-color: #28a745;
            color: white;
        }

        .btn-delete-user {
            background: none;
            border: 2px solid #dc3545;
            color: #dc3545;
            padding: 0.4rem 0.8rem;
            border-radius: 0.5rem;
            cursor: pointer;
            transition: all 0.3s ease;
            font-size: 0.8rem;
        }

        .btn-delete-user:hover {
            background: #dc3545;
            color: white;
        }

        /* Форма создания пользователя */
        .create-user-form {
            background: #f8f9fa;
            border: 2px dashed #dee2e6;
            border-radius: 0.5rem;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
        }

        .form-group {
            margin-bottom: 1rem;
        }

        .form-control {
            border: 2px solid #e9ecef;
            border-radius: 0.5rem;
            padding: 0.75rem;
            font-size: 1rem;
            width: 100%;
        }

        .form-control:focus {
            border-color: #000;
            box-shadow: 0 0 0 0.2rem rgba(0, 0, 0, 0.1);
        }

        .form-buttons {
            display: flex;
            gap: 0.5rem;
        }

        .btn-create {
            background: #000;
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 0.5rem;
            cursor: pointer;
            font-size: 1rem;
        }

        .btn-cancel {
            background: #6c757d;
            color: white;
            border: none;
            padding: 0.75rem 1.5rem;
            border-radius: 0.5rem;
            cursor: pointer;
            font-size: 1rem;
        }
    </style>
</head>
<body>
<!-- Левый верхний угол - логотип -->
<div class="header-left">
    <a href="${pageContext.request.contextPath}/homepage" class="logo-link">
        TASK TRACKER
    </a>
</div>

<div class="back-to-home">
    <a href="${pageContext.request.contextPath}/homepage" class="logo-link">
        ← Назад на главную
    </a>
</div>

<div class="main-content">
    <div class="container">
        <!-- Заголовок страницы -->
        <div class="page-header">
            <h1 class="page-title">Админ панель</h1>
            <p class="page-subtitle">Управление системой Task Tracker</p>
        </div>

        <!-- Статистика -->
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-number">${usersCount}</div>
                <div class="stat-label">Пользователей</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${projectsCount}</div>
                <div class="stat-label">Проектов</div>
            </div>
            <div class="stat-card">
                <div class="stat-number">${tasksCount}</div>
                <div class="stat-label">Задач</div>
            </div>
        </div>

        <!-- Форма создания пользователя -->
        <!-- Форма создания пользователя -->
        <div class="users-section">
            <h3 class="section-title">Создать нового пользователя</h3>
            <form method="POST" action="${pageContext.request.contextPath}/homepage/admin" class="create-user-form">
                <input type="hidden" name="action" value="create">
                <div class="row">
                    <div class="col-md-3">
                        <div class="form-group">
                            <input type="text" name="login" class="form-control" placeholder="Логин" required
                                   value="${param.login}" maxlength="50">
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="form-group">
                            <input type="password" name="password" class="form-control" placeholder="Пароль" required
                                   minlength="3" maxlength="100">
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="form-group">
                            <input type="text" name="firstName" class="form-control" placeholder="Имя" required
                                   value="${param.firstName}" maxlength="50">
                        </div>
                    </div>
                    <div class="col-md-3">
                        <div class="form-group">
                            <input type="text" name="lastName" class="form-control" placeholder="Фамилия" required
                                   value="${param.lastName}" maxlength="50">
                        </div>
                    </div>
                </div>
                <div class="form-buttons">
                    <button type="submit" class="btn-create">
                        <i class="fas fa-plus"></i> Создать пользователя
                    </button>
                    <button type="reset" class="btn-cancel">
                        <i class="fas fa-times"></i> Очистить
                    </button>
                </div>
            </form>
        </div>

        <!-- Список пользователей -->
        <div class="users-section">
            <h3 class="section-title">Список пользователей</h3>

            <table class="users-table">
                <thead>
                <tr>
                    <th>ID</th>
                    <th>Логин</th>
                    <th>Имя</th>
                    <th>Фамилия</th>
                    <th>Роль</th>
                    <th>Действия</th>
                </tr>
                </thead>
                <tbody>
                <c:forEach var="user" items="${allUsers}">
                    <tr>
                        <td>${user.id}</td>
                        <td>${user.login}</td>
                        <td>${user.firstName}</td>
                        <td>${user.lastName}</td>
                        <td>
                                <span class="user-role role-${user.role.toLowerCase()}">
                                    <c:choose>
                                        <c:when test="${user.role == 'ADMIN'}">Администратор</c:when>
                                        <c:when test="${user.role == 'USER'}">Пользователь</c:when>
                                        <c:otherwise>${user.role}</c:otherwise>
                                    </c:choose>
                                </span>
                        </td>
                        <td>
                            <c:if test="${user.role != 'ADMIN'}">
                                <button class="btn-delete-user" onclick="confirmDeleteUser('${user.login}', '${user.firstName} ${user.lastName}')">
                                    <i class="fas fa-trash"></i> Удалить
                                </button>
                            </c:if>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Футер -->
<footer class="footer">
    <div class="container">
        <div class="text-center">
            <p class="text-muted mb-0 small">Task Tracker Admin Panel by almanoff</p>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    function confirmDeleteUser(userLogin, userName) {
        if (confirm('Вы точно хотите удалить пользователя "' + userName + '" (@' + userLogin + ')?')) {
            const form = document.createElement('form');
            form.method = 'POST';
            form.action = '${pageContext.request.contextPath}/homepage/admin';

            const actionInput = document.createElement('input');
            actionInput.type = 'hidden';
            actionInput.name = 'action';
            actionInput.value = 'delete';
            form.appendChild(actionInput);

            const userLoginInput = document.createElement('input');
            userLoginInput.type = 'hidden';
            userLoginInput.name = 'userLogin';
            userLoginInput.value = userLogin;
            form.appendChild(userLoginInput);

            document.body.appendChild(form);
            form.submit();
        }
    }
</script>
</body>
</html>