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
//String name1=request.getParameter("UserId");
//System.out.println("dfodsjofjdsfjdseeeeeeeee  "+name1);
HttpSession session1=request.getSession(false);  
String name=(String)session.getAttribute("uname"); 
System.out.println("dfodsjofjdsfjdseeeeeeeee  "+name);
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
<script type="text/javascript" src="js/downloadsu.js"></script>
</head>
<body background="images/bc1.jpg">
<!-- <img src="images/tc11.png" alt="" /> --><br/><br/><br/><br/><br/><br/>
 <center>
          <a href="welcome.jsp"><span>Home</span></a> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
         <a href="inboxlogin2.jsp">Go to Inbox</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
         <!--  <a href="UserProfile1.jsp"><span>UserProfiles</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; -->
          <a href="index.html"><span>Logout</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                 
     <br/>  <br/></center>
     <a href="welcome.jsp">Back</a>
     <center>    
             <b>
            <strong>
            <table style="width: 60%" border="1">
            <tr style="color: red "><td>SearchKey</td><td>File</td><td>Size</td><td>File Key</td><td>Download & Decrypt</td></tr>
            				<%
		int total=0;
			
				
				String[] keyword=search.split(" ");
				
				for(int i=0;i<=keyword.length-1;i++)
				{
				String q="select searchkey,filename,type,size,path from files where searchkey like'"+keyword[i]+"%'";
				ps=Connections.con().prepareStatement(q);
				resultSet=ps.executeQuery();
				while(resultSet.next())
				{
					
					%>
				<tr>
				<td><%=resultSet.getString(1) %></td>
				<td><a href="CloudDataBase/encrypteddata/<%=resultSet.getString(2)%>" target='_blank' title="Click here to Open Encrypted file"><%=resultSet.getString(2)%></td>
				<td><%=resultSet.getString(4) %></td>
				<td>Request Sent Please check your Inbox</td>
				<%-- <td><form action="Key?filename=<%=resultSet.getString(2)%>&uid=<%=uid%>" method="post"><input type="submit" value="Send key to UserInbox"></input></form></td> --%>
				<td><a href="<%=resultSet.getString(2) %>"  class="insideTable" title="Click here to File Decrypt">Download</a><p id="msg_Display"></p></td>
				</tr>
					<%	}
			}		%>
           </table>
           </strong>
           </b>           
            <br/><br/>             
            </center>         
</body>
</html>
