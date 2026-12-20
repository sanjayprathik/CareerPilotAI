
package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.JobDAO;
import model.Job;

public class EditJobServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("adminLoggedIn") == null) {
            response.sendRedirect("adminLogin.jsp");
            return;
        }

        try {

            int id = Integer.parseInt(request.getParameter("id"));

            JobDAO dao = new JobDAO();

            Job job = dao.getJobById(id);

            if (job == null) {
                response.sendRedirect("adminJobs?error=notfound");
                return;
            }

            request.setAttribute("job", job);

            request.getRequestDispatcher("editJob.jsp")
                   .forward(request, response);

        } catch (NumberFormatException e) {

            response.sendRedirect("adminJobs?error=invalid");

        }
    }
}
