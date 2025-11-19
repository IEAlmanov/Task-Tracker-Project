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
    <title>${project.name} - Task Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        body {
            background-color: #ffffff;
            color: #000000;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .main-content {
            flex: 1;
            padding: 2rem 0;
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

        .back-to-projects {
            position: fixed;
            bottom: 2rem;
            left: 2rem;
            z-index: 1001;
        }

        .project-header {
            background: #ffffff;
            border: 2px solid #000000;
            border-radius: 1rem;
            padding: 2rem;
            margin-bottom: 2rem;
        }

        .project-title {
            font-size: 2rem;
            font-weight: 700;
            color: #000;
            margin-bottom: 0.5rem;
        }

        .section-card {
            background: #ffffff;
            border: 2px solid #000000;
            border-radius: 1rem;
            padding: 1.5rem;
            margin-bottom: 2rem;
        }

        .task-item, .member-item {
            border: 1px solid #000000;
            border-radius: 0.5rem;
            padding: 1rem;
            margin-bottom: 0.75rem;
            background: #ffffff;
        }

        .task-item {
            cursor: pointer;
            transition: all 0.3s ease;
        }

        .task-item:hover {
            background-color: #f8f9fa;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        .btn-custom {
            background: #000000;
            border: 2px solid #000000;
            border-radius: 0.5rem;
            color: white;
            transition: all 0.3s ease;
        }

        .btn-custom:hover {
            background: #ffffff;
            color: #000000;
        }

        .btn-outline-custom {
            background: #ffffff;
            border: 2px solid #000000;
            border-radius: 0.5rem;
            color: #000000;
            transition: all 0.3s ease;
        }

        .btn-outline-custom:hover {
            background: #000000;
            color: #ffffff;
        }

        .badge-custom {
            background: #000000;
            color: white;
        }

        .form-container {
            border: 1px solid #000000;
            border-radius: 0.5rem;
            padding: 1rem;
            margin-bottom: 1rem;
            background: #f8f9fa;
        }

        .journal-btn {
            width: 100%;
            margin-top: 1rem;
            padding: 0.75rem;
            font-size: 1rem;
        }

        .task-content {
            flex: 1;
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

<div class="main-content">
    <div class="container">
        <!-- Навигация (без правой надписи) -->
        <nav class="mb-4">
            <!-- Убрана правая надпись -->
        </nav>

        <!-- Уведомления -->
        <c:if test="${not empty param.success}">
            <div class="alert alert-success border border-dark">
                <c:choose>
                    <c:when test="${param.success == 'user_added'}">Пользователь добавлен</c:when>
                    <c:when test="${param.success == 'user_removed'}">Пользователь удален</c:when>
                    <c:when test="${param.success == 'task_created'}">Задача создана</c:when>
                    <c:when test="${param.success == 'task_deleted'}">Задача удалена</c:when>
                </c:choose>
            </div>
        </c:if>

        <c:if test="${not empty param.error}">
            <div class="alert alert-danger border border-dark">
                <c:choose>
                    <c:when test="${param.error == 'user_not_found'}">Пользователь не найден</c:when>
                    <c:when test="${param.error == 'remove_failed'}">Ошибка удаления</c:when>
                    <c:when test="${param.error == 'task_failed'}">Ошибка создания задачи</c:when>
                    <c:when test="${param.error == 'delete_failed'}">Ошибка удаления задачи</c:when>
                </c:choose>
            </div>
        </c:if>

        <!-- Заголовок проекта -->
        <div class="project-header">
            <h1 class="project-title">${project.name}</h1>
            <div class="mb-3">
                <strong>Описание:</strong>
                <c:choose>
                    <c:when test="${not empty project.description}">
                        <div class="mt-1">${project.description}</div>
                    </c:when>
                    <c:otherwise>
                        <span class="text-muted">Нет описания</span>
                    </c:otherwise>
                </c:choose>
            </div>
            <div>
                <strong>Создатель:</strong> ${creatorLogin}
                <c:if test="${isCreator}"><span class="badge badge-custom">Вы</span></c:if>
            </div>
        </div>

        <div class="row">
            <!-- Задачи -->
            <div class="col-md-8">
                <div class="section-card">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h4 class="mb-0">Задачи</h4>
                        <c:if test="${isCreator}">
                            <button class="btn btn-custom btn-sm" onclick="showTaskForm()">+ Задача</button>
                        </c:if>
                    </div>

                    <!-- Форма задачи -->
                    <c:if test="${isCreator}">
                        <div id="taskForm" style="display: none;" class="form-container">
                            <form method="POST" action="${pageContext.request.contextPath}/homepage/project/${project.id}">
                                <input type="hidden" name="action" value="createTask">
                                <div class="mb-2">
                                    <input type="text" name="taskName" class="form-control" placeholder="Название" required>
                                </div>
                                <div class="mb-2">
                                    <textarea name="taskDescription" class="form-control" placeholder="Описание"></textarea>
                                </div>
                                <div class="mb-2">
                                    <select name="taskPriority" class="form-select">
                                        <option value="LOW">Низкий</option>
                                        <option value="MEDIUM">Средний</option>
                                        <option value="HIGH">Высокий</option>
                                    </select>
                                </div>
                                <div class="d-flex gap-2">
                                    <button type="submit" class="btn btn-custom btn-sm">Создать</button>
                                    <button type="button" class="btn btn-outline-custom btn-sm" onclick="hideTaskForm()">Отмена</button>
                                </div>
                            </form>
                        </div>
                    </c:if>

                    <!-- Список задач -->
                    <c:choose>
                        <c:when test="${not empty tasks}">
                            <div>
                                <c:forEach var="task" items="${tasks}">
                                    <div class="task-item" onclick="window.location.href='${pageContext.request.contextPath}/homepage/task/${task.id}'">
                                        <div class="d-flex justify-content-between align-items-start">
                                            <div class="task-content">
                                                <h6 class="fw-bold">${task.title}</h6>
                                                <c:if test="${not empty task.description}">
                                                    <p class="mb-2">${task.description}</p>
                                                </c:if>
                                                <div class="d-flex gap-3">
                                                    <small>
                                                        Статус:
                                                        <c:choose>
                                                            <c:when test="${task.status == 'OPEN'}"><span class="badge bg-warning text-dark">В работе</span></c:when>
                                                            <c:when test="${task.status == 'COMPLETED'}"><span class="badge bg-success">Готово</span></c:when>
                                                            <c:otherwise><span class="badge bg-secondary">${task.status}</span></c:otherwise>
                                                        </c:choose>
                                                    </small>
                                                    <small>
                                                        Приоритет:
                                                        <c:choose>
                                                            <c:when test="${task.priority == 'LOW'}"><span class="badge bg-info">Низкий</span></c:when>
                                                            <c:when test="${task.priority == 'MEDIUM'}"><span class="badge bg-primary">Средний</span></c:when>
                                                            <c:when test="${task.priority == 'HIGH'}"><span class="badge bg-danger">Высокий</span></c:when>
                                                        </c:choose>
                                                    </small>
                                                </div>
                                            </div>
                                            <c:if test="${isCreator}">
                                                <div onclick="event.stopPropagation()">
                                                    <form method="POST" action="${pageContext.request.contextPath}/homepage/project/${project.id}"
                                                          onsubmit="return confirm('Удалить задачу?')">
                                                        <input type="hidden" name="action" value="deleteTask">
                                                        <input type="hidden" name="taskId" value="${task.id}">
                                                        <button type="submit" class="btn btn-outline-custom btn-sm">×</button>
                                                    </form>
                                                </div>
                                            </c:if>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="text-center text-muted py-4">
                                <p>Задач нет</p>
                                <c:if test="${isCreator}">
                                    <button class="btn btn-custom" onclick="showTaskForm()">Создать первую задачу</button>
                                </c:if>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>

            <!-- Участники -->
            <div class="col-md-4">
                <div class="section-card">
                    <div class="d-flex justify-content-between align-items-center mb-3">
                        <h4 class="mb-0">Участники</h4>
                        <c:if test="${isCreator}">
                            <button class="btn btn-custom btn-sm" onclick="showMemberForm()">+ Участник</button>
                        </c:if>
                    </div>

                    <!-- Форма участника -->
                    <c:if test="${isCreator}">
                        <div id="memberForm" style="display: none;" class="form-container">
                            <form method="POST" action="${pageContext.request.contextPath}/homepage/project/${project.id}">
                                <input type="hidden" name="action" value="addUser">
                                <div class="mb-2">
                                    <input type="text" name="userLogin" class="form-control" placeholder="Логин" required>
                                </div>
                                <div class="d-flex gap-2">
                                    <button type="submit" class="btn btn-custom btn-sm">Добавить</button>
                                    <button type="button" class="btn btn-outline-custom btn-sm" onclick="hideMemberForm()">Отмена</button>
                                </div>
                            </form>
                        </div>
                    </c:if>

                    <!-- Список участников -->
                    <div>
                        <c:forEach var="member" items="${members}">
                            <div class="member-item">
                                <div class="d-flex justify-content-between align-items-center">
                                    <div>
                                        <strong>${member.login}</strong>
                                        <c:if test="${member.id == project.creatorId}">
                                            <span class="badge badge-custom ms-2">Создатель</span>
                                        </c:if>
                                    </div>
                                    <c:if test="${isCreator && member.id != project.creatorId}">
                                        <form method="POST" action="${pageContext.request.contextPath}/homepage/project/${project.id}"
                                              onsubmit="return confirm('Удалить участника?')">
                                            <input type="hidden" name="action" value="removeUser">
                                            <input type="hidden" name="userLogin" value="${member.login}">
                                            <button type="submit" class="btn btn-outline-custom btn-sm">×</button>
                                        </form>
                                    </c:if>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <!-- Кнопка Журнал работ под списком участников -->
                    <a href="${pageContext.request.contextPath}/homepage/project/workjournal?projectId=${project.id}"
                       class="btn btn-custom journal-btn">
                        📖 Журнал работ
                    </a>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Кнопка "Назад к проектам" внизу слева -->
<div class="back-to-projects">
    <a href="${pageContext.request.contextPath}/homepage/projects" class="logo-link">
        ← Назад к проектам
    </a>
</div>

<script>
    function showTaskForm() {
        document.getElementById('taskForm').style.display = 'block';
    }
    function hideTaskForm() {
        document.getElementById('taskForm').style.display = 'none';
    }
    function showMemberForm() {
        document.getElementById('memberForm').style.display = 'block';
    }
    function hideMemberForm() {
        document.getElementById('memberForm').style.display = 'none';
    }

    // Автоскрытие уведомлений
    setTimeout(() => {
        const alerts = document.querySelectorAll('.alert');
        alerts.forEach(alert => {
            alert.style.display = 'none';
        });
    }, 5000);
</script>
</body>
</html>