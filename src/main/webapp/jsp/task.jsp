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
  <title>${task.title} - Task Tracker</title>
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

    .back-to-project {
      position: fixed;
      bottom: 2rem;
      left: 2rem;
      z-index: 1001;
    }

    .task-header {
      background: #ffffff;
      border: 2px solid #000000;
      border-radius: 1rem;
      padding: 2rem;
      margin-bottom: 2rem;
    }

    .task-title {
      font-size: 2rem;
      font-weight: 700;
      color: #000;
      margin-bottom: 1rem;
    }

    .section-card {
      background: #ffffff;
      border: 2px solid #000000;
      border-radius: 1rem;
      padding: 1.5rem;
      margin-bottom: 2rem;
    }

    .comment-item {
      border: 1px solid #000000;
      border-radius: 0.5rem;
      padding: 1rem;
      margin-bottom: 1rem;
      background: #ffffff;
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
    <!-- Навигация -->
    <nav class="mb-4">
      <!-- Пустая навигация -->
    </nav>

    <!-- Заголовок задачи -->
    <div class="task-header">
      <h1 class="task-title">${task.title}</h1>
      <div class="mb-3">
        <strong>Описание:</strong>
        <c:choose>
          <c:when test="${not empty task.description}">
            <div class="mt-1">${task.description}</div>
          </c:when>
          <c:otherwise>
            <span class="text-muted">Нет описания</span>
          </c:otherwise>
        </c:choose>
      </div>
      <div class="row">
        <div class="col-md-4">
          <strong>Статус:</strong>
          <c:choose>
            <c:when test="${task.status == 'OPEN'}"><span class="badge bg-warning text-dark">В работе</span></c:when>
            <c:when test="${task.status == 'COMPLETED'}"><span class="badge bg-success">Готово</span></c:when>
            <c:otherwise><span class="badge bg-secondary">${task.status}</span></c:otherwise>
          </c:choose>
        </div>
        <div class="col-md-4">
          <strong>Приоритет:</strong>
          <c:choose>
            <c:when test="${task.priority == 'LOW'}"><span class="badge bg-info">Низкий</span></c:when>
            <c:when test="${task.priority == 'MEDIUM'}"><span class="badge bg-primary">Средний</span></c:when>
            <c:when test="${task.priority == 'HIGH'}"><span class="badge bg-danger">Высокий</span></c:when>
          </c:choose>
        </div>
        <div class="col-md-4">
          <strong>Создатель:</strong> ${creatorLogin}
        </div>
      </div>
    </div>

    <!-- Комментарии -->
    <div class="section-card">
      <div class="d-flex justify-content-between align-items-center mb-3">
        <h4 class="mb-0">💬 Комментарии</h4>
      </div>

      <!-- Форма добавления комментария -->
      <div class="form-container">
        <form method="POST" action="${pageContext.request.contextPath}/homepage/task/${task.id}">
          <input type="hidden" name="action" value="addComment">
          <div class="mb-2">
            <input type="text" name="title" class="form-control" placeholder="Заголовок комментария" required>
          </div>
          <div class="mb-2">
            <textarea name="description" class="form-control" placeholder="Текст комментария" rows="3" required></textarea>
          </div>
          <div class="d-flex gap-2">
            <button type="submit" class="btn btn-custom btn-sm">💬 Добавить комментарий</button>
          </div>
        </form>
      </div>

      <!-- Список комментариев -->
      <c:choose>
        <c:when test="${not empty comments}">
          <div>
            <c:forEach var="comment" items="${comments}">
              <div class="comment-item">
                <div class="d-flex justify-content-between align-items-start mb-2">
                  <div>
                    <h6 class="fw-bold mb-1">${comment.title}</h6>
                    <small class="text-muted">${comment.creatingDate}</small>
                  </div>
                  <c:if test="${comment.creatorId == currentUserId}">
                    <div class="d-flex gap-1">
                      <button class="btn btn-outline-custom btn-sm"
                              onclick="showEditCommentForm(${comment.id}, '${comment.title}', '${comment.description}')">
                        ✏️
                      </button>
                      <form method="POST" action="${pageContext.request.contextPath}/homepage/task/${task.id}"
                            onsubmit="return confirm('Удалить комментарий?')">
                        <input type="hidden" name="action" value="deleteComment">
                        <input type="hidden" name="commentId" value="${comment.id}">
                        <button type="submit" class="btn btn-outline-custom btn-sm">×</button>
                      </form>
                    </div>
                  </c:if>
                </div>
                <p class="mb-0">${comment.description}</p>

                <!-- Форма редактирования комментария (скрыта) -->
                <c:if test="${comment.creatorId == currentUserId}">
                  <div id="editComment-${comment.id}" style="display: none;" class="mt-3 p-3 border border-dark rounded">
                    <h6 class="mb-3">✏️ Редактирование комментария</h6>
                    <form method="POST" action="${pageContext.request.contextPath}/homepage/task/${task.id}">
                      <input type="hidden" name="action" value="updateComment">
                      <input type="hidden" name="commentId" value="${comment.id}">
                      <div class="mb-2">
                        <input type="text" name="title" class="form-control" required
                               id="commentTitle-${comment.id}">
                      </div>
                      <div class="mb-2">
                                                <textarea name="description" class="form-control" rows="3" required
                                                          id="commentDescription-${comment.id}"></textarea>
                      </div>
                      <div class="d-flex gap-2">
                        <button type="submit" class="btn btn-custom btn-sm">💾 Сохранить</button>
                        <button type="button" class="btn btn-outline-custom btn-sm"
                                onclick="hideEditCommentForm(${comment.id})">❌ Отмена</button>
                      </div>
                    </form>
                  </div>
                </c:if>
              </div>
            </c:forEach>
          </div>
        </c:when>
        <c:otherwise>
          <div class="text-center text-muted py-4">
            <p>Комментариев пока нет</p>
          </div>
        </c:otherwise>
      </c:choose>
    </div>
  </div>
</div>

<!-- Кнопка "Назад к проекту" внизу слева -->
<div class="back-to-project">
  <a href="javascript:history.back()" class="logo-link">
    ← Назад
  </a>
</div>

<script>
  function showEditCommentForm(commentId, title, description) {
    document.getElementById('commentTitle-' + commentId).value = title;
    document.getElementById('commentDescription-' + commentId).value = description;
    document.getElementById('editComment-' + commentId).style.display = 'block';
  }

  function hideEditCommentForm(commentId) {
    document.getElementById('editComment-' + commentId).style.display = 'none';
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