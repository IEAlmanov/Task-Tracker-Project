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
    <title>Журнал работ - Task Tracker</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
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

        .journal-header {
            background: #ffffff;
            border: 2px solid #000000;
            border-radius: 1rem;
            padding: 2rem;
            margin-bottom: 2rem;
        }

        .journal-title {
            font-size: 2rem;
            font-weight: 700;
            color: #000;
            margin-bottom: 0.5rem;
        }

        .form-section {
            background: #ffffff;
            border: 2px solid #000000;
            border-radius: 1rem;
            padding: 1.5rem;
            margin-bottom: 2rem;
        }

        .records-section {
            background: #ffffff;
            border: 2px solid #000000;
            border-radius: 1rem;
            padding: 1.5rem;
        }

        .record-card {
            border: 2px solid #000000;
            border-radius: 0.75rem;
            padding: 1rem;
            margin-bottom: 1rem;
            transition: all 0.3s ease;
            background: #ffffff;
        }

        .record-card:hover {
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.1);
            transform: translateY(-2px);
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
            transform: translateY(-1px);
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

        .hours-badge {
            background: #000000;
            color: white;
            padding: 0.5rem 1rem;
            border-radius: 0.5rem;
            font-weight: 600;
        }

        .date-badge {
            background: #6c757d;
            color: white;
            padding: 0.25rem 0.75rem;
            border-radius: 1rem;
            font-size: 0.8rem;
        }

        .empty-state {
            text-align: center;
            padding: 3rem;
            color: #6c757d;
        }

        .empty-state-icon {
            font-size: 3rem;
            margin-bottom: 1rem;
            opacity: 0.5;
        }

        .back-to-projects {
            position: fixed;
            bottom: 2rem;
            left: 2rem;
            z-index: 1001;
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
        <!-- Навигация (убрана правая надпись) -->
        <nav class="mb-4">
            <!-- Убрана правая надпись Task Tracker -->
        </nav>

        <!-- Заголовок журнала -->
        <div class="journal-header">
            <h1 class="journal-title">Журнал работ</h1>
            <p class="lead text-muted mb-0">Учет рабочего времени и результатов проекта</p>
        </div>

        <!-- Форма добавления записи -->
        <div class="form-section">
            <div class="d-flex justify-content-between align-items-center mb-3">
                <h4 class="mb-0">➕ Новая запись о работе</h4>
            </div>
            <form method="POST" action="${pageContext.request.contextPath}/homepage/project/workjournal">
                <input type="hidden" name="projectId" value="${projectId}">
                <div class="row g-3">
                    <div class="col-md-3">
                        <label class="form-label fw-bold">Часы работы</label>
                        <input type="number" name="hours" class="form-control" step="1" min="1" max="24" placeholder="Введите часы" required>
                    </div>
                    <div class="col-md-7">
                        <label class="form-label fw-bold">Результат работы</label>
                        <input type="text" name="description" class="form-control" placeholder="Опишите выполненную работу..." required>
                    </div>
                    <div class="col-md-2 d-flex align-items-end">
                        <button type="submit" class="btn btn-custom w-100">
                            <i class="fas fa-plus me-2"></i>Добавить
                        </button>
                    </div>
                </div>
            </form>
        </div>

        <!-- Список записей -->
        <div class="records-section">
            <div class="d-flex justify-content-between align-items-center mb-4">
                <h4 class="mb-0">История работ</h4>
                <span class="badge bg-dark fs-6">Всего записей: ${workRecords.size()}</span>
            </div>

            <c:choose>
                <c:when test="${not empty workRecords}">
                    <div>
                        <c:forEach var="record" items="${workRecords}">
                            <div class="record-card">
                                <div class="d-flex justify-content-between align-items-start mb-3">
                                    <div class="d-flex align-items-center">
                                        <div>
                                            <h6 class="mb-1 fw-bold">
                                                Участник проекта, ${sessionScope.user_name}
                                            </h6>
                                            <small class="text-muted">ID: ${record.userId}</small>
                                            <small class="text-muted">LOGIN: ${sessionScope.user_login}</small>
                                        </div>
                                    </div>
                                    <div class="text-end">
                                        <div class="hours-badge mb-2">
                                            ${record.hoursCount} ч.
                                        </div>
                                        <div class="date-badge">
                                                ${record.workDate}
                                        </div>
                                    </div>
                                </div>

                                <div class="mb-3">
                                    <p class="mb-2 fw-semibold">Выполненная работа:</p>
                                    <p class="mb-0 ps-3 border-start border-3 border-dark">${record.resultOfWork}</p>
                                </div>

                                <c:if test="${record.userId == sessionScope.user_id}">
                                    <div class="d-flex justify-content-between align-items-center">
                                        <div></div>
                                        <div>
                                            <button class="btn btn-outline-custom btn-sm"
                                                    onclick="showEditForm(${record.id}, ${record.hoursCount}, '${record.resultOfWork}')">
                                                <i class="fas fa-edit me-1"></i>Изменить
                                            </button>
                                        </div>
                                    </div>

                                    <!-- Форма редактирования (скрыта) -->
                                    <div id="editForm-${record.id}" style="display: none;" class="mt-3 p-3 border border-dark rounded">
                                        <h6 class="mb-3">Редактирование записи</h6>
                                        <form method="POST" action="${pageContext.request.contextPath}/homepage/project/workjournal">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="projectId" value="${projectId}">
                                            <input type="hidden" name="recordId" value="${record.id}">
                                            <div class="row g-3 align-items-end">
                                                <div class="col-md-3">
                                                    <label class="form-label fw-bold">Часы работы</label>
                                                    <input type="number" name="hours" class="form-control" step="1" min="1" max="24" required
                                                           id="hours-${record.id}">
                                                </div>
                                                <div class="col-md-7">
                                                    <label class="form-label fw-bold">Результат работы</label>
                                                    <input type="text" name="description" class="form-control" required
                                                           id="description-${record.id}">
                                                </div>
                                                <div class="col-md-2">
                                                    <div class="d-grid gap-2">
                                                        <button type="submit" class="btn btn-custom btn-sm">
                                                            <i class="fas fa-save me-1"></i>Сохранить
                                                        </button>
                                                        <button type="button" class="btn btn-outline-custom btn-sm"
                                                                onclick="hideEditForm(${record.id})">
                                                            <i class="fas fa-times me-1"></i>Отмена
                                                        </button>
                                                    </div>
                                                </div>
                                            </div>
                                        </form>
                                    </div>
                                </c:if>
                            </div>
                        </c:forEach>
                    </div>
                </c:when>
                <c:otherwise>
                    <div class="empty-state">
                        <h4>Записей о работе пока нет</h4>
                        <p class="mb-3">Начните добавлять записи о выполненной работе</p>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</div>

<!-- Кнопка "Назад к проекту" внизу слева -->
<div class="back-to-projects">
    <a href="${pageContext.request.contextPath}/homepage/project/${projectId}" class="logo-link">
        ← Назад к проекту
    </a>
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
    function showEditForm(recordId, hours, description) {
        document.getElementById('hours-' + recordId).value = hours;
        document.getElementById('description-' + recordId).value = description;
        document.getElementById('editForm-' + recordId).style.display = 'block';
    }

    function hideEditForm(recordId) {
        document.getElementById('editForm-' + recordId).style.display = 'none';
    }
</script>
</body>
</html>