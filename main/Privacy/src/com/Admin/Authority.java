package com.Admin;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class Admin
 */
@WebServlet("/Authority")
public class Authority extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Authority() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String id=request.getParameter("aname");
		String password=request.getParameter("password");
		
		if(id.equalsIgnoreCase("RegistryAuthority")&&password.equalsIgnoreCase("RegistryAuthority"))
		{
			
			response.sendRedirect("NetworkAuthority.jsp");
		}else
		{
			//response.sendRedirect("index.html");
		}
	}

}
