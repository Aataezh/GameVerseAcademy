package ma.ac.esi.gameverse.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import ma.ac.esi.gameverse.model.Mod;
import ma.ac.esi.gameverse.service.ModService;
import ma.ac.esi.gameverse.util.UserSession;

import java.io.IOException;
import java.util.List;

/**
 * @author LENOVO
 **/
@WebServlet("/mods")
public class ModController extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException, IOException {

        HttpSession session = request.getSession(false);


//        if (session == null || session.getAttribute("user") == null) {
//
//            response.sendRedirect(request.getContextPath() + "/index.jsp");
//
//            return;
//
//        }
        if(UserSession.verfierSession(request,response)){
            return ;
        }


        ModService modService = new ModService();
        String category = request.getParameter("category");
        List<Mod> mods;
        if (category != null && !category.trim().isEmpty()) {
            mods = modService.getModsByCategory(category);
        } else {
            mods = modService.getAllMods();
        }
        request.setAttribute("mods", mods);
        request.setAttribute("category", category);
        request.getRequestDispatcher("/mods.jsp").forward(request, response);
    }
}
