package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.ApplicationDAO;

public class UpdateApplicationStatusServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        
        if (session == null ||
            session.getAttribute("adminLoggedIn") == null) {

            response.sendRedirect("adminLogin.jsp");
            return;
        }

        try {
            int applicationId =
                Integer.parseInt(request.getParameter("applicationId"));

            String status = request.getParameter("status");

            // Allow only valid statuses
            if (!"Applied".equals(status) &&
                !"Shortlisted".equals(status) &&
                !"Rejected".equals(status)) {

                response.sendRedirect("adminApplications?error=invalid");
                return;
            }

            ApplicationDAO dao = new ApplicationDAO();

            boolean updated =
                dao.updateApplicationStatus(applicationId, status);

            if (updated) {
                response.sendRedirect("adminApplications?status=updated");
            } else {
                response.sendRedirect("adminApplications?error=failed");
            }

        } catch (NumberFormatException e) {
            response.sendRedirect("adminApplications?error=invalid");
        }
    }
}