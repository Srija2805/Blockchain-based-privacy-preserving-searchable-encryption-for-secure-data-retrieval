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

import com.Bean.DataOwnerBean;
import com.Connections.Connections;
import com.Implementations.Implementation;
import com.Interfaces.UserInterface;

/**
 * Servlet implementation class Login
 */
@WebServlet("/DataOwnerLogin")
public class DataOwnerLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DataOwnerLogin() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		  response.setContentType("text/html;charset=UTF-8");
	        PrintWriter out = response.getWriter();
		String id=request.getParameter("id");
		String password=request.getParameter("password");
		String server=request.getParameter("server");
		System.out.println("UserLogin");
		DataOwnerBean bean1=new DataOwnerBean();
		
		bean1.setId(id);
		bean1.setPassword(password);
		bean1.setServer(server);
		
		UserInterface ui=new Implementation();
		String result=ui.dataownerlogin1(bean1);
		
		HttpSession session1=request.getSession();  
		session1.setAttribute("uid",id);  
		session1.setAttribute("uname",result); 
		session1.setAttribute("password",password);
		session1.setAttribute("server",server);
		
		/*if(result!=null)
		{
			response.sendRedirect("adminhome.jsp?uid="+id+"&name="+result);
		}
		else
		{
			
		}
		
	}*/
		 String n1="DataOwner1";
	        String n2="DataOwner2";
	        String n3="DataOwner3";
	        HttpSession session=request.getSession();
	        try
	        {

	        String name=null;
	        Connection con=Connections.con();
	       // Connection con= Dbconnection.getConn();
	        Statement st = con.createStatement();

	        String sss = "select * from dataowner where id='"+id+"' && password='"+password+"' && server='"+server+"' ";
	        //String sss = "SELECT * FROM dataowner WHERE id = ? AND password = ? AND server = ?";

	        ResultSet rs=st.executeQuery(sss);
	        if(rs.next())
	        {
	        try
	        {
	        Connection con1=Connections.con();
	        //Connections con1= Dbconnection.getConn();
	        Statement st1 = con1.createStatement();
	        String sss1 = "select * from dataowner where id='"+id+"' && password='"+password+"' && server='"+server+"' ";
	       // String sss1 = "SELECT * FROM dataOwner WHERE id = ? AND password = ? AND server = ?";

	        ResultSet rs1=st1.executeQuery(sss1);
	        while(rs1.next())
	        {
	        name=rs1.getString("name");

	        }
	        session.setAttribute("sname",name);

	        if(name.equals(n1))
	        {
	        response.sendRedirect("adminhome.jsp");
	        }
	        else if(name.equals(n2))
	        {
	        response.sendRedirect("DataOwner2Home.jsp");
	        }
	        else if(name.equals(n3))
	        {
	        response.sendRedirect("DataOwner3Home.jsp");
	        }



	        }
	        catch(Exception e2)
	        {
	        out.println(e2.getMessage());
	        }
	        }
	        else
	        {
	        response.sendRedirect("DataOwnerLogin.jsp?message=fail");
	        }
	        }
	        catch(Exception e1)
	        {
	        out.println(e1.getMessage());
	        }
	}

}
