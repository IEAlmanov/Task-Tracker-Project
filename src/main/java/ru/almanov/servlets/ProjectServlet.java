package ru.almanov.servlets;

import ru.almanov.models.Project;
import ru.almanov.models.Task;
import ru.almanov.models.User;
import ru.almanov.service.interfaces.ProjectService;
import ru.almanov.service.interfaces.TaskService;
import ru.almanov.service.interfaces.UserProjectService;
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

@WebServlet("/homepage/project/*")
public class ProjectServlet extends HttpServlet {
    private ProjectService projectService;
    private UserProjectService userProjectService;
    private UserService userService;
    private TaskService taskService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        ServletContext servletContext = config.getServletContext();
        projectService = (ProjectService) servletContext.getAttribute("projectService");
        userProjectService = (UserProjectService) servletContext.getAttribute("userProjectService");
        userService = (UserService) servletContext.getAttribute("userService");
        taskService = (TaskService) servletContext.getAttribute("taskService");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        int userId = (Integer) session.getAttribute("user_id");
        String pathInfo = request.getPathInfo();


        try {
            String projectIdStr = pathInfo.substring(1);
            int projectId = Integer.parseInt(projectIdStr);

            Project project = projectService.getProjectById(projectId).get();


            Optional<User> creatorOptional = userService.getUserById(project.getCreatorId());
            String creatorLogin = "Неизвестный пользователь";
            String creatorName = "Неизвестный";

            if (creatorOptional.isPresent()) {
                User creator = creatorOptional.get();
                creatorLogin = creator.getLogin();
                creatorName = creator.getFirstName();
            }

            boolean isCreator = userProjectService.isUserCreatorOfProject(userId, projectId);

            List<User> projectMembers = userProjectService.getAllProjectMembers(projectId);
            List<Task> projectTasks = taskService.getAllProjectTasks(projectId);

            request.setAttribute("project", project);
            request.setAttribute("isCreator", isCreator);
            request.setAttribute("currentUserId", userId);
            request.setAttribute("creatorLogin", creatorLogin);
            request.setAttribute("creatorFirstName", creatorName);
            request.setAttribute("members", projectMembers);
            request.setAttribute("tasks", projectTasks);

            request.getRequestDispatcher("/jsp/project.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            System.out.println("Invalid project ID format: " + e.getMessage());
            response.sendError(400, "Invalid project ID");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        int userId = (Integer) session.getAttribute("user_id");
        String pathInfo = request.getPathInfo();
        String action = request.getParameter("action");

        try {
            String projectIdStr = pathInfo.substring(1);
            int projectId = Integer.parseInt(projectIdStr);

            if (!userProjectService.isUserCreatorOfProject(userId, projectId)) {
                System.out.println("User is not creator, access denied");
                response.sendError(403, "Only project creator can perform this action");
                return;
            }

            boolean success = false;
            String redirectUrl = "/homepage/project/" + projectId;
            String message = "";

            switch (action) {
                case "addUser":
                    success = handleAddUser(request, projectId);
                    message = success ? "user_added" : "user_not_found";
                    break;

                case "removeUser":
                    success = handleRemoveUser(request, projectId);
                    message = success ? "user_removed" : "remove_failed";
                    break;

                case "createTask":
                    success = handleCreateTask(request, projectId, userId);
                    message = success ? "task_created" : "task_failed";
                    break;

                case "deleteTask":
                    success = handleDeleteTask(request, projectId);
                    message = success ? "task_deleted" : "delete_failed";
                    break;

                default:
                    message = "unknown_action";
            }

            if (success) {
                redirectUrl += "?success=" + message;
            } else {
                redirectUrl += "?error=" + message;
            }

            response.sendRedirect(redirectUrl);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/homepage/projects?error=invalid_id");
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect(request.getContextPath() + "/homepage/projects?error=server_error");
        }
    }

    private boolean handleAddUser(HttpServletRequest request, int projectId) {
        String userLogin = request.getParameter("userLogin");


        boolean result = userProjectService.addUserInProject(projectId, userLogin.trim());
        return result;
    }

    private boolean handleRemoveUser(HttpServletRequest request, int projectId) {
        String userLogin = request.getParameter("userLogin");

        if (userLogin == null || userLogin.trim().isEmpty()) {
            return false;
        }

        // Находим пользователя по логину
        Optional<User> userOptional = userService.getUserByLogin(userLogin.trim());
        if (!userOptional.isPresent()) {
            return false;
        }

        String userLoginToRemove = userOptional.get().getLogin();

        Project project = projectService.getProjectById(projectId).get();

        boolean result = userProjectService.removeUserFromProject(projectId, userLoginToRemove);
        return result;
    }

    private boolean handleCreateTask(HttpServletRequest request, int projectId, int userId) {
        String taskName = request.getParameter("taskName");
        String taskDescription = request.getParameter("taskDescription");


        boolean result = taskService.addTask(
                taskName.trim(),
                taskDescription,
                projectId,
                userId,
                "MEDIUM",
                "OPEN");

        if(result) {
            System.out.println("Created task: " + taskName);
        }else{
            System.out.println("Failed to create task: " + taskName);
        }
        return result;
    }

    private boolean handleDeleteTask(HttpServletRequest request, int projectId) {
        String taskIdStr = request.getParameter("taskId");

        try {
            int taskId = Integer.parseInt(taskIdStr);

            // Проверяем, что задача принадлежит проекту
            Optional<Task> taskOptional = taskService.getTaskById(taskId);
            if (!taskOptional.isPresent()) {
                return false;
            }

            Task task = taskOptional.get();
            if (task.getProjectId() != projectId) {
                return false;
            }

            boolean result = taskService.deleteTaskById(taskId);
            return result;

        } catch (NumberFormatException e) {
            return false;
        }
    }
}