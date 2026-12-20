
package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.JobDAO;
import model.Job;

public class UpdateJobServlet extends HttpServlet {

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

            String title = request.getParameter("title");
            String company = request.getParameter("company");
            String location = request.getParameter("location");
            String jobType = request.getParameter("jobType");
            String experience = request.getParameter("experience");
            String salary = request.getParameter("salary");
            String description = request.getParameter("description");
            String requirements = request.getParameter("requirements");

            Job job = new Job();

            job.setId(id);
            job.setTitle(title);
            job.setCompany(company);
            job.setLocation(location);
            job.setJobType(jobType);
            job.setExperience(experience);
            job.setSalary(salary);
            job.setDescription(description);
            job.setRequirements(requirements);

            JobDAO dao = new JobDAO();

            boolean updated = dao.updateJob(job);

            if (updated) {
                response.sendRedirect("adminJobs?status=updated");
            } else {
                response.sendRedirect("adminJobs?error=updatefailed");
            }

        } catch (NumberFormatException e) {

            response.sendRedirect("adminJobs?error=invalid");

        }
    }
}
