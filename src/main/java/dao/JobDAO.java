package dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.Job;
import util.DbConnection;

public class JobDAO {

	public List<Job> getAllJobs() {

	    List<Job> jobs = new ArrayList<>();

	    String sql = "SELECT * FROM jobs ORDER BY created_at DESC";

	    try (
	        Connection con = DbConnection.getConnection();
	        PreparedStatement ps = con.prepareStatement(sql);
	        ResultSet rs = ps.executeQuery()
	    ) {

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

	            jobs.add(job);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    System.out.println("JOBS COUNT: " + jobs.size());

	    return jobs;
	}
	
	

public Job getJobById(int id) {

    Job job = null;

    String sql = "SELECT * FROM jobs WHERE id = ?";

    try (Connection con = DbConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, id);

        try (ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {

                job = new Job();

                job.setId(rs.getInt("id"));
                job.setTitle(rs.getString("title"));
                job.setCompany(rs.getString("company"));
                job.setLocation(rs.getString("location"));
                job.setJobType(rs.getString("job_type"));
                job.setExperience(rs.getString("experience"));
                job.setSalary(rs.getString("salary"));
                job.setDescription(rs.getString("description"));
                job.setRequirements(rs.getString("requirements"));
            }
        }

    } catch (Exception e) {
        e.printStackTrace();
    }

    return job;
}


public boolean updateJob(Job job) {

    String sql = "UPDATE jobs SET title=?, company=?, location=?, "
            + "job_type=?, experience=?, salary=?, description=?, "
            + "requirements=? WHERE id=?";

    try (Connection con = DbConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, job.getTitle());
        ps.setString(2, job.getCompany());
        ps.setString(3, job.getLocation());
        ps.setString(4, job.getJobType());
        ps.setString(5, job.getExperience());
        ps.setString(6, job.getSalary());
        ps.setString(7, job.getDescription());
        ps.setString(8, job.getRequirements());
        ps.setInt(9, job.getId());

        int result = ps.executeUpdate();

        return result > 0;

    } catch (Exception e) {
        e.printStackTrace();
    }

    return false;
}



public boolean deleteJob(int id) {

    String sql = "DELETE FROM jobs WHERE id = ?";

    try (Connection con = DbConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, id);

        int result = ps.executeUpdate();

        return result > 0;

    } catch (Exception e) {
        e.printStackTrace();
    }

    return false;
}



public List<Job> searchJobs(String keyword, String location,
        String jobType, String experience) {

List<Job> jobs = new ArrayList<>();

String sql = "SELECT * FROM jobs WHERE " +
"(title LIKE ? OR company LIKE ?) " +
"AND location LIKE ? " +
"AND job_type LIKE ? " +
"AND experience LIKE ?";

try (Connection con = DbConnection.getConnection();
PreparedStatement ps = con.prepareStatement(sql)) {

ps.setString(1, "%" + keyword + "%");
ps.setString(2, "%" + keyword + "%");
ps.setString(3, "%" + location + "%");
ps.setString(4, "%" + jobType + "%");
ps.setString(5, "%" + experience + "%");

ResultSet rs = ps.executeQuery();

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

jobs.add(job);
}

} catch (Exception e) {
e.printStackTrace();
}

return jobs;
}


}
