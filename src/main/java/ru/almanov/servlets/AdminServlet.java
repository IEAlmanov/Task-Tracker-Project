package ru.almanov.servlets;

import ru.almanov.models.User;
import ru.almanov.service.interfaces.AdminService;
import ru.almanov.service.interfaces.UserService;

import javax.servlet.ServletConfig;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/homepage/admin")
public class AdminServlet extends HttpServlet {
    private AdminService adminService;
    private UserService userService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        ServletContext servletContext = config.getServletContext();
        adminService = (AdminService) servletContext.getAttribute("adminService");
        userService = (UserService) servletContext.getAttribute("userService");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        int usersCount = adminService.countOfUsers();
        int projectsCount = adminService.countOfProjects();
        int tasksCount = adminService.countOfTasks();
        List<User> allUsers = adminService.getAllUsers();

        request.setAttribute("usersCount", usersCount);
        request.setAttribute("projectsCount", projectsCount);
        request.setAttribute("tasksCount", tasksCount);
        request.setAttribute("allUsers", allUsers);

        request.getRequestDispatcher("/jsp/admin.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = request.getParameter("action");

        if ("create".equals(action)) {
            createUser(request, response);
        } else if ("delete".equals(action)) {
            deleteUser(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/homepage/admin");
        }
    }

    private void createUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String login = request.getParameter("login");
            String password = request.getParameter("password");
            String firstName = request.getParameter("firstName");
            String lastName = request.getParameter("lastName");


            userService.registerUser(login, password, firstName, lastName);

            request.setAttribute("successMessage", "Пользователь '" + login + "' успешно создан");

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Ошибка при создании пользователя: " + e.getMessage());
        }

        doGet(request, response);
    }

    private void deleteUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            String userLogin = request.getParameter("userLogin");

            User userToDelete = userService.getUserByLogin(userLogin).get();

            if (userToDelete == null) {
                request.setAttribute("errorMessage", "Пользователь не найден");
                doGet(request, response);
                return;
            }

            if ("ADMIN".equals(userToDelete.getRole())) {
                long adminCount = adminService.getAllUsers().stream()
                        .filter(user -> "ADMIN".equals(user.getRole()))
                        .count();
                if (adminCount <= 1) {
                    request.setAttribute("errorMessage", "Нельзя удалить последнего администратора");
                    doGet(request, response);
                    return;
                }
            }

            userService.deleteUser(userToDelete.getLogin());

            request.setAttribute("successMessage", "Пользователь '" + userLogin + "' успешно удален");

        } catch (Exception e) {
            request.setAttribute("errorMessage", "Ошибка при удалении пользователя: " + e.getMessage());
        }

        doGet(request, response);
    }
}