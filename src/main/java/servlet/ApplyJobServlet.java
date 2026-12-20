package servlet;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.ApplicationDAO;
import model.User;

public class ApplyJobServlet extends HttpServlet {

	protected void doPost(HttpServletRequest request,HttpServletResponse response) throws ServletException,IOException{
		
		HttpSession session=request.getSession(false);
		
		if(session==null|| session.getAttribute("loggedInUser") == null) {
			response.sendRedirect("login.jsp");
			return;
		}
		
		User user=(User)session.getAttribute("loggedInUser");
		
		int userid=user.getId();
		int jobId=Integer.parseInt(request.getParameter("jobId"));
		
		ApplicationDAO dao=new ApplicationDAO();
		boolean status=dao.applyJob(userid,jobId);
		
		if(status) {
			response.sendRedirect("jobs?status=applied");
		}
		else {
			response.sendRedirect("jobs?status=error");
		}
		
		
		
	}

}
