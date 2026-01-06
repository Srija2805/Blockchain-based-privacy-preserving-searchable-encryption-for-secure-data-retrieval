package com.User;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.ResultSet;
import java.sql.Statement;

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
 * Servlet implementation class Login
 */
@WebServlet("/Login")
public class Login extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Login() {
        super();
        // TODO Auto-generated constructor stub
    }
	

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	// TODO Auto-generated method stub
    
		
		String id=request.getParameter("id");
		String password=request.getParameter("password");
		String activate=request.getParameter("activate");
		String server=request.getParameter("server");
		System.out.println("server............."+server);
		
		System.out.println("UserLogin");
		UserBean bean=new UserBean();
		
		bean.setId(id);
		bean.setPassword(password);
		bean.setServer(server);
			
		UserInterface ui=new Implementation();
		String result=ui.login(bean);
	
		HttpSession session1=request.getSession();  
		session1.setAttribute("uid",id);  
		session1.setAttribute("uname",result); 
		session1.setAttribute("server", server);
		System.out.println("serverside..........="+server);
		
		if(result!=null)
		{
			response.sendRedirect("welcome.jsp?uid="+id+"&name="+result+"server="+server);
		}
		else
		{
			response.sendRedirect("deactivate.jsp");
		}		
		  
    }
		

	}


