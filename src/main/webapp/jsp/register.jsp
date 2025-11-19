<%--
  Created by IntelliJ IDEA.
  User: 06alm
  Date: 11.11.2025
  Time: 19:35
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Task Tracker - Регистрация</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: #ffffff;
            overflow: hidden;
            position: relative;
        }

        .container {
            width: 100%;
            max-width: 450px;
            padding: 20px;
            z-index: 2;
        }

        .card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(10px);
            border-radius: 15px;
            padding: 30px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease;
            border: 1px solid rgba(0, 0, 0, 0.1);
        }

        .card:hover {
            transform: translateY(-5px);
        }

        .logo {
            text-align: center;
            margin-bottom: 30px;
        }

        .logo h1 {
            font-size: 3.5rem;
            font-weight: 900;
            color: #333;
            letter-spacing: 3px;
            margin-bottom: 5px;
            transform: rotate(-2deg);
            text-shadow: 3px 3px 0px rgba(0, 0, 0, 0.1);
        }

        .logo .subtitle {
            font-size: 1.1rem;
            color: #666;
            letter-spacing: 8px;
            text-transform: uppercase;
            margin-bottom: 5px;
            transform: rotate(1deg);
            font-weight: 300;
        }

        .logo .byline {
            font-size: 0.9rem;
            color: #888;
            font-style: italic;
            transform: rotate(-1deg);
            margin-top: 10px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 600;
            color: #444;
            transform: rotate(0.5deg);
        }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 2px solid #ddd;
            border-radius: 8px;
            font-size: 1rem;
            transition: all 0.3s;
            transform: rotate(-0.3deg);
        }

        .form-control:focus {
            border-color: #4a6cf7;
            outline: none;
            box-shadow: 0 0 0 3px rgba(74, 108, 247, 0.2);
            transform: rotate(0deg) scale(1.02);
        }

        .btn {
            display: block;
            width: 100%;
            padding: 12px;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s;
            transform: rotate(0.5deg);
        }

        .btn-primary {
            background-color: #000000;
            color: white;
            margin-bottom: 15px;
        }

        .btn-primary:hover {
            background-color: #000000;
            transform: translateY(-2px) rotate(0.5deg);
        }

        .register-link {
            text-align: center;
            margin-top: 20px;
            transform: rotate(-0.3deg);
        }

        .register-link-text {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 5px;
        }

        .register-link-btn {
            color: #f0f0f0;
            text-decoration: none;
            font-weight: bold;
            font-size: 1rem;
            transition: all 0.3s;
            display: inline-block;
        }

        .register-link-btn:hover {
            color: #000000;
            text-decoration: underline;
            transform: translateY(-1px);
        }


        @keyframes bounce {
            0% {
                transform: translate(0, 0) rotate(0deg);
            }
            25% {
                transform: translate(calc(100vw - 200px), 100px) rotate(90deg);
            }
            50% {
                transform: translate(calc(100vw - 200px), calc(100vh - 200px)) rotate(180deg);
            }
            75% {
                transform: translate(0, calc(100vh - 200px)) rotate(270deg);
            }
            100% {
                transform: translate(0, 0) rotate(360deg);
            }
        }

        .message {
            padding: 12px 15px;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            transform: rotate(0.7deg);
            border-left: 4px solid;
            transition: opacity 0.5s ease;
        }

        .message.success {
            background-color: #d4edda;
            color: #155724;
            border-left-color: #28a745;
        }

        .message.error {
            background-color: #f8d7da;
            color: #721c24;
            border-left-color: #dc3545;
        }

        .error-message {
            color: #dc3545;
            background-color: #f8d7da;
            padding: 12px 15px;
            border: 1px solid #f5c6cb;
            border-radius: 8px;
            margin-bottom: 20px;
            text-align: center;
            border-left: 4px solid #dc3545;
            transition: opacity 0.5s ease;
        }
    </style>
</head>
<body>



<div class="container">
    <div class="card">
        <div class="logo">
            <h1>TASK</h1>
            <div class="subtitle">TRACKER</div>
            <div class="byline">by almanoff</div>
        </div>

        <%-- Отображение сообщений из request --%>
        <%
            String message = (String) request.getAttribute("message");
            String messageType = (String) request.getAttribute("messageType");

            if (message != null) {
        %>
        <div class="message <%= messageType %>" id="requestMessage">
            <%= message %>
        </div>
        <%
            }
        %>

        <%-- Отображение сообщений об ошибке из сессии --%>
        <%
            String errorMessage = (String) session.getAttribute("errorMessage");
            if (errorMessage != null) {
        %>
        <div id="errorMessage" class="error-message">
            <%= errorMessage %>
        </div>
        <%
                // Удаляем сообщение из сессии после показа
                session.removeAttribute("errorMessage");
            }
        %>

        <form id="registerForm" action="/registration" method="post">
            <div class="form-group">
                <label for="login">Логин</label>
                <input type="text" id="login" name="login" class="form-control"
                       value="<%= request.getParameter("login") != null ? request.getParameter("login") : "" %>"
                       required>
            </div>

            <div class="form-group">
                <label for="password">Пароль</label>
                <input type="password" id="password" name="password" class="form-control" required>
            </div>

            <div class="form-group">
                <label for="name">Имя</label>
                <input type="text" id="name" name="name" class="form-control"
                       value="<%= request.getParameter("name") != null ? request.getParameter("name") : "" %>"
                       required>
            </div>

            <div class="form-group">
                <label for="lastName">Фамилия</label>
                <input type="text" id="lastName" name="lastName" class="form-control"
                       value="<%= request.getParameter("lastName") != null ? request.getParameter("lastName") : "" %>"
                       required>
            </div>

            <button type="submit" class="btn btn-primary">Зарегистрироваться</button>
        </form>

        <div class="register-link">
            <div class="register-link-text">Уже зарегистрированы?</div>
            <a href="/login" class="register-link-btn">Зайдите в аккаунт</a>
        </div>
    </div>
</div>

<script>
    // Функция для автоматического скрытия сообщений через 5 секунд
    function hideMessages() {
        setTimeout(function() {
            var errorMessageElement = document.getElementById('errorMessage');
            if (errorMessageElement) {
                errorMessageElement.style.opacity = '0';
                setTimeout(function() {
                    errorMessageElement.style.display = 'none';
                }, 500);
            }

            var requestMessageElement = document.getElementById('requestMessage');
            if (requestMessageElement) {
                requestMessageElement.style.opacity = '0';
                setTimeout(function() {
                    requestMessageElement.style.display = 'none';
                }, 500);
            }
        }, 5000); // 5000 миллисекунд = 5 секунд
    }

    // Запускаем функцию при загрузке страницы
    window.onload = hideMessages;

    // Дополнительно: валидация формы перед отправкой
    document.getElementById('registerForm').addEventListener('submit', function(e) {
        var login = document.getElementById('login').value.trim();
        var password = document.getElementById('password').value.trim();
        var name = document.getElementById('name').value.trim();
        var lastName = document.getElementById('lastName').value.trim();

        // Простая проверка на пустые поля
        if (!login || !password || !name || !lastName) {
            e.preventDefault();
            alert('Пожалуйста, заполните все поля');
            return false;
        }

        // Проверка минимальной длины пароля
        if (password.length < 6) {
            e.preventDefault();
            alert('Пароль должен содержать минимум 6 символов');
            return false;
        }

        return true;
    });
</script>
</body>
</html>