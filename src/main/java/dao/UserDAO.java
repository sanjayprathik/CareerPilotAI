package dao;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import model.User;
import util.DbConnection;

public class UserDAO {

	public boolean registeruser(User user) {

	    boolean status = false;

	    String sql = "INSERT INTO users "
	            + "(name,email,password,qualification,skills) "
	            + "VALUES(?,?,?,?,?)";

	    try (Connection con = DbConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        String hashedPassword =
	                util.PasswordUtil.hashPassword(user.getPassword());

	        ps.setString(1, user.getName());
	        ps.setString(2, user.getEmail());
	        ps.setString(3, hashedPassword);
	        ps.setString(4, user.getQualification());
	        ps.setString(5, user.getSkills());

	        int rows = ps.executeUpdate();

	        if (rows > 0) {
	            status = true;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return status;
	}
	
	
	
	
		
	public User loginuser(String email, String password) {

	    User user = null;

	    String sql = "SELECT * FROM users WHERE email = ?";

	    try (Connection con = DbConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setString(1, email);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {

	            String storedPassword = rs.getString("password");

	            if (util.PasswordUtil.checkPassword(password, storedPassword)) {

	                user = new User();

	                user.setId(rs.getInt("id"));
	                user.setName(rs.getString("name"));
	                user.setEmail(rs.getString("email"));
	                user.setQualification(rs.getString("qualification"));
	                user.setSkills(rs.getString("skills"));
	                user.setResume(rs.getString("resume"));

	                System.out.println("LOGIN SUCCESSFULLY");
	            }
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return user;
	}
	
	
	
	
	
	public boolean updateProfile(User user) {
		boolean status=false;
		
		String sql="UPDATE users SET name=?,email=?,qualification=?,skills=? WHERE id=?";
		
		try {
			Connection con=DbConnection.getConnection();
			PreparedStatement ps=con.prepareStatement(sql);
			
			ps.setString(1,user.getName());
			ps.setString(2,user.getEmail());
			ps.setString(3,user.getQualification());
			ps.setString(4,user.getSkills());
			ps.setInt(5,user.getId());
			
			int rows=ps.executeUpdate();
			
			if(rows>0) {
				status=true;
			}
			
			
		}catch(Exception e) {
			e.printStackTrace();
			System.out.println("UPDATION FAILED");
		}
		return status;
	}
	
	
	
	public boolean UpdateResume(int userid,String resumeName) {
		
		boolean status=false;
		
		String sql="UPDATE users SET resume=? WHERE id=?";
		
		try {
			Connection con=DbConnection.getConnection();
			PreparedStatement ps=con.prepareStatement(sql);
			ps.setString(1,resumeName);
			ps.setInt(2,userid);
			
			int rows=ps.executeUpdate();
			
			if(rows>0) {
				status=true; 
			}
			
		}catch(Exception e) {
			e.printStackTrace();
		}
		
		return status;
		
	}
	
	
	public List<User> getAllUsers() {

	    List<User> users = new ArrayList<>();

	    String sql = "SELECT id, name, email, qualification, skills, resume FROM users";

	    try (Connection con = DbConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {

	            User user = new User();

	            user.setId(rs.getInt("id"));
	            user.setName(rs.getString("name"));
	            user.setEmail(rs.getString("email"));
	            user.setQualification(rs.getString("qualification"));
	            user.setSkills(rs.getString("skills"));
	            user.setResume(rs.getString("resume"));

	            users.add(user);
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return users;
	}
	
	
	
	public boolean updateSkills(int userId, String skills) {

	    boolean status = false;

	    String sql = "UPDATE users SET skills = ? WHERE id = ?";

	    try (Connection con = DbConnection.getConnection();
	         PreparedStatement ps = con.prepareStatement(sql)) {

	        ps.setString(1, skills);
	        ps.setInt(2, userId);

	        int rows = ps.executeUpdate();

	        if (rows > 0) {
	            status = true;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }

	    return status;
	}

}
