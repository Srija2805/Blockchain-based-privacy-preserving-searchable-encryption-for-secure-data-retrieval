<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<%
HttpSession session1=request.getSession(false);  
String name=(String)session.getAttribute("uname"); 
String uid=(String)session.getAttribute("uid");

HttpSession session2=request.getSession();  
session.setAttribute("uid",uid);  
session.setAttribute("uname",name); 
System.out.println("PAGE id----"+uid);
System.out.println("PAGE NAME adminhome.jsp----"+name);
%>
<head>
<%@ page import="java.util.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.Random" %>
<%@ page import="javax.swing.JOptionPane" %>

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
<!-- <img src="images/tc11.png" alt="" /> --><br/><br/><br/><br/><br/><br/><br/><br/>

 <center>
          <a href="DataOwner3Home.jsp"><span>Home</span></a> &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          <a href="file3.jsp"><span>DataOwner Files</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          <a href="UserProfile3.jsp"><span>UserProfiles</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
           <a href="inboxlogin.jsp">UserRequest</a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          <a href="index.html"><span>Logout</span></a>&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
          
     </center>
     <br/>  <br/>
    <center><p> <strong>Upload DataOwner3 Files Here</strong> </p>
    
	<form action="UploadFile3" method="post" enctype="multipart/form-data">
			
		<table cellspacing="20"><tr>
					<td><font face="TimesNewRoman" color="Red" size="4">Upload Data</font></td>
					<td><input type="file" multiple="true" class="text"
						name="upload" /></td>
				</tr>
				
				<tr>
					<td><font face="TimesNewRoman" color="Red" size="4">PublicKey</font></td>
					<td><input type="text" maxlength="5" value="10000" readonly="readonly"
						class="text"  /></td>
				</tr>

				<tr>
					<td><font face="TimesNewRoman" color="Red" size="4">SecretKey</font></td>
				    <td><input type="text" maxlength="5" id="key" name="key" value="<%=(int)(Math.random()*10000)%>" readonly="readonly"
				    class="text"  /></td>
					
				</tr>

<tr>
					<td><font face="TimesNewRoman" color="Red" size="4">Search Keyword</font></td>
					<td><input type="text"  name="keyword" value="<%=name %>" readonly="readonly"
						class="text"  /></td>
				</tr>

				
				<tr>
					<td><td><input type="submit" value="SUBMIT" /></td></td>
				</tr>
			</table>
		</form>          
           </center>
      
</body>
</html>
