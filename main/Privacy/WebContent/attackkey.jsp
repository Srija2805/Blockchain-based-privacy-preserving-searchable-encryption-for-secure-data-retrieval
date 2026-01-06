<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<%@ page import="java.util.List" %>
 <%@ page import="java.sql.*" %>
  <%@ page import="com.Connections.*" %>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">

<title>Insert title here</title>
</head>
<body background="images/bc1.jpg">
<br/><br/><br/><br/><br/><br/><br/>


<center>
 <%  
 
 PreparedStatement ps = null;
 ResultSet resultSet= null;
Statement st=null;
PreparedStatement ps1 = null;
ResultSet resultSet1= null;
Statement st1=null;
String query=null;


%>
<br/><br/>

     <table style="width: 40%" border="1" align="center">
            <tr style="color: red" align="center"><td>File Name</td><td>Secret Key</td></tr>
            				<%
		
				String q="SELECT * FROM traitor;";
				ps=Connections.con().prepareStatement(q);
				resultSet=ps.executeQuery();
				while(resultSet.next())
				{
					
					%>
				<tr>
				<td><%=resultSet.getString(2) %></td>
					<td><%=resultSet.getString(3) %></td>
					
					
			
				</tr>
					<%
			
				}
				
				
				%>
           </table>
           
           </center>
               <a href="AttackerHomePage.jsp" style="color: white">Home</a> <br>
           <a href="index.html" style="color: white">Logout</a>
</body>
</html>