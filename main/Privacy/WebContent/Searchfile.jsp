<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%
HttpSession session1 = request.getSession(false);
String name = (String) session.getAttribute("uname");
String uid = (String) session.getAttribute("uid");

HttpSession session2 = request.getSession();
session2.setAttribute("uid", uid);
session2.setAttribute("uname", name);

System.out.println("PAGE id----" + uid);
System.out.println("PAGE NAME inboxloging.jsp----" + name);
%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Search Data Owner — Security Portal</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">

<style>
:root {
  --accent:#3ba4da;
  --accent-2:#1f6f9a;
  --text:#e5e7eb;
  --muted:#94a3b8;
  --bg-dark:#0b1120;
  --glass:rgba(255,255,255,0.08);
  --radius:14px;
}

* { box-sizing:border-box; margin:0; padding:0; }
body {
  font-family:'Inter', sans-serif;
  color: var(--text);
  background:
    linear-gradient(rgba(2,6,23,0.88), rgba(15,23,42,0.92)),
    url('https://images.unsplash.com/photo-1605902711622-cfb43c44367d?auto=format&fit=crop&w=1600&q=80');
  background-size:cover;
  background-position:center;
  min-height:100vh;
  display:flex;
  flex-direction:column;
  margin:0;
}

/* Header Navbar */
header {
  width:100%;
  max-width:1100px;
  display:flex;
  justify-content:space-between;
  align-items:center;
  padding:15px 28px; /* reduced padding to move header up */
  margin:0 auto;      /* remove top margin */
  position:relative;
  top:10px;           /* optional slight offset from top */
  z-index:10;
}

.brand {
  display:flex;
  align-items:center;
  gap:14px;
}

.logo {
  width:50px;
  height:50px;
  border-radius:12px;
  background:linear-gradient(135deg,var(--accent),var(--accent-2));
  display:flex;
  align-items:center;
  justify-content:center;
  color:white;
  font-weight:700;
  font-size:20px;
}

.brand h1 {
  font-size:20px;
  color:white;
}

nav ul {
  display:flex;
  gap:16px;
  list-style:none;
}

nav a {
  color:var(--text);
  text-decoration:none;
  font-weight:500;
  padding:10px 16px;
  border-radius:10px;
  background:linear-gradient(90deg,var(--accent),var(--accent-2));
  transition:all 0.25s ease;
}

nav a:hover {
  transform:translateY(-3px);
  box-shadow:0 8px 22px rgba(59,164,218,0.35);
}

/* Search Container */
.search-container {
  background: rgba(255,255,255,0.08);
  backdrop-filter: blur(12px);
  padding: 30px;
  border-radius: 12px;
  box-shadow: 0 12px 30px rgba(0,0,0,0.5);
  width: 100%;
  max-width: 450px;
  text-align: center;
  margin: 80px auto;
  animation: fadeIn 0.8s ease;
}

.search-container h1 {
  color:#fff;
  margin-bottom: 20px;
  font-size:28px;
}

.search-container input[type="text"] {
  width: 80%;
  padding: 10px;
  margin-bottom:15px;
  border-radius:8px;
  border:none;
  font-size:16px;
}

.search-container input[type="submit"] {
  padding:10px 25px;
  border:none;
  border-radius:8px;
  font-size:16px;
  font-weight:600;
  background:linear-gradient(90deg,var(--accent),var(--accent-2));
  color:#fff;
  cursor:pointer;
  transition: all 0.3s ease;
}

.search-container input[type="submit"]:hover {
  background:linear-gradient(90deg,var(--accent-2),var(--accent));
}

footer {
  margin-top:auto;
  padding:20px;
  color:var(--muted);
  font-size:13px;
  text-align:center;
}

@keyframes fadeIn {
  from {opacity:0; transform:translateY(20px);}
  to {opacity:1; transform:translateY(0);}
}

@media(max-width:880px){
  nav ul {flex-wrap:wrap; justify-content:center;}
  .search-container {margin-top:40px;}
}
</style>
</head>
<body>

<header>
  <div class="brand">
    <div class="logo">S</div>
    <div>
      <h1>Security Portal</h1>
    </div>
  </div>
  <nav>
    <ul>
      <li><a href="index.html">Home</a></li>
      <li><a href="adminlogin.html">CSP Login</a></li>
      <li><a href="Authority.jsp">Registry Authority</a></li>
      <li><a href="Dataownerlogin.jsp">Data Owner</a></li>
      <li><a href="login.html">User</a></li>
      <li><a href="Searchfile.jsp">Search</a></li>
      <li><a href="attacker.jsp">Attacker</a></li>
    </ul>
  </nav>
</header>

<div class="search-container">
  <h1>Search Data Owner</h1>
  <form action="SearchResults.jsp" method="post">
    <input type="text" name="name" placeholder="Enter Data Owner name" required>
    <br><br>
    <input type="submit" value="GO">
  </form>
</div>

<footer>
  © <span id="year"></span> Security Portal — All rights reserved.
</footer>

<script>
document.getElementById('year').textContent = new Date().getFullYear();
</script>

</body>
</html>
