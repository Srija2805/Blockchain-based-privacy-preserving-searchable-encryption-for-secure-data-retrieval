package com.User;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Bean.UserBean;
import com.Implementations.Implementation;
import com.Interfaces.UserInterface;

/**
 * Servlet implementation class Logout
 */
@WebServlet("/Logout")
public class Logout extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Logout() {
        super();
        // TODO Auto-generated constructor stub
    }


	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		HttpSession session=request.getSession(false);  
		String name=(String)session.getAttribute("uname"); 
		String uid=(String)session.getAttribute("uid");
		
		UserBean bean=new UserBean();
		bean.setId(uid);
		
		UserInterface ui=new Implementation();
		int result=ui.logout(bean);
		
		
         response.sendRedirect("index.html");
		

	}

}
