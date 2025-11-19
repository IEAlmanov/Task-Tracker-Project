package ru.almanov.listeners;


import ru.almanov.configs.DBConfig;
import ru.almanov.dao.impl.*;
import ru.almanov.dao.interfaces.*;
import ru.almanov.service.impl.*;
import ru.almanov.service.interfaces.*;

import javax.servlet.ServletContext;
import javax.servlet.ServletContextEvent;
import javax.servlet.ServletContextListener;
import javax.servlet.annotation.WebListener;
import javax.sql.DataSource;
import java.sql.Connection;
import java.util.Properties;

@WebListener
public class ServletInitializerListener implements ServletContextListener {

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        Connection connection = null;
        try {
            Properties properties = new Properties();
            properties.load(Thread.currentThread()
                    .getContextClassLoader()
                    .getResourceAsStream("application.properties"));

            DBConfig dbConfig = new DBConfig(properties);
            DataSource dataSource = dbConfig.getDataSource();

            connection = dataSource.getConnection();
            UserDAO userDAO = new UserDAOImpl(connection);
            UserService userService = new UserServiceImpl(userDAO);

            TaskDAO taskDAO = new TaskDAOImpl(connection);
            TaskService taskService = new TaskServiceImpl(taskDAO);

            ProjectDAO projectDAO = new ProjectDAOImpl(connection);
            ProjectService projectService = new ProjectServiceImpl(projectDAO);

            UserTaskDAO userTaskDAO = new UserTaskDAOImpl(connection, userDAO, taskDAO);
            UserTaskService userTaskService = new UserTaskServiceImpl(userTaskDAO);

            UserProjectDAO userProjectDAO = new UserProjectDAOImpl(connection, userDAO, projectDAO);
            UserProjectService userProjectService = new UserProjectServiceImpl(userProjectDAO);

            WorkJournalDAO workJournalDAO = new WorkJournalDAOImpl(connection);
            WorkJournalService workJournalService = new WorkJournalServiceImpl(workJournalDAO);

            CommentDAO commentDAO = new CommentDAOImpl(connection);
            CommentService commentService = new CommentServiceImpl(commentDAO);

            AdminDAO adminDAO = new AdminDAOImpl(connection);
            AdminService adminService = new AdminServiceImpl(adminDAO);

            ServletContext servletContext = sce.getServletContext();
            servletContext.setAttribute("userService", userService);
            servletContext.setAttribute("taskService", taskService);
            servletContext.setAttribute("projectService", projectService);
            servletContext.setAttribute("userTaskService", userTaskService);
            servletContext.setAttribute("userProjectService", userProjectService);
            servletContext.setAttribute("workJournalService", workJournalService);
            servletContext.setAttribute("commentService", commentService);
            servletContext.setAttribute("adminService", adminService);

        } catch (Exception e) {
            throw new RuntimeException("Application initialization failed", e);
        }
    }
    @Override
    public void contextDestroyed(ServletContextEvent sce) {}
}
