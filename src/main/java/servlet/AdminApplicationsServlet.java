package servlet;

import java.io.IOException;
import java.util.List;
import java.util.Map;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.ApplicationDAO;

public class AdminApplicationsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

    
        if (session == null ||
            session.getAttribute("adminLoggedIn") == null) {

            response.sendRedirect("adminLogin.jsp");
            return;
        }

        // Fetch all applications
        ApplicationDAO dao = new ApplicationDAO();

        List<Map<String, Object>> applications =
                dao.getAllApplications();

        
        request.setAttribute("applications", applications);

        request.getRequestDispatcher("adminApplications.jsp")
               .forward(request, response);
    }
}