<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<%@ page import="java.util.List" %>
 <%@ page import="java.sql.*" %>
  <%@ page import="com.Connections.*" %>
 <%  PreparedStatement ps = null;
 	ResultSet resultSet= null;
Statement st=null;
PreparedStatement ps1 = null;
	ResultSet resultSet1= null;
Statement st1=null;
String query=null;
String id1=null;

String search=request.getParameter("search");

HttpSession session1=request.getSession(false);  
String name=(String)session.getAttribute("uname"); 
String uid=(String)session.getAttribute("uid");
String password=(String)session.getAttribute("password");

HttpSession session2=request.getSession();  
session.setAttribute("uid",uid);  
session.setAttribute("uname",name);
session.setAttribute("search",search);
session.setAttribute("password",password);
%>
<title>Security</title>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
<!-- <link href="css/style.css" rel="stylesheet" type="text/css" />
<link rel="stylesheet" type="text/css" href="css/coin-slider.css" /> -->
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/droid_sans_400-droid_sans_700.font.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
</head>
<body background="images/bc1.jpg">
<!-- <img src="images/tc11.png" alt="" /> --><br/><br/><br/><br/><br/><br/><br/>
<center>
          <a href="NetworkAuthority.jsp"><span>Home</span></a> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
      <!--     <a href="file.jsp"><span>DataOwner Files</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; -->
          <a href="UserProfile1.jsp"><span>UserProfiles</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
           <a href="traitor.jsp"><span>Traitor Tracing</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          <a href="index.html"><span>Logout</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          
     
     </center>
     <br/>  <br/>
    <center><p> <h1><span> Users Profiles</span></h1> </p></center>

            <table style="width: 80%" border="1" align="center">
            <tr style="color: red", align="center"><td>UserId</td><td>UserName</td><td>Password</td><td>Dob</td><td>Mobile</td><td>Gender</td><td>EmailId</td><td>Address</td><td>Action</td></tr>
            				<%
		int total=0;
			
				
			
				//String q="select searchkey,filename,type,size,path from files";
				String q="select * from user";
				ps=Connections.con().prepareStatement(q);
				resultSet=ps.executeQuery();
				while(resultSet.next())
				{
					session.setAttribute("id", resultSet.getString(1));
					session.setAttribute("pwd", resultSet.getString(3));
					
					%>
				<tr>
				<% id1=resultSet.getString(1); %>
				<td><%=id1%></td>
					<td><%=resultSet.getString(2) %></td>
						<td>********</td>
						<td><%=resultSet.getString(4) %></td>
						<td><%=resultSet.getString(5) %></td>
						<td><%=resultSet.getString(6) %></td>
						<td><%=resultSet.getString(7) %></td>
						<td><%=resultSet.getString(8) %></td>
					
						
						<td><a href="activate.jsp?id1=<%=id1%>"><%=resultSet.getString(10) %></a></td>
							
				</tr>
					<%
			
				}
				
				
				%>
           </table>
               
</body>
</html>
