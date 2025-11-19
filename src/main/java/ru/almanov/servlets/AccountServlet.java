package ru.almanov.servlets;

import ru.almanov.models.User;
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
import java.sql.SQLException;

@WebServlet("/homepage/account")
public class AccountServlet extends HttpServlet {
    private UserService userService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        ServletContext servletContext = config.getServletContext();
        userService = (UserService)servletContext.getAttribute("userService");
    }
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/jsp/account.jsp").forward(request, response);
    }

    @Override
    public void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession();
        String action = request.getParameter("action");
        int userId = (Integer) session.getAttribute("user_id");

        System.out.println("DEBUG: Action: " + action + ", UserId: " + userId);

        try {
            if ("updateProfile".equals(action)) {
                updateUserProfile(request, response, userId, session);
                return;
            } else if ("changePassword".equals(action)) {
                changeUserPassword(request, response, userId);
                return;
            }
        } catch (SQLException e) {
            e.printStackTrace();
            request.setAttribute("error", "database");
        }

        request.getRequestDispatcher("/jsp/account.jsp").forward(request, response);
    }

    private void updateUserProfile(HttpServletRequest request, HttpServletResponse response,
                                   int userId, HttpSession session) throws SQLException, IOException, ServletException {
        String firstName = request.getParameter("firstName");
        String lastName = request.getParameter("lastName");

        boolean success = userService.updateUserProfile(userId, firstName, lastName);

        if (success) {
            session.setAttribute("user_name", firstName);
            session.setAttribute("user_lastName", lastName);
            request.setAttribute("success", "profile");
        } else {
            request.setAttribute("error", "profile");
        }

        request.getRequestDispatcher("/jsp/account.jsp").forward(request, response);
    }

    private void changeUserPassword(HttpServletRequest request, HttpServletResponse response,
                                    int userId) throws SQLException, IOException, ServletException {
        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");
        String confirmPassword = request.getParameter("confirmPassword");

        if (!newPassword.equals(confirmPassword)) {
            request.setAttribute("error", "password_mismatch");
            request.getRequestDispatcher("/jsp/account.jsp").forward(request, response);
            return;
        }

        User user = userService.getUserById(userId).orElse(null);

        if (user == null) {
            request.setAttribute("error", "user_not_found");
            request.getRequestDispatcher("/jsp/account.jsp").forward(request, response);
            return;
        }

        if (!user.getPassword().equals(currentPassword)) {
            request.setAttribute("error", "current_password");
            request.getRequestDispatcher("/jsp/account.jsp").forward(request, response);
            return;
        }

        boolean success = userService.updateUserPassword(userId, newPassword);

        if (success) {
            request.setAttribute("success", "password");
        } else {
            request.setAttribute("error", "password");
        }

        request.getRequestDispatcher("/jsp/account.jsp").forward(request, response);
    }

}