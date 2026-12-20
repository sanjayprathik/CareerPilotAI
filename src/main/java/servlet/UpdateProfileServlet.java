package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.UserDAO;
import model.User;

public class UpdateProfileServlet extends HttpServlet {
	protected void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException,IOException {
		
		HttpSession session=request.getSession(false);
		
		if(session==null || session.getAttribute("loggedInUser")==null) {
			response.sendRedirect("login.jsp");
			return;
		}
		
		User user=(User)session.getAttribute("loggedInUser");
		
		user.setName(request.getParameter("name"));
		user.setEmail(request.getParameter("email"));
		user.setQualification(request.getParameter("qualification"));
		user.setSkills(request.getParameter("skills"));
		
		UserDAO dao=new UserDAO();
		
		boolean status=dao.updateProfile(user);
		
		if(status) {
			session.setAttribute("loggedInUser",user);
			response.sendRedirect("profile.jsp?success=true");
		}
		else {
			response.sendRedirect("profile.jsp?error=updatefailed");
		}		
	}	
}
