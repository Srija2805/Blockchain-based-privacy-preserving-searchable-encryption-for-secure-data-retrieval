package com.Upload;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.ObjectInputStream;
import java.io.ObjectOutputStream;
import java.io.PrintWriter;
import java.util.ArrayList;
import java.util.Date;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.Map;
import java.util.Random;
import java.util.Set;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.Bean.Filebean;
import com.Implementations.Implementation;
import com.Interfaces.UserInterface;

import com.oreilly.servlet.MultipartRequest;
import com.oreilly.servlet.multipart.FilePart;
import com.oreilly.servlet.multipart.MultipartParser;
import com.oreilly.servlet.multipart.ParamPart;
import com.oreilly.servlet.multipart.Part;

import encryption.Publickey;
import encryption.security;

/**
 * Servlet implementation class UploadFile
 */
@WebServlet("/UploadFile2")
public class UploadFile2 extends HttpServlet {
	private static final long serialVersionUID = 1L;
	private String key;

	/**
	 * @see HttpServlet#HttpServlet()
	 */
	public UploadFile2() {
		super();
		// TODO Auto-generated constructor stub
	}

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doGet(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse
	 *      response)
	 */
	protected void doPost(HttpServletRequest request,
			HttpServletResponse response) throws ServletException, IOException {
		// .TODO Auto-generated method stub
		
		
		MultipartParser mp = new MultipartParser(request, 99999999);
		Part part = null;
		FilePart filePart = null;
		ParamPart paramPart = null;
		String filename = null;
		String type = null;
		String path = null;
		String key=null;
		String username = null;
		double fileSize = 0;
		
		String searchkey=request.getParameter("keyword");
		
		HttpSession session=request.getSession();
		username=(String) session.getAttribute("username");
		
		ArrayList<String> paramValues = new ArrayList<String>();
		String fileToupload = getServletContext().getRealPath("/");
		String fileTouploads = getServletContext().getRealPath("/");
		System.out.println(fileTouploads+"file to uploads ");
		Filebean upload = new Filebean();

		System.out.println(fileToupload);
		fileToupload = fileToupload.substring(0, fileToupload.indexOf("."))
				+ "Privacy\\WebContent\\CloudServer\\";
		/*String metadatafile=fileTouploads.substring(0, fileTouploads.indexOf("."))+"Cloud\\WebContent\\CloudDataBase\\metadata\\";*/
		/*System.out.println(metadatafile);*/
		while ((part = mp.readNextPart()) != null) {
			if (part.isFile()) {
				filePart = (FilePart) part;
				fileToupload = fileToupload + filePart.getFileName();
				
				filename = filePart.getFileName();
				/*metadatafile=metadatafile+filename;*/
			
				File uploadedFile = new File(fileToupload);
				/*File  metaupload=new File(metadatafile);	*/
				
				System.out.println("filename="+filename);
				type = filePart.getContentType();
				fileSize = filePart.writeTo(uploadedFile);
				
				FileInputStream fis=new FileInputStream(uploadedFile);
				upload.setUploadcontent(fis);
//		filePart.writeTo(metaupload);
			
				path = fileToupload;
	
				
				
				System.out.println(" fileSize = " + fileSize);
			} else if (part.isParam()) {
				paramPart = (ParamPart) part;
				String tagName = paramPart.getName();
				System.out.println("tagName = " + tagName);
				String tagValue = paramPart.getStringValue();
				System.out.println("tagValue = " + tagValue);
				
				paramValues.add(tagValue);
			key=tagValue;
			
			System.out.println("key="+key);
			}
		}
		System.out.println(paramValues);
		
		
		int status = 0;
		

		
		upload.setFilename(filename);
		upload.setType(type);
		upload.setSize(fileSize + "");
		upload.setPath(path);
		FileInputStream fis= new FileInputStream(path);
		upload.setUploadcontent(fis);
		System.out.println("path="+path);
		Iterator it=paramValues.iterator();
		String arr[] = new String[2];
		boolean result;
		int num = 0;
		while(it.hasNext())
		{
			arr[num]=(String) it.next();
		//	System.out.println(it.next());
			num++;
		
			
		}
		
		upload.setKey(arr[0]);
		upload.setUsername(arr[1]);
		System.out.println(upload.getKey()+"=key");
		
		//SqlMethodsInterface I = SqlMethodsImplementation.getImplementation();
		UserInterface I=new Implementation();
		status = I.fileupload2(upload);
		System.out.println(status);
		System.out.println("status  " + status);
		
	   String fullpath=getServletContext().getRealPath("/");
	   int a=fullpath.indexOf('.');
	   String cutpath=fullpath.substring(0, a);
	   String filePath=cutpath+"Privacy\\WebContent\\CloudDataBase\\metadata\\";
		if (status >0)
		{
			 String path1=filePath+key+".txt";
				
			 File file=new File(path1);
				try{
					
				
			  FileOutputStream out = new FileOutputStream(cutpath+"Privacy\\WebContent\\CloudDataBase\\metadata\\"+filename+".txt");
		         ObjectOutputStream oout = new ObjectOutputStream(out);

				/*PrintWriter printWriter=new PrintWriter(file);*/
				security publickey=new security();
				UserInterface u=new Implementation();
				ArrayList list=u.upload(upload);
				Iterator iterator=list.iterator();
				while (iterator.hasNext()) {
					username=iterator.next().toString();
			         oout.writeObject("User Name is "+publickey.encrypt(username)+"\n");
			         filename=iterator.next().toString();
			         oout.writeObject("File Name is "+publickey.encrypt(filename)+"\n");
			        type=iterator.next().toString();
			         oout.writeObject("File Type is "+publickey.encrypt(type)+"\n");
			         oout.writeObject("File Size is "+publickey.encrypt( iterator.next().toString()+"")+"\n");
			         path=iterator.next().toString();
			         oout.writeObject("File Path is "+publickey.encrypt(path+"")+"\n");
			         key=iterator.next().toString();
			         oout.writeObject("Token Name is "+publickey.encrypt(key)+"\n");
			         InputStream i=(InputStream) iterator.next();
			         oout.writeObject("File Content is "+publickey.encrypt(i.toString())+"\n");
				}
		       
		         
				/*printWriter.println("User Name is \t"+username);
				printWriter.println("File Name is \t"+filename);
				printWriter.println("File Type is \t"+type);
				printWriter.println("File Size is \t"+fileSize);
				printWriter.println("File Path is \t"+path);
				printWriter.println("Token Name is \t"+key);
				printWriter.close();*/
			
		         oout.close();
		         /*ObjectInputStream ois =
		                 new ObjectInputStream(new FileInputStream("D:\\Workspace\\siva\\Cloud\\WebContent\\CloudDataBase\\metadata\\meta.txt"));

		         // read and print what we wrote before
		         System.out.println("" + (String) ois.readObject());
		         System.out.println("" + ois.readObject());*/
		         security.main(null);
				}
				
				catch (Exception ex) {
			         ex.printStackTrace();
			      }
		         
			response.sendRedirect("success2.jsp");
		}
		else{
			response.sendRedirect("upload2.jsp");
			}
	}

}
