
package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.JobDAO;
import model.Job;

public class AdminJobsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("adminLoggedIn") == null) {
            response.sendRedirect("adminLogin.jsp");
            return;
        }

        JobDAO dao = new JobDAO();

        List<Job> jobs = dao.getAllJobs();

        request.setAttribute("jobs", jobs);

        request.getRequestDispatcher("AdminJobs.jsp")
               .forward(request, response);
    }
}
