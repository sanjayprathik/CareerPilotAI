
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

public class JobListServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        System.out.println("JOB LIST SERVLET CALLED");

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("loggedInUser") == null) {

            response.sendRedirect("login.jsp");
            return;
        }

       
        String keyword = request.getParameter("keyword");
        String location = request.getParameter("location");
        String jobType = request.getParameter("jobType");
        String experience = request.getParameter("experience");

       
        if (keyword == null) keyword = "";
        if (location == null) location = "";
        if (jobType == null) jobType = "";
        if (experience == null) experience = "";

        JobDAO dao = new JobDAO();

        
        List<Job> jobs = dao.searchJobs(
            keyword, location, jobType, experience
        );

        System.out.println("JOBS COUNT: " + jobs.size());

        request.setAttribute("jobs", jobs);

      
        request.setAttribute("keyword", keyword);
        request.setAttribute("location", location);
        request.setAttribute("jobType", jobType);
        request.setAttribute("experience", experience);

        request.getRequestDispatcher("jobs.jsp")
               .forward(request, response);
    }
}
