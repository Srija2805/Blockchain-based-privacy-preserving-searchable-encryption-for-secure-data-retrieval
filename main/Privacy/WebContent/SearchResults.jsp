<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
 <%@ page import="java.sql.*" %>
<%@ page import="java.util.List" %>
 <% Class.forName("com.mysql.jdbc.Driver");%> 
<html xmlns="http://www.w3.org/1999/xhtml">

<%

HttpSession session1=request.getSession(false);  
String name=(String)session.getAttribute("uname"); 
String uid=(String)session.getAttribute("uid");
String server=(String)session.getAttribute("server");

HttpSession session2=request.getSession();  
session.setAttribute("uid",uid);  
session.setAttribute("uname",name); 
session.setAttribute("server", server);
%>

<head>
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
<!-- <img src="images/tc11.png" alt="" /> --><br/><br/><br/><br/><br/><br/>
<br/>
   <center>
     <!-- <a href="welcome.jsp"><span>Home</span></a> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;          
          <a href="inboxlogin.jsp">Go to Inbox</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          <a href="UserProfile2.jsp"><span>My Profile</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          <a href="external.jsp"><span>External Requests</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;                          
          <a href="DataOwenr3Files.jsp"><span>DO3 Files</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;    
          <a href="index.html"><span>Logout</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          </center> -->
     
     <%-- <left><h3><span> Welcome <%=name%></span></h3></left> --%>
     <a href="index.html"><span>Home</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
   <left><h1><span>Keyword Search Results </span></h></left>     </center></br></br>
  <% /* String server=(String)session2.getAttribute("server"); */    
 System.out.println("servername......="+server);    %>	
 <center>
 <span><form action="SearchOwner1.jsp?id=DataOwner1" method="post">
          <input type="submit" name=search value="DataOwner1"/></span></form>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          
          <span><form action="SearchOwner2.jsp?id=DataOwner2" method="post">
          <input type="submit" name=search value="DataOwner2"/></span></form>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          
           <span><form action="SearchOwner3.jsp?id=DataOwner3" method="post">
          <input type="submit" name=search value="DataOwner3"/></span></form>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
           </center>
</body>
</html>
