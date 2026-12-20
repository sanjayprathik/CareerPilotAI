package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import model.Job;
import util.DbConnection;

public class ApplicationDAO {

	public boolean applyJob(int userid,int jobId) {
		
		boolean status=false;
		
		String sql="INSERT INTO applications (user_id,job_id) VALUES(?,?)";
		
		try(Connection con=DbConnection.getConnection();
			PreparedStatement ps=con.prepareStatement(sql)	){
			
			ps.setInt(1,userid);
			ps.setInt(2,jobId);
			
			int result=ps.executeUpdate();
			
			if(result>0) {
				status= true;
			}
			
			
			
		}catch(Exception e) {
			e.printStackTrace();
			status= false;
		}
		
		return status;
		
	}
	
	

public List<Job> getAppliedJobs(int userId) {

	    List<Job> jobs = new ArrayList<>();

	    String sql = "SELECT j.*, a.status AS application_status " +
	                 "FROM applications a " +
	                 "JOIN jobs j ON a.job_id = j.id " +
	                 "WHERE a.user_id = ?";

	    try (Connection con = DbConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setInt(1, userId);

	        try (ResultSet rs = ps.executeQuery()) {

	            while (rs.next()) {

	                Job job = new Job();

	                job.setId(rs.getInt("id"));
	                job.setTitle(rs.getString("title"));
	                job.setCompany(rs.getString("company"));
	                job.setLocation(rs.getString("location"));
	                job.setJobType(rs.getString("job_type"));
	                job.setExperience(rs.getString("experience"));
	                job.setSalary(rs.getString("salary"));
	                job.setDescription(rs.getString("description"));
	                job.setRequirements(rs.getString("requirements"));

	                // Application status
	                job.setApplicationStatus(rs.getString("application_status"));

	                jobs.add(job);
	            }
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return jobs;
	}
	
	
	

public List<Map<String, Object>> getAllApplications() {

    List<Map<String, Object>> applications = new ArrayList<>();

    String sql = "SELECT a.id, u.name, u.email, " +
                 "j.title, j.company, a.status, a.applied_at " +
                 "FROM applications a " +
                 "JOIN users u ON a.user_id = u.id " +
                 "JOIN jobs j ON a.job_id = j.id " +
                 "ORDER BY a.applied_at DESC";

    try (Connection con = DbConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {

            Map<String, Object> app = new HashMap<>();

            app.put("id", rs.getInt("id"));
            app.put("name", rs.getString("name"));
            app.put("email", rs.getString("email"));
            app.put("title", rs.getString("title"));
            app.put("company", rs.getString("company"));
            app.put("status", rs.getString("status"));
            app.put("appliedAt", rs.getTimestamp("applied_at"));

            applications.add(app);
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return applications;
}


public boolean updateApplicationStatus(int applicationId, String status) {

    String sql = "UPDATE applications SET status = ? WHERE id = ?";

    try (Connection con = DbConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, status);
        ps.setInt(2, applicationId);

        int result = ps.executeUpdate();

        return result > 0;

    } catch (Exception e) {
        e.printStackTrace();
    }

    return false;
}



}
