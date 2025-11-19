<%--
  Created by IntelliJ IDEA.
  User: 06alm
  Date: 11.11.2025
  Time: 19:35
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<html>
<head>
    <title>Мои задачи - Task Tracker</title>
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
            background: linear-gradient(135deg, #fff 0%, #f8f9fa 100%);
            border: 1px solid #dee2e6;
            border-radius: 1rem;
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.1);
            padding: 2rem;
            margin-bottom: 2rem;
        }

        .page-title {
            font-size: 2.5rem;
            font-weight: 700;
            color: #000;
            margin-bottom: 0.5rem;
        }

        .page-subtitle {
            font-size: 1.1rem;
            color: #6c757d;
        }

        /* Стили для кнопок */
        .buttons-section {
            background: #fff;
            border: 1px solid #dee2e6;
            border-radius: 1rem;
            padding: 1.5rem;
            margin-bottom: 2rem;
            text-align: center;
        }

        .buttons-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: #000;
            margin-bottom: 1.5rem;
        }

        .buttons-group {
            display: flex;
            gap: 1rem;
            justify-content: center;
            flex-wrap: wrap;
        }

        .btn-show-tasks {
            background: #000;
            color: #fff;
            border: 2px solid #000;
            padding: 1rem 2rem;
            border-radius: 0.75rem;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            min-width: 280px;
        }

        .btn-show-tasks:hover {
            background: #fff;
            color: #000;
            transform: translateY(-2px);
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.15);
        }

        .btn-show-tasks .tasks-count {
            background: rgba(255, 255, 255, 0.2);
            padding: 0.25rem 0.75rem;
            border-radius: 1rem;
            font-size: 0.9rem;
            margin-left: auto;
        }

        .btn-show-tasks:hover .tasks-count {
            background: rgba(0, 0, 0, 0.1);
        }

        /* Стили для списков задач */
        .tasks-section {
            display: none;
            margin-bottom: 2rem;
        }

        .tasks-section.active {
            display: block;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1.5rem;
            padding-bottom: 1rem;
            border-bottom: 2px solid #f1f3f4;
        }

        .section-title {
            font-size: 1.5rem;
            font-weight: 600;
            color: #000;
            display: flex;
            align-items: center;
            gap: 0.75rem;
        }

        .btn-hide-tasks {
            background: #6c757d;
            color: white;
            border: none;
            padding: 0.5rem 1rem;
            border-radius: 0.5rem;
            cursor: pointer;
            font-size: 0.9rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .btn-hide-tasks:hover {
            background: #5a6268;
        }

        /* Стили для карточек задач */
        .tasks-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(350px, 1fr));
            gap: 1.5rem;
        }

        .task-card {
            background: #fff;
            border: 1px solid #e9ecef;
            border-radius: 1rem;
            padding: 1.5rem;
            transition: all 0.3s ease;
            position: relative;
        }

        .task-card:hover {
            border-color: #000;
            box-shadow: 0 0.5rem 1.5rem rgba(0, 0, 0, 0.1);
            transform: translateY(-2px);
        }

        .task-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1rem;
        }

        .task-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: #000;
            margin: 0;
            flex: 1;
        }

        .task-priority {
            padding: 0.25rem 0.75rem;
            border-radius: 1rem;
            font-size: 0.75rem;
            font-weight: 600;
            margin-left: 1rem;
            flex-shrink: 0;
        }

        .priority-high {
            background-color: #dc3545;
            color: white;
        }

        .priority-medium {
            background-color: #ffc107;
            color: #000;
        }

        .priority-low {
            background-color: #28a745;
            color: white;
        }

        .task-description {
            color: #6c757d;
            line-height: 1.5;
            margin-bottom: 1rem;
        }

        .task-meta {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
            font-size: 0.85rem;
            color: #6c757d;
        }

        .meta-item {
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .meta-label {
            font-weight: 600;
            color: #495057;
        }

        .task-status {
            padding: 0.25rem 0.75rem;
            border-radius: 1rem;
            font-size: 0.75rem;
            font-weight: 600;
            display: inline-block;
        }

        .status-open {
            background-color: #17a2b8;
            color: white;
        }

        .status-in-progress {
            background-color: #007bff;
            color: white;
        }

        .status-completed {
            background-color: #28a745;
            color: white;
        }

        .task-project {
            color: #6c757d;
            font-style: italic;
        }

        .project-creator-badge {
            background-color: #000;
            color: white;
            padding: 0.2rem 0.5rem;
            border-radius: 0.5rem;
            font-size: 0.7rem;
            margin-left: 0.5rem;
        }

        .task-actions {
            display: flex;
            gap: 0.5rem;
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 1px solid #f1f3f4;
        }

        .btn-project-link {
            background: #000;
            color: #fff;
            border: 2px solid #000;
            padding: 0.4rem 0.8rem;
            border-radius: 0.5rem;
            text-decoration: none;
            transition: all 0.3s ease;
            font-size: 0.8rem;
            flex: 1;
            text-align: center;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .btn-project-link:hover {
            background: #fff;
            color: #000;
        }

        .empty-state {
            text-align: center;
            padding: 3rem 2rem;
            color: #6c757d;
            background: #fff;
            border: 1px solid #dee2e6;
            border-radius: 1rem;
        }

        .empty-state-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
            opacity: 0.5;
        }

        .empty-state h3 {
            font-size: 1.25rem;
            margin-bottom: 0.5rem;
            color: #495057;
        }

        .empty-state p {
            font-size: 1rem;
            margin-bottom: 1.5rem;
        }

        .btn-create-task {
            background: #000;
            color: #fff;
            border: 2px solid #000;
            padding: 0.6rem 1.25rem;
            border-radius: 0.5rem;
            text-decoration: none;
            transition: all 0.3s ease;
            font-size: 0.9rem;
            display: inline-flex;
            align-items: center;
            gap: 0.5rem;
        }

        .btn-create-task:hover {
            background: #fff;
            color: #000;
        }

        .task-card-link {
            text-decoration: none;
            color: inherit;
            display: block;
        }

        .task-card-link:hover {
            text-decoration: none;
            color: inherit;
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
    </style>
</head>
<body>
<!-- Левый верхний угол - логотип -->
<div class="header-left">
    <a href="${pageContext.request.contextPath}/homepage" class="logo-link">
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
        </div>
    </div>

    <!-- Кнопка админа внизу панели -->
    <div class="admin-bottom-btn">
        <a href="${pageContext.request.contextPath}/homepage/admin" class="admin-btn">
            Я - Админ
        </a>
    </div>
</div>

<div class="main-content">
    <div class="container">
        <!-- Заголовок страницы -->
        <div class="page-header">
            <h1 class="page-title">Мои задачи</h1>
            <p class="page-subtitle">Управляйте задачами из ваших проектов</p>
        </div>

        <!-- Кнопки выбора -->
        <div class="buttons-section">
            <h3 class="buttons-title">Выберите тип задач для просмотра</h3>
            <div class="buttons-group">
                <button class="btn-show-tasks" onclick="showTasks('my-projects')">
                    <i class="fas fa-user"></i>
                    Задачи из моих проектов
                    <span class="tasks-count">${myProjectsTasksCount}</span>
                </button>
                <button class="btn-show-tasks" onclick="showTasks('all-projects')">
                    <i class="fas fa-users"></i>
                    Задачи из всех проектов
                    <span class="tasks-count">${allProjectsTasksCount}</span>
                </button>
            </div>
        </div>

        <!-- Секция: Задачи из моих проектов -->
        <div id="my-projects-section" class="tasks-section">
            <div class="section-header">
                <h2 class="section-title">
                    <i class="fas fa-user"></i>
                    Задачи из моих проектов
                </h2>
                <button class="btn-hide-tasks" onclick="hideTasks('my-projects')">
                    <i class="fas fa-times"></i> Скрыть
                </button>
            </div>

            <div class="tasks-grid">
                <c:if test="${not empty myProjectsTasks}">
                    <c:forEach var="task" items="${myProjectsTasks}">
                        <c:if test="${not empty task}">
                            <a href="${pageContext.request.contextPath}/homepage/task/${task.id}" class="task-card-link">
                                <div class="task-card">
                                    <div class="task-header">
                                        <h3 class="task-title">
                                            <c:out value="${task.title}" default="Без названия"/>
                                        </h3>
                                        <c:if test="${not empty task.priority}">
                                            <span class="task-priority priority-${task.priority.toLowerCase()}">
                                                <c:choose>
                                                    <c:when test="${task.priority == 'HIGH'}">Высокий</c:when>
                                                    <c:when test="${task.priority == 'MEDIUM'}">Средний</c:when>
                                                    <c:when test="${task.priority == 'LOW'}">Низкий</c:when>
                                                    <c:otherwise><c:out value="${task.priority}"/></c:otherwise>
                                                </c:choose>
                                            </span>
                                        </c:if>
                                    </div>

                                    <div class="task-description">
                                        <c:choose>
                                            <c:when test="${not empty task.description}">
                                                <c:out value="${task.description}"/>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">Описание отсутствует</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>

                                    <div class="task-meta">
                                        <div class="meta-item">
                                            <span class="meta-label">Статус:</span>
                                            <c:if test="${not empty task.status}">
                                                <span class="task-status status-${task.status.toLowerCase().replace('_', '-')}">
                                                    <c:choose>
                                                        <c:when test="${task.status == 'OPEN'}">В работе</c:when>
                                                        <c:when test="${task.status == 'COMPLETED'}">Завершена</c:when>
                                                        <c:otherwise><c:out value="${task.status}"/></c:otherwise>
                                                    </c:choose>
                                                </span>
                                            </c:if>
                                        </div>

                                        <div class="meta-item">
                                            <span class="meta-label">Проект:</span>
                                            <span class="task-project">
                                                Проект #${task.projectId}
                                            </span>
                                            <span class="project-creator-badge">Мой проект</span>
                                        </div>

                                        <div class="meta-item">
                                            <span class="meta-label">Создана:</span>
                                            <c:choose>
                                                <c:when test="${not empty task.creatingDate}">
                                                    ${task.creatingDate}
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted">Не указана</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>

                                    <div class="task-actions">
                                        <span class="btn-project-link">
                                            <i class="fas fa-external-link-alt"></i> Подробнее
                                        </span>
                                    </div>
                                </div>
                            </a>
                        </c:if>
                    </c:forEach>
                </c:if>
            </div>

            <!-- Состояние пустого списка -->
            <c:if test="${empty myProjectsTasks}">
                <div class="empty-state">
                    <div class="empty-state-icon">👑</div>
                    <h3>Нет задач в ваших проектах</h3>
                    <p>Создайте задачи в проектах, где вы являетесь создателем</p>
                    <a href="${pageContext.request.contextPath}/homepage/projects" class="btn-create-task">
                        <i class="fas fa-folder"></i> Перейти к моим проектам
                    </a>
                </div>
            </c:if>
        </div>

        <!-- Секция: Задачи из всех проектов -->
        <div id="all-projects-section" class="tasks-section">
            <div class="section-header">
                <h2 class="section-title">
                    <i class="fas fa-users"></i>
                    Задачи из всех проектов
                </h2>
                <button class="btn-hide-tasks" onclick="hideTasks('all-projects')">
                    <i class="fas fa-times"></i> Скрыть
                </button>
            </div>

            <div class="tasks-grid">
                <c:if test="${not empty allProjectsTasks}">
                    <c:forEach var="task" items="${allProjectsTasks}">
                        <c:if test="${not empty task}">
                            <a href="${pageContext.request.contextPath}/homepage/task/${task.id}" class="task-card-link">
                                <div class="task-card">
                                    <div class="task-header">
                                        <h3 class="task-title">
                                            <c:out value="${task.title}" default="Без названия"/>
                                        </h3>
                                        <c:if test="${not empty task.priority}">
                                            <span class="task-priority priority-${task.priority.toLowerCase()}">
                                                <c:choose>
                                                    <c:when test="${task.priority == 'HIGH'}">Высокий</c:when>
                                                    <c:when test="${task.priority == 'MEDIUM'}">Средний</c:when>
                                                    <c:when test="${task.priority == 'LOW'}">Низкий</c:when>
                                                    <c:otherwise><c:out value="${task.priority}"/></c:otherwise>
                                                </c:choose>
                                            </span>
                                        </c:if>
                                    </div>

                                    <div class="task-description">
                                        <c:choose>
                                            <c:when test="${not empty task.description}">
                                                <c:out value="${task.description}"/>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="text-muted">Описание отсутствует</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>

                                    <div class="task-meta">
                                        <div class="meta-item">
                                            <span class="meta-label">Статус:</span>
                                            <c:if test="${not empty task.status}">
                                                <span class="task-status status-${task.status.toLowerCase().replace('_', '-')}">
                                                    <c:choose>
                                                        <c:when test="${task.status == 'OPEN'}">В работе</c:when>
                                                        <c:when test="${task.status == 'COMPLETED'}">Завершена</c:when>
                                                        <c:otherwise><c:out value="${task.status}"/></c:otherwise>
                                                    </c:choose>
                                                </span>
                                            </c:if>
                                        </div>

                                        <div class="meta-item">
                                            <span class="meta-label">Проект:</span>
                                            <span class="task-project">
                                                Проект #${task.projectId}
                                            </span>
                                        </div>

                                        <div class="meta-item">
                                            <span class="meta-label">Создана:</span>
                                            <c:choose>
                                                <c:when test="${not empty task.creatingDate}">
                                                    ${task.creatingDate}
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="text-muted">Не указана</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>

                                    <div class="task-actions">
                                        <span class="btn-project-link">
                                            <i class="fas fa-external-link-alt"></i> Подробнее
                                        </span>
                                    </div>
                                </div>
                            </a>
                        </c:if>
                    </c:forEach>
                </c:if>
            </div>

            <!-- Состояние пустого списка -->
            <c:if test="${empty allProjectsTasks}">
                <div class="empty-state">
                    <div class="empty-state-icon">👥</div>
                    <h3>Нет задач в проектах</h3>
                    <p>Вы не участвуете ни в одном проекте с задачами</p>
                    <a href="${pageContext.request.contextPath}/homepage/projects" class="btn-create-task">
                        <i class="fas fa-folder"></i> Перейти к проектам
                    </a>
                </div>
            </c:if>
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
    function showTasks(type) {
        // Скрыть все секции
        document.querySelectorAll('.tasks-section').forEach(section => {
            section.classList.remove('active');
        });

        // Показать выбранную секцию
        document.getElementById(type + '-section').classList.add('active');

        // Прокрутить к секции
        document.getElementById(type + '-section').scrollIntoView({
            behavior: 'smooth',
            block: 'start'
        });
    }

    function hideTasks(type) {
        document.getElementById(type + '-section').classList.remove('active');

        // Прокрутить обратно к кнопкам
        document.querySelector('.buttons-section').scrollIntoView({
            behavior: 'smooth',
            block: 'start'
        });
    }
    function toggleSidebar() {
        const sidebar = document.querySelector('.sidebar');
        const overlay = document.querySelector('.sidebar-overlay');
        sidebar.classList.toggle('active');
        overlay.classList.toggle('active');
    }
</script>
</body>
</html>