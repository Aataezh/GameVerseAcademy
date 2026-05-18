package ma.ac.esi.gameverse.controller;

/**
 * @author LENOVO
 **/
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import ma.ac.esi.gameverse.service.UserService;

import java.io.IOException;

@WebServlet("/LoginController")
public class LoginController extends HttpServlet {

    private UserService service = new UserService();

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String login = request.getParameter("login");
        String password = request.getParameter("password");

        boolean isValid = service.authenticate(login, password);

        if(isValid){
            HttpSession session = request.getSession();
            session.setAttribute("user", login);
            response.sendRedirect("mods");
        }else{
            response.sendRedirect("error.html");
        }
    }
}