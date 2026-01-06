package com.Download;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import javax.swing.JOptionPane;
import javax.swing.JPanel;

import com.Bean.Filebean;
import com.Implementations.Implementation;
import com.Interfaces.UserInterface;

/**
 * Servlet implementation class Key
 */
@WebServlet("/Key2")
public class Key2 extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Key2() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String filename=request.getParameter("filename");
		System.out.println("File name is dsdgdf"+ filename);
		String uid=request.getParameter("uid");
		System.out.println("u id djoihsdFK"+ uid);
		Filebean fb=new Filebean();
		fb.setFilename(filename);
		fb.setUsername(uid);
		
		UserInterface ui=new Implementation();
		int result=ui.sendkey(fb);
		System.out.println("jkkjgvjlb---- "+result);
		
		HttpSession session1=request.getSession(false);  
		String name=(String)session1.getAttribute("name"); 
		String id=(String)session1.getAttribute("uid");
		String search=(String)session1.getAttribute("search");
		
		HttpSession session2=request.getSession();  
		session2.setAttribute("uid",uid);  
		session2.setAttribute("uname",name);
		
		if(result==1)
		{
			PrintWriter out = response.getWriter();  
			response.setContentType("text/html");  
			//out.println("<script type=\"text/javascript\">");  
			//out.println("alert('Security key sent to your inbox.');");  
			//out.println("</script>");
		//	RequestDispatcher re=request.getRequestDispatcher("search.jsp?search="+search);
			JPanel panel=new JPanel();
			JOptionPane.showInputDialog(panel, "key sent", "Find key in your inbox");
			response.sendRedirect("search.jsp?search="+search);

		}
	}

}
