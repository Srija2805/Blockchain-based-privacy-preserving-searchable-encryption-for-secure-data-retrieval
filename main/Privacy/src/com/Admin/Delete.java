package com.Admin;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.Bean.DeleteBean;
import com.Implementations.Implementation;
import com.Interfaces.UserInterface;

/**
 * Servlet implementation class Delete
 */
@WebServlet("/Delete")
public class Delete extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public Delete() {
        super();
        // TODO Auto-generated constructor stub
    }

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		String searchkey=request.getParameter("searchkey");
		String filename=request.getParameter("filename");
		String size=request.getParameter("size");
		
		DeleteBean db=new DeleteBean();
		db.setSearchkey(searchkey);
		db.setFilename(filename);
		db.setSize(size);
		
		UserInterface ui=new Implementation();
		int i=ui.delete(db);
		
		if(i==1)
		{
			response.sendRedirect("file1.jsp");
		}
	}

}
