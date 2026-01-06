<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!doctype html>
<html lang="en">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width,initial-scale=1" />
  <title>Attacker Login — Security Portal</title>

  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600;700&display=swap" rel="stylesheet">

  <style>
    :root{
      --accent:#3ba4da;
      --accent-2:#1f6f9a;
      --text:#e5e7eb;
      --muted:#94a3b8;
      --glass:rgba(255,255,255,0.06);
      --radius:12px;
    }

    *{box-sizing:border-box;margin:0;padding:0}
    html,body{height:100%}
    body{
      font-family:'Inter',sans-serif;
      color:var(--text);
      background:
        linear-gradient(rgba(2,6,23,0.88), rgba(15,23,42,0.92)),
        url('https://images.unsplash.com/photo-1605902711622-cfb43c44367d?auto=format&fit=crop&w=1600&q=80');
      background-size:cover;
      background-position:center;
      -webkit-font-smoothing:antialiased;
      min-height:100vh;
      padding-top:72px; /* leave space for fixed header */
      display:flex;
      flex-direction:column;
      align-items:center;
    }

    /* Fixed header (higher on the page) */
    header{
      position:fixed;
      top:12px; /* adjust how high nav sits */
      left:50%;
      transform:translateX(-50%);
      width:calc(100% - 32px);
      max-width:1100px;
      background:transparent;
      z-index:2000;
      display:flex;
      justify-content:space-between;
      align-items:center;
      padding:10px 14px; /* reduced padding to move it up */
      pointer-events:auto;
    }

    .brand{display:flex;align-items:center;gap:12px}
    .logo{
      width:44px;height:44px;border-radius:10px;
      background:linear-gradient(135deg,var(--accent),var(--accent-2));
      display:flex;align-items:center;justify-content:center;color:#fff;font-weight:700;
      box-shadow:0 8px 20px rgba(31,111,154,0.18);
    }
    .brand h1{font-size:16px;color:#fff;margin:0}

    nav{
      background:rgba(0,0,0,0.14);
      padding:6px;
      border-radius:12px;
      box-shadow:0 8px 24px rgba(2,6,23,0.45);
    }
    nav ul{display:flex;gap:10px;list-style:none;margin:0;padding:0}
    nav a{
      display:inline-block;
      padding:8px 12px;
      border-radius:8px;
      text-decoration:none;
      color:var(--text);
      font-weight:600;
      background:linear-gradient(90deg,var(--accent),var(--accent-2));
      transition:transform .18s ease, box-shadow .18s ease;
    }
    nav a:hover{transform:translateY(-3px); box-shadow:0 8px 22px rgba(59,164,218,0.28)}

    /* Centered glass card for login */
    .card{
      width:100%;
      max-width:460px;
      margin-top:48px;
      background:var(--glass);
      backdrop-filter:blur(10px);
      border-radius:var(--radius);
      padding:30px;
      box-shadow:0 18px 40px rgba(2,6,23,0.6);
      text-align:center;
    }

    .card h2{font-size:24px;margin-bottom:8px;color:#fff}
    .card p.sub{color:var(--muted);margin-bottom:18px}

    form{width:100%;margin-top:6px}
    input[type="text"], input[type="password"]{
      width:100%;
      padding:12px 14px;
      margin-bottom:14px;
      border-radius:8px;
      border:1px solid rgba(255,255,255,0.08);
      background:rgba(255,255,255,0.04);
      color:#fff;
      font-size:15px;
    }

    .btn-row{display:flex;gap:12px;justify-content:center;margin-top:6px}
    input[type="submit"], input[type="reset"]{
      padding:10px 18px;
      border-radius:8px;
      border:none;
      font-weight:700;
      cursor:pointer;
      font-size:14px;
    }
    input[type="submit"]{background:linear-gradient(90deg,var(--accent),var(--accent-2)); color:#fff}
    input[type="reset"]{background:rgba(255,255,255,0.12); color:#fff}

    footer{
      margin-top:auto;
      padding:22px 12px;
      color:var(--muted);
      font-size:13px;
      text-align:center;
    }

    @media(max-width:720px){
      header{left:8px;transform:none;width:calc(100% - 16px)}
      nav ul{gap:6px;flex-wrap:wrap}
      .card{margin-top:28px;padding:20px}
      .brand h1{display:none}
    }
  </style>
</head>
<body>

  <header>
    <div class="brand">
      <div class="logo">S</div>
      <div>
        <h1>Security Portal</h1>
        <div style="font-size:11px;color:rgba(255,255,255,0.7);margin-top:2px">Secure Data Gateway</div>
      </div>
    </div>

    <nav>
      <ul>
        <li><a href="index.html">Home</a></li>
        <li><a href="adminlogin.html">Admin Login</a></li>
        <li><a href="Authority.jsp">Network Authority</a></li>
        <li><a href="Dataownerlogin.jsp">Data Owner</a></li>
        <li><a href="login.html">User</a></li>
        <li><a href="Searchfile.jsp">Search</a></li>
        <li><a href="attacker.jsp">Attacker</a></li>
      </ul>
    </nav>
  </header>

  <main style="width:100%;display:flex;justify-content:center;align-items:flex-start; padding:18px;">
    <div class="card" role="region" aria-labelledby="attacker-title">
      <h2 id="attacker-title">Attacker Login</h2>
      <p class="sub">Enter your credentials</p>

      <form action="attack" method="post">
        <input type="text" name="aname" placeholder="User Name" required />
        <input type="password" name="apass" placeholder="Password" required />
        <div class="btn-row">
          <input type="submit" value="Login" />
          <input type="reset" value="Reset" />
        </div>
      </form>
    </div>
  </main>

  <footer>
    © <span id="year"></span> Security Portal — All rights reserved.
  </footer>

  <script>document.getElementById('year').textContent = new Date().getFullYear();</script>
</body>
</html>
