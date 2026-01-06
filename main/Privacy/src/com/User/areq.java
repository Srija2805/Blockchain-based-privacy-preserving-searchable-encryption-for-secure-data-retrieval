package com.User;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Bean.attackbean;
import com.Implementations.Implementation;
import com.Interfaces.UserInterface;

/**
 * Servlet implementation class areq
 */
public class areq extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public areq() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		String fname=request.getParameter("fname");
		String UserId=request.getParameter("UserId");
		System.out.println(fname+"  "+UserId);
		
		attackbean ab=new attackbean();
		ab.setFilename(fname);
		ab.setUserid(UserId);
		
		UserInterface ui=new Implementation();
		int result=ui.areq(ab);
		
		if(result==1)
		{
			response.sendRedirect("attackfiles.jsp?msg=request sent");
			
		}else
		{
			response.sendRedirect("error.jsp");
		}
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

}
