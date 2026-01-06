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

HttpSession session2=request.getSession();
String name=(String)session.getAttribute("uname");
%>
welcome <%=name%> Requests<br/><br/>

     <table style="width: 40%" border="1" align="center">
            <tr style="color: red" align="center"><td>File Name</td><td>Delete</td><td>Send Key</td></tr>
            				<%
		
				String q="SELECT * FROM areq WHERE UserId='"+name+"';";
				ps=Connections.con().prepareStatement(q);
				resultSet=ps.executeQuery();
				while(resultSet.next())
				{
					
					%>
				<tr>
				<td><%=resultSet.getString(1) %></td>
					<td><a href="del?fname=<%=resultSet.getString(1) %>&&UserId=<%=name %>"><%=resultSet.getString(4) %></a></td>
						<td><a href="sendkey?fname=<%=resultSet.getString(1) %>&&UserId=<%=name %>"><%=resultSet.getString(5) %></a></td>
					
					
			<%-- 		<td><a href="areq?fname=<%=resultSet.getString(1) %>&&UserId=<%=resultSet.getString(3) %>">REQUEST</a></td>
				<td><a href="<%=resultSet.getString(3) %></td>" class="insideTable" title="Click here to File Decrypt">Download</a><p id="msg_Display"></p></td>
				 --%>		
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
           
           </center>
</body>
</html>