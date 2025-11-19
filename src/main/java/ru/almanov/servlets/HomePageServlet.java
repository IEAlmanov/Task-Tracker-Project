package ru.almanov.servlets;

import ru.almanov.service.interfaces.UserProjectService;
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

@WebServlet("/homepage")
public class HomePageServlet extends HttpServlet {
    private UserTaskService userTaskService;
    private UserProjectService userProjectService;

    @Override
    public void init(ServletConfig config){
        ServletContext servletContext = config.getServletContext();
        userTaskService = (UserTaskService)servletContext.getAttribute("userTaskService");
        userProjectService = (UserProjectService)servletContext.getAttribute("userProjectService");

    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        session.setAttribute("projectsCount", userProjectService.getCountOfUsersProjects((int)session.getAttribute("user_id")));
        session.setAttribute("tasksCount", userTaskService.getCountOfUsersTasks((int)session.getAttribute("user_id")));
        session.setAttribute("activeTasksCount", userTaskService.activeTaskCount((int)session.getAttribute("user_id")));
        req.getRequestDispatcher("/jsp/homepage.jsp").forward(req, resp);
    }

}
