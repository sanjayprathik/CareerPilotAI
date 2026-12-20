
package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.AdminDAO;

public class AdminDashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("adminLoggedIn") == null) {

            response.sendRedirect("adminLogin.jsp");
            return;
        }

        AdminDAO dao = new AdminDAO();

        int totalJobs = dao.getTotalJobs();
        int totalApplications = dao.getTotalApplications();
        int totalUsers = dao.getTotalUsers();

        // Send values to JSP
        request.setAttribute("totalJobs", totalJobs);
        request.setAttribute("totalApplications", totalApplications);
        request.setAttribute("totalUsers", totalUsers);

        request.getRequestDispatcher("adminDashboard.jsp")
               .forward(request, response);
    }
}
