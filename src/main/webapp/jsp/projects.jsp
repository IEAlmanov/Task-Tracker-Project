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
    <title>Task Tracker - Мои Проекты</title>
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

        .action-cards {
            margin-bottom: 3rem;
        }

        .action-title {
            text-align: center;
            font-size: 2.5rem;
            font-weight: 700;
            color: #000;
            margin-bottom: 2rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .action-card {
            background-color: #fff;
            border: 1px solid #dee2e6;
            border-radius: 1rem;
            transition: all 0.3s ease;
            box-shadow: 0 0.25rem 0.5rem rgba(0, 0, 0, 0.05);
            padding: 2rem;
            text-align: center;
            height: 100%;
            cursor: pointer;
            position: relative;
            overflow: hidden;
        }

        .action-card:hover {
            box-shadow: 0 0.5rem 1.5rem rgba(0, 0, 0, 0.15);
            transform: translateY(-5px);
        }

        .action-card:hover .action-icon {
            transform: scale(1.1);
        }

        .btn-action {
            background: #000;
            color: #fff;
            border: 2px solid #000;
            padding: 0.5rem 1.5rem;
            border-radius: 0.5rem;
            text-decoration: none;
            transition: all 0.3s ease;
            display: inline-block;
            cursor: pointer;
        }

        .btn-action:hover {
            background: #fff;
            color: #000;
            text-decoration: none;
        }

        /* Стили для выезжающих секций */
        .content-section {
            max-height: 0;
            opacity: 0;
            overflow: hidden;
            transition: all 0.5s ease-in-out;
            background: #fff;
            border-radius: 1rem;
            box-shadow: 0 0.5rem 1.5rem rgba(0, 0, 0, 0.1);
            margin-bottom: 2rem;
        }

        .content-section.active {
            max-height: 2000px;
            opacity: 1;
            padding: 2rem;
            border: 1px solid #dee2e6;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid #f1f3f4;
        }

        .section-title {
            font-size: 2rem;
            font-weight: 700;
            color: #000;
            margin: 0;
        }

        .close-section {
            background: none;
            border: none;
            font-size: 1.5rem;
            cursor: pointer;
            color: #6c757d;
            transition: color 0.3s ease;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .close-section:hover {
            color: #000;
            background-color: #f8f9fa;
        }

        /* Стили для таблиц проектов */
        .projects-table {
            width: 100%;
            border-collapse: collapse;
        }

        .projects-table th {
            background-color: #f8f9fa;
            padding: 1rem;
            text-align: left;
            font-weight: 600;
            border-bottom: 2px solid #dee2e6;
            color: #000;
        }

        .projects-table td {
            padding: 1rem;
            border-bottom: 1px solid #dee2e6;
            vertical-align: top;
        }

        .projects-table tr:hover {
            background-color: #f8f9fa;
        }

        .project-name {
            font-weight: 600;
            color: #000;
            font-size: 1.1rem;
        }

        .project-description {
            color: #6c757d;
            font-size: 0.95rem;
            line-height: 1.4;
        }

        .project-meta {
            font-size: 0.85rem;
            color: #6c757d;
        }

        .meta-label {
            font-weight: 600;
            color: #495057;
        }

        .empty-state {
            text-align: center;
            padding: 3rem;
            color: #6c757d;
        }

        /* Стили для формы создания проекта */
        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-label {
            font-weight: 600;
            color: #000;
            margin-bottom: 0.5rem;
        }

        .form-control {
            border: 2px solid #e9ecef;
            border-radius: 0.5rem;
            padding: 0.75rem;
            transition: all 0.3s ease;
        }

        .form-control:focus {
            border-color: #000;
            box-shadow: 0 0 0 0.2rem rgba(0, 0, 0, 0.1);
        }

        /* Анимация появления */
        @keyframes slideInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .slide-in {
            animation: slideInUp 0.5s ease-out;
        }

        /* Бейдж для создателя */
        .creator-badge {
            background-color: #000;
            color: #fff;
            padding: 0.25rem 0.75rem;
            border-radius: 1rem;
            font-size: 0.75rem;
            font-weight: 600;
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

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid #f1f3f4;
        }

        .section-title {
            font-size: 2rem;
            font-weight: 700;
            color: #000;
            margin: 0;
        }

        .close-section {
            background: none;
            border: none;
            font-size: 1.5rem;
            cursor: pointer;
            color: #6c757d;
            transition: color 0.3s ease;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .close-section:hover {
            color: #000;
            background-color: #f8f9fa;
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
                        Управление проектами
                    </h1>
                    <p class="lead mb-0 fs-4">Создавайте, просматривайте и управляйте вашими проектами</p>
                </div>

                <!-- Заголовок действий -->
                <div class="action-cards">
                    <h2 class="action-title">Действия с проектами</h2>
                </div>

                <!-- Карточки действий -->
                <div class="row g-4 mb-5">
                    <div class="col-md-4">
                        <div class="action-card" onclick="showSection('my-projects')">
                            <h4 class="fw-bold mb-2">Созданные проекты</h4>
                            <p class="text-muted mb-3">Проекты, которые вы создали</p>
                            <span class="btn-action">Просмотреть</span>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="action-card" onclick="showSection('all-projects')">
                            <h4 class="fw-bold mb-2">Все проекты</h4>
                            <p class="text-muted mb-3">Все проекты, в которых вы участвуете</p>
                            <span class="btn-action">Просмотреть</span>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="action-card" onclick="showSection('create-project')">
                            <h4 class="fw-bold mb-2">Создать проект</h4>
                            <p class="text-muted mb-3">Создайте новый проект!</p>
                            <span class="btn-action">Создать</span>
                        </div>
                    </div>
                </div>

                <!-- Секция "Мои проекты" -->
                <div id="my-projects" class="content-section">
                    <div class="section-header">
                        <h2 class="section-title">Мои созданные проекты</h2>
                        <button class="close-section" onclick="hideSection('my-projects')">×</button>
                    </div>

                    <c:choose>
                        <c:when test="${not empty myProjects}">
                            <div class="table-responsive">
                                <table class="projects-table">
                                    <thead>
                                    <tr>
                                        <th>Название проекта</th>
                                        <th>Описание</th>
                                        <th>Дата создания</th>
                                        <th>Статус</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <c:forEach var="project" items="${myProjects}">
                                        <tr class="slide-in clickable-row" data-project-id="${project.id}">
                                            <td>
                                                <div class="project-name">${project.name}</div>
                                            </td>
                                            <td>
                                                <div class="project-description">
                                                    <c:choose>
                                                        <c:when test="${not empty project.description}">
                                                            ${project.description}
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-muted">Описание отсутствует</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </td>
                                            <td>
                                                <div class="project-meta">
                                                    <span class="meta-label">Создан:</span><br>
                                                        ${project.creatingDate}
                                                </div>
                                            </td>
                                            <td>
                                                <span class="creator-badge">Создатель</span>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="empty-state">
                                <h3>Проектов не найдено</h3>
                                <p>Вы еще не создали ни одного проекта</p>
                                <button class="btn-action" onclick="showSection('create-project')">
                                    Создать первый проект
                                </button>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- Секция "Все проекты" -->
                <div id="all-projects" class="content-section">
                    <div class="section-header">
                        <h2 class="section-title">Все мои проекты</h2>
                        <button class="close-section" onclick="hideSection('all-projects')">×</button>
                    </div>

                    <c:choose>
                        <c:when test="${not empty allProjects}">
                            <div class="table-responsive">
                                <table class="projects-table">
                                    <thead>
                                    <tr>
                                        <th>Название проекта</th>
                                        <th>Описание</th>
                                        <th>Дата создания</th>
                                        <th>Роль</th>
                                    </tr>
                                    </thead>
                                    <tbody>
                                    <c:forEach var="project" items="${allProjects}">
                                        <tr class="slide-in clickable-row" data-project-id="${project.id}">
                                            <td>
                                                <div class="project-name">${project.name}</div>
                                            </td>
                                            <td>
                                                <div class="project-description">
                                                    <c:choose>
                                                        <c:when test="${not empty project.description}">
                                                            ${project.description}
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="text-muted">Описание отсутствует</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </td>
                                            <td>
                                                <div class="project-meta">
                                                    <span class="meta-label">Создан:</span><br>
                                                        ${project.creatingDate}
                                                </div>
                                            </td>
                                            <td>
                                                <c:choose>
                                                    <c:when test="${project.creatorId == sessionScope.user_id}">
                                                        <span class="creator-badge">Создатель</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="project-meta">Участник</span>
                                                    </c:otherwise>
                                                </c:choose>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="empty-state">
                                <h3>Проектов не найдено</h3>
                                <p>Вы не участвуете ни в одном проекте</p>
                                <button class="btn-action" onclick="showSection('create-project')">
                                    Создать первый проект
                                </button>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>

                <!-- Секция "Создание проекта" -->
                <div id="create-project" class="content-section">
                    <div class="section-header">
                        <h2 class="section-title">Создание проекта</h2>
                        <button class="close-section" onclick="hideSection('create-project')">×</button>
                    </div>

                    <form method="post" action="${pageContext.request.contextPath}/homepage/projects" class="slide-in">
                        <input type="hidden" name="action" value="create">
                        <div class="form-group">
                            <label for="projectName" class="form-label">Название проекта *</label>
                            <input type="text" class="form-control" id="projectName" name="name"
                                   placeholder="Введите название проекта" required>
                        </div>
                        <div class="form-group">
                            <label for="projectDescription" class="form-label">Описание проекта</label>
                            <textarea class="form-control" id="projectDescription" name="description"
                                      rows="4" placeholder="Опишите ваш проект..."></textarea>
                        </div>
                        <div class="form-group">
                            <button type="submit" class="btn-action">Создать проект</button>
                        </div>
                    </form>
                </div>

            </div>
        </div>
    </div>
</div>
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
    function showSection(sectionId) {
        // Скрываем все секции
        document.querySelectorAll('.content-section').forEach(section => {
            section.classList.remove('active');
        });

        // Показываем выбранную секцию
        const targetSection = document.getElementById(sectionId);
        if (targetSection) {
            targetSection.classList.add('active');

            // Прокручиваем к секции
            targetSection.scrollIntoView({
                behavior: 'smooth',
                block: 'start'
            });
        }
    }

    function hideSection(sectionId) {
        const section = document.getElementById(sectionId);
        if (section) {
            section.classList.remove('active');
        }
    }

    // Показываем секцию при загрузке если есть параметр
    document.addEventListener('DOMContentLoaded', function() {
        const urlParams = new URLSearchParams(window.location.search);
        const action = urlParams.get('action');

        if (action === 'my') {
            showSection('my-projects');
        } else if (action === 'all') {
            showSection('all-projects');
        } else if (action === 'create') {
            showSection('create-project');
        }
    });

    // Закрытие секции при нажатии Escape
    document.addEventListener('keydown', function(event) {
        if (event.key === 'Escape') {
            document.querySelectorAll('.content-section').forEach(section => {
                section.classList.remove('active');
            });
        }
    });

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
    // Функция для перехода на страницу проекта
    function openProject(projectId) {
        console.log('Opening project:', projectId);
        window.location.href = '${pageContext.request.contextPath}/homepage/project/' + projectId;
    }

    // Добавляем обработчики клика на строки таблицы
    document.addEventListener('DOMContentLoaded', function() {
        // Для моих проектов
        document.querySelectorAll('#my-projects tr.clickable-row').forEach(row => {
            row.style.cursor = 'pointer';
            row.addEventListener('click', function() {
                const projectId = this.getAttribute('data-project-id');
                openProject(projectId);
            });
        });

        // Для всех проектов
        document.querySelectorAll('#all-projects tr.clickable-row').forEach(row => {
            row.style.cursor = 'pointer';
            row.addEventListener('click', function() {
                const projectId = this.getAttribute('data-project-id');
                openProject(projectId);
            });
        });
    });

    // Стиль для кликабельных строк
    const style = document.createElement('style');
    style.textContent = `
        .clickable-row:hover {
            background-color: #e9ecef !important;
            transform: translateX(5px);
            transition: all 0.2s ease;
        }
    `;
    document.head.appendChild(style);
</script>
</body>
</html>