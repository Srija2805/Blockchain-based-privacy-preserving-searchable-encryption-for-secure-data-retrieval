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

String search=request.getParameter("search");

HttpSession session1=request.getSession(false);  
String name=(String)session.getAttribute("uname"); 
String uid=(String)session.getAttribute("uid");

HttpSession session2=request.getSession();  
session.setAttribute("uid",uid);  
session.setAttribute("uname",name);
session.setAttribute("search",search);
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
<!-- <img src="images/tc11.png" alt="" /> --><br/><br/><br/>

 <h4>  <a href="adminhome.jsp"><span>Back</span></a> &nbsp;&nbsp;&nbsp;&nbsp;  </h4>
 <center>
      <a href="DataOwner3Home.jsp"><span>Home</span></a> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          <a href="file2.jsp"><span>DataOwner Files</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          <a href="UserProfile3.jsp"><span>UserProfiles</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
           <a href="inboxlogin.jsp">UserRequest</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          <a href="index.html"><span>Logout</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;             
     </center>
    <center><p> <h1><span> Users Details</span></h1> </p></center>

            <table style="width: 80%" border="1" align="center">
            <tr style="color: red" align="center"><td>UserId</td><td>UserName</td><td>Password</td><td>Dob</td><td>Mobile</td><td>Gender</td><td>EmailId</td><td>Address</td></tr>
            				<%
		int total=0;
			
				
			
				//String q="select searchkey,filename,type,size,path from files";
				String q="select * from user where server='DataOwner3'";
				ps=Connections.con().prepareStatement(q);
				resultSet=ps.executeQuery();
				while(resultSet.next())
				{
					
					%>
				<tr>
				<td><%=resultSet.getString(1) %></td>
					<td><%=resultSet.getString(2) %></td>
						<td>********</td>
						<td><%=resultSet.getString(4) %></td>
						<td><%=resultSet.getString(5) %></td>
						<td><%=resultSet.getString(6) %></td>
						<td><%=resultSet.getString(7) %></td>
						<td><%=resultSet.getString(8) %></td>
						
							<%-- <td>
							<form action="Delete?searchkey=<%=resultSet.getString(1) %>&filename=<%=resultSet.getString(2) %>&size=<%=resultSet.getString(4) %>" method="post">
							<input type="submit" value="DELETE"></input>
							</form>
							
							</td> --%>
				</tr>
					<%
			
				}
				
				
				%>
           </table>
               <br/>  <br/> <br/> <br/>
            <h4>   <a href="index.html"><span>Logout</span></a><br/></h4>
</body>
</html>
