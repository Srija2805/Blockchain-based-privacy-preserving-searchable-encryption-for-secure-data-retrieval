<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Data Owner Registration — Security Portal</title>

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

    *{box-sizing:border-box;margin:0;padding:0}
    body {
      height:100%;
      font-family:'Inter',sans-serif;
      color:var(--text);
      background:
        linear-gradient(rgba(2,6,23,0.88), rgba(15,23,42,0.92)),
        url('https://images.unsplash.com/photo-1605902711622-cfb43c44367d?auto=format&fit=crop&w=1600&q=80');
      background-size:cover;
      background-position:center;
      background-attachment:fixed;
      overflow-x:hidden;
      display:flex;
      flex-direction:column;
      align-items:center;
      min-height:100vh;
    }

    header {
      width:100%;
      max-width:1100px;
      display:flex;
      justify-content:space-between;
      align-items:center;
      padding:22px 28px;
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
      box-shadow:0 6px 18px rgba(59,164,218,0.3);
    }

    .brand h1 {
      font-size:20px;
      color:white;
      letter-spacing:0.5px;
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

    /* Registration box */
    .register-container {
      background: rgba(255,255,255,0.08);
      backdrop-filter: blur(12px);
      padding: 35px;
      border-radius: 12px;
      box-shadow: 0 12px 30px rgba(0,0,0,0.5);
      width: 100%;
      max-width: 500px;
      text-align: center;
      color: var(--text);
      margin-top: 80px;
      animation:fadeIn 0.8s ease;
    }

    .register-container h1 {
      color: #fff;
      margin-bottom: 25px;
      font-size: 28px;
      font-weight: 700;
    }

    form {
      width:100%;
      text-align:left;
    }

    label {
      display:block;
      margin-bottom:6px;
      color:#cbd5e1;
      font-weight:500;
    }

    input[type="text"],
    input[type="password"],
    textarea {
      width:100%;
      padding:10px;
      margin-bottom:15px;
      border:1px solid rgba(255,255,255,0.3);
      border-radius:8px;
      font-size:16px;
      color:#fff;
      background:rgba(255,255,255,0.1);
    }

    textarea {
      resize:none;
      height:80px;
    }

    .gender-group {
      display:flex;
      gap:15px;
      margin-bottom:15px;
      align-items:center;
    }

    .gender-group label {
      margin-bottom:0;
    }

    input[type="radio"] {
      margin-right:6px;
    }

    input[type="submit"],
    input[type="reset"] {
      width:48%;
      padding:10px;
      border:none;
      border-radius:8px;
      font-size:16px;
      font-weight:600;
      cursor:pointer;
      transition:all 0.3s ease;
    }

    input[type="submit"] {
      background:linear-gradient(90deg,var(--accent),var(--accent-2));
      color:#fff;
    }

    input[type="submit"]:hover {
      background:linear-gradient(90deg,var(--accent-2),var(--accent));
    }

    input[type="reset"] {
      background:rgba(255,255,255,0.2);
      color:#fff;
    }

    input[type="reset"]:hover {
      background:rgba(255,255,255,0.3);
    }

    ::placeholder {
      color:rgba(255,255,255,0.7);
      font-style:italic;
    }

    a.form-link {
      text-decoration:none;
      color:var(--accent);
      font-size:14px;
      transition:color 0.3s ease;
    }

    a.form-link:hover {
      color:var(--accent-2);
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
      nav ul{flex-wrap:wrap;justify-content:center;}
      .register-container{margin-top:40px;}
    }
  </style>
</head>

<body>
  <header>
    <div class="brand">
      <div class="logo">S</div>
      <div>
        <h1>Security Portal</h1>
        <div style="font-size:12px;color:var(--muted);margin-top:3px;">Secure Data Gateway</div>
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

  <div class="register-container">
    <h1>Data Owner Registration</h1>
    <form action="DataOwnerRegister" method="post" name="s" onsubmit="return valid()">
      <label>DataOwner ID</label>
      <input type="text" name="id" placeholder="Enter your ID" required>

      <label>DataOwner Name</label>
      <input type="text" name="name" placeholder="Enter your name" required>

      <label>Password</label>
      <input type="password" name="password" placeholder="Enter password" required>

      <label>Password for Inbox</label>
      <input type="password" name="inpassword" placeholder="Enter inbox password" required>

      <label>Date of Birth</label>
      <input type="text" name="dob" placeholder="DD/MM/YYYY" required>

      <label>Mobile</label>
      <input type="text" name="mobile" placeholder="Enter 10-digit mobile number" required>

      <label>Gender</label>
      <div class="gender-group">
        <label><input type="radio" name="gender" value="male"> Male</label>
        <label><input type="radio" name="gender" value="female"> Female</label>
      </div>

      <label>Mail ID</label>
      <input type="text" name="mail" placeholder="Enter email" required>

      <label>Address</label>
      <textarea name="address" placeholder="Enter address"></textarea>

      <div style="display:flex;justify-content:space-between;">
        <input type="submit" name="go" value="REGISTER">
        <input type="reset" value="RESET">
      </div>
    </form>
    <p style="margin-top:15px;"><a class="form-link" href="Dataownerlogin.jsp">Already registered? Login here</a></p>
  </div>

  <footer>
    © <span id="year"></span> Security Portal — All rights reserved.
  </footer>

  <script>
    document.getElementById('year').textContent = new Date().getFullYear();

    function valid() {
      var s = document.s;
      var pass = s.password.value;
      if (pass.length < 8) {
        alert("Password must be at least 8 characters long.");
        s.password.focus();
        return false;
      }

      var k = s.mobile.value;
      if (isNaN(k) || k.length != 10 || !/^[6-9]/.test(k)) {
        alert("Enter a valid 10-digit mobile number starting with 6-9.");
        s.mobile.focus();
        return false;
      }

      var emailfilter=/^\w+[\+\.\w-]*@([\w-]+\.)*\w+[\w-]*\.([a-z]{2,4}|\d+)$/i;
      if(!emailfilter.test(s.mail.value)){
        alert("Please enter a valid Email ID.");
        s.mail.focus();
        return false;
      }
      return true;
    }
  </script>
</body>
</html>
