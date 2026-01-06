package com.User;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Bean.DataOwnerBean;
import com.Implementations.Implementation;
import com.Interfaces.UserInterface;

/**
 * Servlet implementation class Register
 */
@WebServlet("/DataOwnerRegister")
public class DataOwnerRegister extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DataOwnerRegister() {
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
		
		DataOwnerBean bean1=new DataOwnerBean();
		
		bean1.setId(id);
		bean1.setName(name);
		bean1.setPassword(password);
		bean1.setInpassword(inpassword);
		bean1.setDob(dob);
		bean1.setMobile(mobile);
		bean1.setGender(gender);
		bean1.setMail(mail);
		bean1.setAddress(address);
		
		UserInterface ui=new Implementation();
		int result=ui.dataownerregister1(bean1);
		
		if(result==1)
		{
			response.sendRedirect("OwnerRegSuccess.jsp");
		}else
		{
			
		}
		
		
		
		
	}

}
