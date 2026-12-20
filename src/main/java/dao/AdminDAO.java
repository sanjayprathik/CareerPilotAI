
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import model.Admin;
import model.Job;
import util.DbConnection;

public class AdminDAO {

    public Admin getAdminByEmail(String email) {

        Admin admin = null;

        String sql = "SELECT * FROM admins WHERE email = ?";

        try (
            Connection con = DbConnection.getConnection();
            PreparedStatement ps = con.prepareStatement(sql)
        ) {

            ps.setString(1, email);

            try (ResultSet rs = ps.executeQuery()) {

                if (rs.next()) {

                    admin = new Admin();

                    admin.setId(rs.getInt("id"));
                    admin.setName(rs.getString("name"));
                    admin.setEmail(rs.getString("email"));
                    admin.setPassword(rs.getString("password"));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return admin;
    }
    

public int getTotalJobs() {

    int count = 0;

    String sql = "SELECT COUNT(*) FROM jobs";

    try (
        Connection con = DbConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery()
    ) {
        if (rs.next()) {
            count = rs.getInt(1);
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return count;
}


public int getTotalApplications() {

    int count = 0;

    String sql = "SELECT COUNT(*) FROM applications";

    try (
        Connection con = DbConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery()
    ) {
        if (rs.next()) {
            count = rs.getInt(1);
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return count;
}


public int getTotalUsers() {

    int count = 0;

    String sql = "SELECT COUNT(*) FROM users";

    try (
        Connection con = DbConnection.getConnection();
        PreparedStatement ps = con.prepareStatement(sql);
        ResultSet rs = ps.executeQuery()
    ) {
        if (rs.next()) {
            count = rs.getInt(1);
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return count;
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


}
