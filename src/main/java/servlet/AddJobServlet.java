
package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import java.sql.Connection;
import java.sql.PreparedStatement;

import util.DbConnection;

public class AddJobServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("adminLoggedIn") == null) {
            response.sendRedirect("adminLogin.jsp");
            return;
        }

        String title = request.getParameter("title");
        String company = request.getParameter("company");
        String location = request.getParameter("location");
        String jobType = request.getParameter("jobType");
        String experience = request.getParameter("experience");
        String salary = request.getParameter("salary");
        String description = request.getParameter("description");
        String requirements = request.getParameter("requirements");

        String sql = "INSERT INTO jobs "
                + "(title, company, location, job_type, experience, salary, description, requirements) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DbConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, title);
            ps.setString(2, company);
            ps.setString(3, location);
            ps.setString(4, jobType);
            ps.setString(5, experience);
            ps.setString(6, salary);
            ps.setString(7, description);
            ps.setString(8, requirements);

            int result = ps.executeUpdate();

            if (result > 0) {
                response.sendRedirect("adminJobs?status=added");
            } else {
                response.sendRedirect("addJob.jsp?error=failed");
            }

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("addJob.jsp?error=failed");
        }
    }
}
