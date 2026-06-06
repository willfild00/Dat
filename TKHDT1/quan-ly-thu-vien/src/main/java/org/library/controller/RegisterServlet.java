package org.library.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.library.facade.AuthFacade;
import org.library.facade.RegisterResult;

import java.io.IOException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {
    private final AuthFacade authFacade = new AuthFacade();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/view/Auth/Register.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String fullName = req.getParameter("fullName");
        String email = req.getParameter("email");
        String phone = req.getParameter("phone");
        String password = req.getParameter("password");
        String confirmPassword = req.getParameter("confirmPassword");

        RegisterResult result = authFacade.register(fullName, email, phone, password, confirmPassword);

        if (result.isSuccess()) {
            req.setAttribute("success", result.getMessage());
            req.getRequestDispatcher("/view/Auth/Login.jsp").forward(req, resp);
        } else {
            req.setAttribute("error", result.getMessage());
            req.getRequestDispatcher("/view/Auth/Register.jsp").forward(req, resp);
        }
    }
}
