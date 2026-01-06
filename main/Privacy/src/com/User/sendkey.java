package com.User;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Bean.KeyBean;
import com.Implementations.Implementation;
import com.Interfaces.UserInterface;

/**
 * Servlet implementation class sendkey
 */
public class sendkey extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public sendkey() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String fileName=request.getParameter("fname");
		String UserId=request.getParameter("UserId");
		System.out.println("fle Name "+fileName);
		System.out.println("user Id "+UserId);
		
		
		
		KeyBean kb=new KeyBean();
		kb.setFname(fileName);
		kb.setUid(UserId);
		UserInterface ui=new Implementation();
		String key=ui.traitor(kb);
		
		
		kb.setKey(key);
		System.out.println(" key is ------->"+key);
		
		int result=ui.skey(kb);
		
		if(result==1)
		{
			response.sendRedirect("external.jsp");
			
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
