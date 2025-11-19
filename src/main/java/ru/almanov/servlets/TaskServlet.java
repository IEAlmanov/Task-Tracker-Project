package ru.almanov.servlets;

import ru.almanov.models.Comment;
import ru.almanov.models.Task;
import ru.almanov.models.User;
import ru.almanov.service.interfaces.CommentService;
import ru.almanov.service.interfaces.TaskService;
import ru.almanov.service.interfaces.UserService;

import javax.servlet.ServletConfig;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;
import java.util.Optional;

@WebServlet("/homepage/task/*")
public class TaskServlet extends HttpServlet {
    private TaskService taskService;
    private CommentService commentService;
    private UserService userService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        ServletContext servletContext = config.getServletContext();
        taskService = (TaskService) servletContext.getAttribute("taskService");
        commentService = (CommentService) servletContext.getAttribute("commentService");
        userService = (UserService) servletContext.getAttribute("userService");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        int userId = (Integer) session.getAttribute("user_id");

        try {
            String pathInfo = request.getPathInfo();
            String taskIdStr = pathInfo.substring(1);
            int taskId = Integer.parseInt(taskIdStr);

            Task task = taskService.getTaskById(taskId).get();

            List<Comment> comments = commentService.getCommentsByTaskId(taskId);

            String creatorLogin = "Unknown";
            Optional<User> creatorOptional = userService.getUserById(task.getCreatorId());
            if (creatorOptional.isPresent()) {
                creatorLogin = creatorOptional.get().getLogin();
            }

            request.setAttribute("task", task);
            request.setAttribute("comments", comments);
            request.setAttribute("creatorLogin", creatorLogin);
            request.setAttribute("currentUserId", userId);

            request.getRequestDispatcher("/jsp/task.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid task ID");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Server error");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession();
        int userId = (Integer) session.getAttribute("user_id");

        try {
            String pathInfo = request.getPathInfo();
            String taskIdStr = pathInfo.substring(1);
            int taskId = Integer.parseInt(taskIdStr);

            String action = request.getParameter("action");

            if ("addComment".equals(action)) {
                String title = request.getParameter("title");
                String description = request.getParameter("description");

                boolean success = commentService.addComment(taskId, userId, title, description);

            } else if ("updateComment".equals(action)) {
                int commentId = Integer.parseInt(request.getParameter("commentId"));
                String title = request.getParameter("title");
                String description = request.getParameter("description");

                boolean success = commentService.updateComment(commentId, userId, title, description);

            } else if ("deleteComment".equals(action)) {
                int commentId = Integer.parseInt(request.getParameter("commentId"));

                boolean success = commentService.deleteComment(commentId, userId);
            }

            response.sendRedirect(request.getContextPath() + "/homepage/task/" + taskId);

        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid ID format");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(500, "Error processing request");
        }
    }
}