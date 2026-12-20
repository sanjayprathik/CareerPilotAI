package servlet;
import model.User;
import dao.UserDAO;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class RegisterServlet extends HttpServlet {
	
	@Override
	protected void doPost(HttpServletRequest request,
	                      HttpServletResponse response)
	        throws ServletException, IOException {
		
		String name=request.getParameter("name");
		String email=request.getParameter("email");
		String password=request.getParameter("password");
		String qualification=request.getParameter("qualification");
		String skills=request.getParameter("skills");
		
		User user=new User();
		
		user.setName(name);
		user.setEmail(email);
		user.setPassword(password);
		user.setQualification(qualification);
		user.setSkills(skills);
		
		UserDAO dao=new UserDAO();
		boolean status=dao.registeruser(user);
		
		response.setContentType("text/html");
		
		if(status) {
			response.sendRedirect("success.jsp");
		}else {
			response.getWriter().println("<h2><center>REGISTRATION FAILED !!</center></h2>");
		}	

	}
	
	
	
	
	
	
	
}
	