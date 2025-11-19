package ru.almanov.servlets;

import ru.almanov.models.Task;

import ru.almanov.service.interfaces.UserTaskService;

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

@WebServlet("/homepage/tasks")
public class TasksServlet extends HttpServlet {
    private UserTaskService userTaskService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        ServletContext servletContext = config.getServletContext();
        userTaskService = (UserTaskService) servletContext.getAttribute("userTaskService");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("=== TasksServlet.doGet started ===");

        HttpSession session = request.getSession();
        int userId = (Integer) session.getAttribute("user_id");
        System.out.println("User ID: " + userId);

        try {
            List<Task> myProjectsTasks = userTaskService.getTasksFromUserProjects(userId);
            List<Task> allProjectsTasks = userTaskService.getUsersTasks(userId);

            if (myProjectsTasks == null) {
                myProjectsTasks = new java.util.ArrayList<>();
            }
            if (allProjectsTasks == null) {
                allProjectsTasks = new java.util.ArrayList<>();
            }

            request.setAttribute("myProjectsTasks", myProjectsTasks);
            request.setAttribute("allProjectsTasks", allProjectsTasks);
            request.setAttribute("myProjectsTasksCount", myProjectsTasks.size());
            request.setAttribute("allProjectsTasksCount", allProjectsTasks.size());

            request.getRequestDispatcher("/jsp/tasks.jsp").forward(request, response);

        } catch (Exception e) {
            System.out.println("ERROR in TasksServlet: " + e.getMessage());
            e.printStackTrace();
            response.sendError(500, "Ошибка при загрузке задач: " + e.getMessage());
        }
    }
}