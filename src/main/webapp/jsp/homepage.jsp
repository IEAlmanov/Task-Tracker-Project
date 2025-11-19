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
    <title>Task Tracker - Личный кабинет</title>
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

        .sidebar {
            position: fixed;
            top: 0;
            right: -400px;
            width: 350px;
            height: 100vh;
            background-color: #fff;
            border-left: 1px solid #dee2e6;
            box-shadow: -5px 0 15px rgba(0, 0, 0, 0.1);
            transition: right 0.3s ease;
            z-index: 1000;
            padding: 2rem;
            overflow-y: auto;
        }

        .sidebar.active {
            right: 0;
        }

        .sidebar-overlay {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            z-index: 999;
            display: none;
        }

        .sidebar-overlay.active {
            display: block;
        }


        .admin-btn {
            background: #fff;
            color: #dc3545;
            border: 2px solid #dc3545;
            padding: 0.75rem 1.5rem;
            border-radius: 0.5rem;
            text-decoration: none;
            display: block;
            text-align: center;
            transition: all 0.3s ease;
            font-weight: 500;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        }

        .admin-btn:hover {
            background: #dc3545;
            color: #fff;
            transform: scale(1.05);
            box-shadow: 0 6px 20px rgba(220, 53, 69, 0.4);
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

        .menu-toggle {
            background: #fff;
            color: #000;
            border: 2px solid #000;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .menu-toggle:hover {
            background: #000;
            color: #fff;
            transform: scale(1.1);
        }

        .user-info {
            text-align: center;
            margin-bottom: 2rem;
            padding-bottom: 2rem;
            border-bottom: 1px solid #dee2e6;
            cursor: pointer;
            transition: all 0.3s ease;
            border-radius: 0.5rem;
            padding: 1rem;
        }

        .user-info:hover {
            background-color: #f8f9fa;
        }

        .user-avatar {
            width: 80px;
            height: 80px;
            background: #000;
            color: #fff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 2rem;
            margin: 0 auto 1rem;
            transition: all 0.3s ease;
        }

        .user-info:hover .user-avatar {
            transform: scale(1.05);
        }

        .sidebar-btn {
            background: #fff;
            color: #000;
            border: 2px solid #000;
            padding: 0.75rem 1.5rem;
            border-radius: 0.5rem;
            text-decoration: none;
            display: block;
            text-align: center;
            margin-bottom: 1rem;
            transition: all 0.3s ease;
            font-weight: 500;
        }

        .sidebar-btn:hover {
            background: #000;
            color: #fff;
        }

        .welcome-section {
            background: linear-gradient(135deg, #fff 0%, #f8f9fa 100%);
            border: 1px solid #dee2e6;
            border-radius: 1rem;
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.1);
            padding: 3rem;
            margin-bottom: 3rem;
            text-align: center;
            margin-top: 2rem;
        }

        .stats-section {
            margin-bottom: 3rem;
        }

        .stats-title {
            text-align: center;
            font-size: 2.5rem;
            font-weight: 700;
            color: #000;
            margin-bottom: 2rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .stat-card {
            background-color: #fff;
            border: 1px solid #dee2e6;
            border-radius: 1rem;
            transition: all 0.3s ease;
            box-shadow: 0 0.25rem 0.5rem rgba(0, 0, 0, 0.05);
            padding: 2rem;
            text-align: center;
            height: 100%;
        }

        .stat-card:hover {
            box-shadow: 0 0.5rem 1.5rem rgba(0, 0, 0, 0.15);
            transform: translateY(-5px);
        }

        .stat-number {
            font-size: 3rem;
            font-weight: bold;
            color: #000;
            margin-bottom: 0.5rem;
        }

        .stat-label {
            font-size: 1.1rem;
            color: #6c757d;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 1px;
        }
    </style>
</head>
<body>
<!-- Левый верхний угол - логотип и кнопка меню -->
<div class="header-left">
    <a href="/homepage" class="logo-link">
        TASK TRACKER
    </a>
    <button class="menu-toggle" onclick="toggleSidebar()">
        <i class="fas fa-bars"></i>
    </button>
</div>


<!-- Оверлей -->
<div class="sidebar-overlay" onclick="toggleSidebar()"></div>

<!-- Боковая панель -->
<div class="sidebar">
    <div class="sidebar-content">
        <!-- Блок пользователя (кликабельный) -->
        <div class="user-info" onclick="window.location.href='${pageContext.request.contextPath}/homepage/account'">
            <div class="user-avatar">
                <i class="fas fa-user"></i>
            </div>
            <h4 class="fw-bold">${sessionScope.user_name} ${sessionScope.user_lastName}</h4>
            <p class="text-muted mb-0">@${sessionScope.user_login}</p>
        </div>

        <!-- Основные кнопки -->
        <div class="sidebar-buttons">
            <a href="${pageContext.request.contextPath}/homepage/projects" class="sidebar-btn">
                Мои Проекты
            </a>
            <a href="${pageContext.request.contextPath}/homepage/tasks" class="sidebar-btn">
                Мои Задачи
            </a>
        </div>
    </div>

    <!-- Кнопка админа внизу панели -->
    <div class="admin-bottom-btn">
        <a href="${pageContext.request.contextPath}/homepage/admin" class="admin-btn">
            Я - Админ
        </a>
    </div>
</div>

<!-- Основной контент -->
<div class="main-content">
    <div class="container">
        <div class="row justify-content-center">
            <div class="col-lg-10">
                <!-- Приветственная секция -->
                <div class="welcome-section">
                    <h1 class="fw-bold mb-3 display-4">
                        Добро пожаловать в личный кабинет, ${sessionScope.user_name}!
                    </h1>
                    <p class="lead mb-0 fs-4">Эффективное управление проектами и задачами в одном месте</p>
                </div>

                <!-- Заголовок статистики -->
                <div class="stats-section">
                    <h2 class="stats-title">Сейчас у вас</h2>
                </div>

                <!-- Статистика -->
                <div class="row g-4">
                    <div class="col-md-4">
                        <div class="stat-card">
                            <div class="stat-number">${sessionScope.projectsCount}</div>
                            <div class="stat-label">ПРОЕКТОВ</div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="stat-card">
                            <div class="stat-number">${sessionScope.tasksCount}</div>
                            <div class="stat-label">ЗАДАЧ</div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="stat-card">
                            <div class="stat-number">${sessionScope.activeTasksCount}</div>
                            <div class="stat-label">АКТИВНЫХ ЗАДАЧ</div>
                        </div>
                    </div>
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
<script>
    function toggleSidebar() {
        const sidebar = document.querySelector('.sidebar');
        const overlay = document.querySelector('.sidebar-overlay');
        sidebar.classList.toggle('active');
        overlay.classList.toggle('active');
    }

    // Закрытие sidebar при нажатии Escape
    document.addEventListener('keydown', function(event) {
        if (event.key === 'Escape') {
            const sidebar = document.querySelector('.sidebar');
            const overlay = document.querySelector('.sidebar-overlay');
            sidebar.classList.remove('active');
            overlay.classList.remove('active');
        }
    });
</script>
</body>
</html>