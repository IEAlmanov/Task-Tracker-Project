package ru.almanov.servlets;

import ru.almanov.models.Project;
import ru.almanov.service.interfaces.ProjectService;
import ru.almanov.service.interfaces.UserProjectService;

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

@WebServlet("/homepage/projects")
public class ProjectsServlet extends HttpServlet {
    private UserProjectService userProjectService;
    private ProjectService projectService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        ServletContext servletContext = config.getServletContext();
        userProjectService = (UserProjectService) servletContext.getAttribute("userProjectService");
        projectService = (ProjectService) servletContext.getAttribute("projectService");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        int userId = (Integer) session.getAttribute("user_id");

        List<Project> myProjects = userProjectService.getAllCreatingByUserProjects(userId);
        List<Project> allProjects = userProjectService.getAllUserProjects(userId);

        request.setAttribute("myProjects", myProjects);
        request.setAttribute("allProjects", allProjects);

        String success = request.getParameter("success");
        String error = request.getParameter("error");

        if (success != null) {
            request.setAttribute("successMessage", "Проект успешно создан!");
        }
        if (error != null) {
            request.setAttribute("errorMessage", "Ошибка при создании проекта");
        }

        request.getRequestDispatcher("/jsp/projects.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();

        int userId = (Integer) session.getAttribute("user_id");
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            createProject(request, response, userId);
        }
    }

    private void createProject(HttpServletRequest request, HttpServletResponse response, int userId)
            throws IOException {
        String name = request.getParameter("name");
        String description = request.getParameter("description");

        boolean success = projectService.addProject(name, description, userId);
        if (success) {
            response.sendRedirect(request.getContextPath() + "/homepage/projects?action=my&success=created");
        } else {
            response.sendRedirect(request.getContextPath() + "/homepage/projects?action=create&error=create_failed");
        }
    }
}
