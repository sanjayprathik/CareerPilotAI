
package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.JobDAO;

public class DeleteJobServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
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

            boolean deleted = dao.deleteJob(id);

            if (deleted) {
                response.sendRedirect("adminJobs?status=deleted");
            } else {
                response.sendRedirect("adminJobs?error=deletefailed");
            }

        } catch (NumberFormatException e) {

            response.sendRedirect("adminJobs?error=invalid");

        }
    }
}
