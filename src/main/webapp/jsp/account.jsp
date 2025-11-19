<%--
  Created by IntelliJ IDEA.
  User: 06alm
  Date: 12.11.2025
  Time: 14:26
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Аккаунт - Task Tracker</title>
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

        .account-container {
            margin-top: 6rem;
        }

        .profile-card {
            background: white;
            border-radius: 1rem;
            padding: 2rem;
            box-shadow: 0 0.5rem 1rem rgba(0,0,0,0.1);
            margin-bottom: 2rem;
        }

        .profile-header {
            display: flex;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid #dee2e6;
        }

        .profile-avatar {
            width: 80px;
            height: 80px;
            background: #000;
            color: #fff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin-right: 1.5rem;
        }

        .form-section {
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 1px solid #dee2e6;
        }

        .form-section:last-child {
            border-bottom: none;
            margin-bottom: 0;
            padding-bottom: 0;
        }

        .btn-custom {
            background: #000;
            color: #fff;
            border: 2px solid #000;
            padding: 0.5rem 1.5rem;
            border-radius: 0.5rem;
            transition: all 0.3s ease;
        }

        .btn-custom:hover {
            background: #fff;
            color: #000;
        }

        .form-control:focus {
            border-color: #000;
            box-shadow: 0 0 0 0.2rem rgba(0, 0, 0, 0.25);
        }

        /* Стили для полей пароля с кнопками */
        .password-input-group {
            position: relative;
        }

        .password-toggle {
            position: absolute;
            right: 12px;
            top: 70%;
            transform: translateY(-50%);
            background: none;
            border: none;
            color: #000;
            cursor: pointer;
            z-index: 10;
            padding: 8px 12px;
            border-radius: 4px;
            transition: all 0.3s ease;
        }

        .password-toggle:hover {
            background-color: #f8f9fa;
            color: #333;
        }

        .password-input-group .form-control {
            padding-right: 50px;
        }

        /* Убираем стандартные стили кнопки */
        .password-toggle:focus {
            outline: none;
            box-shadow: none;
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

<div class="container account-container">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <!-- Карточка профиля -->
            <div class="profile-card">
                <!-- Заголовок профиля -->
                <div class="profile-header">
                    <div class="profile-avatar">
                        <i class="fas fa-user"></i>
                    </div>
                    <div>
                        <h1 class="h3 fw-bold mb-1">${sessionScope.user_name} ${sessionScope.user_lastName}</h1>
                        <p class="text-muted mb-0">@${sessionScope.user_login}</p>
                    </div>
                </div>

                <!-- Сообщения об успехе/ошибке -->
                <c:if test="${param.success == 'profile'}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        Профиль успешно обновлен!
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <c:if test="${param.success == 'password'}">
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        Пароль успешно изменен!
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <c:if test="${param.error == 'profile'}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        Ошибка при обновлении профиля!
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <c:if test="${param.error == 'password'}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        Ошибка при изменении пароля!
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <c:if test="${param.error == 'password_mismatch'}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        Новый пароль и подтверждение не совпадают!
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <c:if test="${param.error == 'current_password'}">
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        Текущий пароль указан неверно!
                        <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                    </div>
                </c:if>

                <!-- Форма редактирования профиля -->
                <div class="form-section">
                    <h4 class="fw-bold mb-3">Редактирование профиля</h4>
                    <form method="post" action="${pageContext.request.contextPath}/homepage/account">
                        <input type="hidden" name="action" value="updateProfile">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label for="firstName" class="form-label">Имя</label>
                                <input type="text" class="form-control" id="firstName" name="firstName"
                                       value="${sessionScope.user_name}" required>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label for="lastName" class="form-label">Фамилия</label>
                                <input type="text" class="form-control" id="lastName" name="lastName"
                                       value="${sessionScope.user_lastName}" required>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label">Логин</label>
                            <input type="text" class="form-control" value="${sessionScope.user_login}" disabled>
                            <div class="form-text">Логин нельзя изменить</div>
                        </div>
                        <button type="submit" class="btn btn-custom">Сохранить изменения</button>
                    </form>
                </div>

                <!-- Форма смены пароля -->
                <div class="form-section">
                    <h4 class="fw-bold mb-3">Смена пароля</h4>
                    <form method="post" action="${pageContext.request.contextPath}/homepage/account">
                        <input type="hidden" name="action" value="changePassword">

                        <div class="mb-3 password-input-group">
                            <label for="currentPassword" class="form-label">Текущий пароль</label>
                            <input type="password" class="form-control" id="currentPassword" name="currentPassword" required>
                        </div>

                        <div class="mb-3 password-input-group">
                            <label for="newPassword" class="form-label">Новый пароль</label>
                            <input type="password" class="form-control" id="newPassword" name="newPassword" required>
                        </div>

                        <div class="mb-3 password-input-group">
                            <label for="confirmPassword" class="form-label">Подтвердите новый пароль</label>
                            <input type="password" class="form-control" id="confirmPassword" name="confirmPassword" required>
                            <button type="button" class="password-toggle" data-target="confirmPassword">
                                <i class="fas fa-eye"></i>
                            </button>
                        </div>

                        <button type="submit" class="btn btn-custom">Сменить пароль</button>
                    </form>
                </div>
            </div>
        </div>
    </div>
</div>
<!-- Футер -->
<footer class="footer">
    <div class="container">
        <div class="text-center">
            <p class="text-muted mb-0 small">Task Tracker by almanoff</p>
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>