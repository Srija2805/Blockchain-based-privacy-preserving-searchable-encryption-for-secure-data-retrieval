<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head>

<%@ page import="java.util.List" %>
 <%@ page import="java.sql.*" %>
  <%@ page import="com.Connections.*" %>
   <%@ page import="com.Upload.*" %>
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
System.out.println("PAGE id----"+uid);
System.out.println("PAGE NAME inbox.jsp----"+name);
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
<script type="text/javascript" src="js/cufon-yui.js"></script>
<!-- <script type="text/javascript" src="js/droid_sans_400-droid_sans_700.font.js"></script>
<script type="text/javascript" src="js/jquery-1.4.2.min.js"></script>
<script type="text/javascript" src="js/script.js"></script>
<script type="text/javascript" src="js/coin-slider.min.js"></script> -->
<script type="text/javascript" src="js/downloadsu.js"></script>
</head>
<body background="images/bc1.jpg">
<!-- <img src="images/tc11.png" alt="" /> --><br/><br/><br/><br/><br/><br/> 
<center> <h2><span>Inbox :</h2> </center>      
    <a href="welcome.jsp">Back</a>                    
          <center>  <b>  <strong>                      
            <%		int result=0;
            
				String name1=request.getParameter("name");
				
				 query="select id,name from user where id='"+name1+"' and name='"+name+"'";
				ps1=Connections.con().prepareStatement(query);
				resultSet1=ps1.executeQuery();
				while(resultSet1.next())
				{
				result=1;
				}
				
            %>
            	<%
            				if(result==1)
            				{%>  <table style="width: 40%" border="1">
            <tr style="color: red "><td>Filename</td><td>Secrete Key</td><td>User Id</td><td>Server</td><td>File Owner</td></tr>
            				<%
		int total=0;
				String q="select * from inbox where uid='"+uid+"' and Accept='Accept'";
				ps=Connections.con().prepareStatement(q);
				resultSet=ps.executeQuery();
				while(resultSet.next())
				{	%>
				<tr>
				<td><%=resultSet.getString(1) %></td>
				<td><%=resultSet.getString(2) %></td>
				<td><%=resultSet.getString(3) %></td>
				<td><%=resultSet.getString(4) %></td>
				<td><%=resultSet.getString(5) %></td>
				<td><a href="<%=resultSet.getString(1) %>"  class="insideTable" title="Click here to File Decrypt">Download</a><p id="msg_Display"></p></td> 
				
				</tr>
					<%
					}	}
            				else
            				{
            					%>
            					<p>
            					
            				Invalid Password.........</p>
            					<%
            				}
            				%>
                       </table>
           </strong>
           </b></center>


</body>
</html>
