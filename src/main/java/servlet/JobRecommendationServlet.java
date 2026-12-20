package servlet;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.JobRecommendationDAO;
import model.Job;
import model.User;

public class JobRecommendationServlet extends HttpServlet {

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

        JobRecommendationDAO dao = new JobRecommendationDAO();

        List<Job> recommendedJobs =
                dao.getRecommendedJobs(user.getId());

        request.setAttribute("recommendedJobs", recommendedJobs);

        request.getRequestDispatcher("recommendedJobs.jsp")
               .forward(request, response);
    }
}