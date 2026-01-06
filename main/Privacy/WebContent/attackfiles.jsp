<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<%@ page import="java.util.List" %>
 <%@ page import="java.sql.*" %>
  <%@ page import="com.Connections.*" %>
<meta http-equiv="Content-Type" content="text/html; charset=ISO-8859-1">
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/droid_sans_400-droid_sans_700.font.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script>
<script type="text/javascript" src="js/cufon-yui.js"></script>
<script type="text/javascript" src="js/downloadsu.js"></script>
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
<h1>Available Files</h1><br/><br/>

     <table style="width: 40%" border="1" align="center">
            <tr style="color: red" align="center"><td>File Name</td><td>User Id</td><td>Send Request</td><td>Download</td></tr>
            				<%
		
				String q="select * from inbox";
				ps=Connections.con().prepareStatement(q);
				resultSet=ps.executeQuery();
				while(resultSet.next())
				{
					
					%>
				<tr>
				<td><%=resultSet.getString(1) %></td>
					<td><%=resultSet.getString(3) %></td>
					<td><a href="areq?fname=<%=resultSet.getString(1) %>&&UserId=<%=resultSet.getString(3) %>">REQUEST</a></td>
					<td><a href="<%=resultSet.getString(1)%>" class="insideTable" title="Click here to File Decrypt">Download</a><p id="msg_Display"></p></td>
						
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
           <a href="AttackerHomePage.jsp" style="color: white">Home</a> <br>
           <a href="index.html" style="color: white">Logout</a>
           
</body>
</html>