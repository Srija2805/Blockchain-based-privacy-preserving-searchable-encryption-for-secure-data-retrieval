package com.User;

import java.io.IOException;
import java.util.Random;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Bean.UserBean;
import com.Implementations.Implementation;
import com.Interfaces.UserInterface;

/**
 * Servlet implementation class Register
 */
@WebServlet("/Register")
public class Register extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Register() {
        super();
        // TODO Auto-generated constructor stub
    }

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String id=request.getParameter("id");
		String name=request.getParameter("name");
		String password=request.getParameter("password");
		String inpassword=request.getParameter("inpassword");
		String dob=request.getParameter("dob");
		String mobile=request.getParameter("mobile");
		String gender=request.getParameter("gender");
		String mail=request.getParameter("mail");
		String address=request.getParameter("address");
	
		
		String server=request.getParameter("server");		
		String activate="activate";
		
		 Random generator = new Random();
		 int key=generator.nextInt(10000)+1;
		 System.out.println("hhhhhhhhhhhhhh  "+key);
		
		
		UserBean bean=new UserBean();
		bean.setUserkey(key); 
		bean.setId(id);
		bean.setName(name);
		bean.setPassword(password);
		bean.setInpassword(inpassword);
		bean.setDob(dob);
		bean.setMobile(mobile);
		bean.setGender(gender);
		bean.setMail(mail);
		bean.setAddress(address);
		bean.setServer(server);
		
		UserInterface ui=new Implementation();
		int result=ui.register(bean);
		
		if(result==1)
		{
			response.sendRedirect("UserRegSuccess.jsp");
		}else
		{
			
		}
		
	}

}
