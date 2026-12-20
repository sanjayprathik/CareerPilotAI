
package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.ApplicationDAO;
import model.Job;
import model.User;

public class MyApplicationsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

     
        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

       
        User user = (User) session.getAttribute("loggedInUser");

        int userId = user.getId();

        ApplicationDAO dao = new ApplicationDAO();

        List<Job> jobs = dao.getAppliedJobs(userId);

        request.setAttribute("jobs", jobs);

        request.getRequestDispatcher("myApplications.jsp")
               .forward(request, response);
    }
}
