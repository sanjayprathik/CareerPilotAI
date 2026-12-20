
package dao;

import java.util.List;
import java.util.ArrayList;
import java.util.Set;
import java.util.HashSet;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import model.Job;
import util.DbConnection;

public class JobRecommendationDAO {

   
    public List<Job> getAllJobs() {

        List<Job> jobs = new ArrayList<>();

        String sql = "SELECT * FROM jobs";

        try (Connection con = DbConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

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


    // Get logged-in user's skills
    public String getUserSkills(int userId) {

        String skills = null;

        String sql = "SELECT skills FROM users WHERE id = ?";

        try (Connection con = DbConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {
                    skills = rs.getString("skills");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return skills;
    }


   
    public static int calculateMatchPercentage(
            String userSkills,
            String jobRequirements) {

        if (userSkills == null || jobRequirements == null ||
            userSkills.trim().isEmpty() ||
            jobRequirements.trim().isEmpty()) {

            return 0;
        }

        Set<String> userSkillSet = new HashSet<>();

        for (String skill : userSkills.split(",")) {

            userSkillSet.add(skill.trim().toLowerCase());
        }

        Set<String> requiredSkillSet = new HashSet<>();

        for (String skill : jobRequirements.split(",")) {

            if (!skill.trim().isEmpty()) {
                requiredSkillSet.add(skill.trim().toLowerCase());
            }
        }

        if (requiredSkillSet.isEmpty()) {
            return 0;
        }

        int matchedCount = 0;

        for (String required : requiredSkillSet) {

            if (userSkillSet.contains(required)) {
                matchedCount++;
            }
        }

        return (int) Math.round(
            (matchedCount * 100.0) / requiredSkillSet.size()
        );
    }


  
    public List<Job> getRecommendedJobs(int userId) {

        List<Job> recommendedJobs = new ArrayList<>();

        String userSkills = getUserSkills(userId);

        if (userSkills == null || userSkills.trim().isEmpty()) {
            return recommendedJobs;
        }

        List<Job> allJobs = getAllJobs();

        for (Job job : allJobs) {

            int percentage = calculateMatchPercentage(
                userSkills,
                job.getRequirements()
            );

            job.setMatchPercentage(percentage);

            if (percentage > 0) {
                recommendedJobs.add(job);
            }
        }

     
        recommendedJobs.sort(
            (job1, job2) ->
                Integer.compare(
                    job2.getMatchPercentage(),
                    job1.getMatchPercentage()
                )
        );

        return recommendedJobs;
    }
}
