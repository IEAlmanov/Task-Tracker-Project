package ru.almanov.servlets;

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

@WebServlet("/login")
public class LoginServlet extends HttpServlet {
    UserService userService;
    @Override
    public void init(ServletConfig config) throws ServletException {
        ServletContext servletContext = config.getServletContext();
        userService = (UserService)servletContext.getAttribute("userService");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/jsp/login.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String login = request.getParameter("login");
        String password = request.getParameter("password");

        if (!userService.isUserPresent(login)) {
            HttpSession session = request.getSession();
            session.setAttribute("errorMessage", "Пользователя с таким логином не существует. Зарегистрируйтесь!");
            request.getRequestDispatcher("/jsp/register.jsp").forward(request, response);
        } else if (userService.loginUser(login, password)) {
            HttpSession session = request.getSession();
            session.setAttribute("user", userService.getUserByLogin(login).get());
            session.setAttribute("user_id", userService.getIdByLogin(login));
            session.setAttribute("user_login", login);
            session.setAttribute("user_name", userService.getUserNameByLogin(login));
            session.setAttribute("user_lastName", userService.getLastNameByLogin(login));
            response.sendRedirect(request.getContextPath() + "/homepage");
        } else{
            HttpSession session = request.getSession();
            session.setAttribute("errorMessage", "Неверный пароль");
            request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
        }
    }
}
