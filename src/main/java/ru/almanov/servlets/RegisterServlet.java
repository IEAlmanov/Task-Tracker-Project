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


@WebServlet("/registration")
public class RegisterServlet extends HttpServlet {
    private UserService userService;

    @Override
    public void init(ServletConfig config) throws ServletException {
        ServletContext servletContext = config.getServletContext();
        userService = (UserService)servletContext.getAttribute("userService");
    }
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/jsp/register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String login = request.getParameter("login");
        String password = request.getParameter("password");
        String name = request.getParameter("name");
        String lastName = request.getParameter("lastName");

        if (userService.registerUser(login, password, name, lastName)) {
            HttpSession session = request.getSession();
            session.setAttribute("user_role",userService.getUserByLogin(login).get());
            session.setAttribute("user_id", userService.getIdByLogin(login));
            session.setAttribute("user_login", login);
            session.setAttribute("user_name", name);
            session.setAttribute("user_lastName", lastName);
            response.sendRedirect(request.getContextPath() + "/homepage");
        } else {
            HttpSession session = request.getSession();
            session.setAttribute("errorMessage", "Аккаунт с таким логином уже существует. Залогиньтесь");


            request.getRequestDispatcher("/jsp/login.jsp").forward(request, response);
        }
    }
}
