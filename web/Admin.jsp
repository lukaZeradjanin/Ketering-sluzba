<%@ page import="models.Korisnik" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Korisnik korisnik = (Korisnik) session.getAttribute("ulogovaniKorisnik");
    if (korisnik == null || !"administrator".equalsIgnoreCase(korisnik.getRola())) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="sr">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Admin panel</title>
<link href="https://fonts.googleapis.com/css2?family=Nunito:wght@300;600;800&display=swap" rel="stylesheet" />
<style>
  * {
    margin: 0; padding: 0; box-sizing: border-box;
  }
  body {
    font-family: 'Nunito', sans-serif;
    background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    color: #222;
    min-height: 100vh;
    padding: 40px 20px;
    background-image: url('https://www.transparenttextures.com/patterns/stardust.png');
  }
  .container {
    max-width: 900px;
    margin: auto;
    background: rgba(255,255,255,0.85);
    border-radius: 16px;
    padding: 40px 50px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.25);
  }
  h1 {
    color: #667eea;
    font-weight: 800;
    font-size: 2.6rem;
    margin-bottom: 20px;
    text-align: center;
    letter-spacing: 0.05em;
  }
  .subtitle {
    text-align: center;
    font-size: 1.1rem;
    color: #555;
    margin-bottom: 35px;
    font-weight: 600;
  }
  .menu {
    display: flex;
    flex-wrap: wrap;
    gap: 30px;
    justify-content: center;
  }
  .menu-item {
    background: #f9faff;
    border-radius: 15px;
    padding: 25px 30px;
    box-shadow: 0 5px 15px rgba(102,126,234,0.15);
    width: 260px;
    text-align: center;
    font-weight: 700;
    color: #4c51bf;
    font-size: 1.2rem;
    text-decoration: none;
    transition: background-color 0.3s ease, box-shadow 0.3s ease;
    user-select: none;
    cursor: pointer;
  }
  .menu-item:hover {
    background: #e2e7ff;
    box-shadow: 0 10px 25px rgba(102,126,234,0.35);
    color: #2a38c7;
  }
  .menu-icon {
    font-size: 3rem;
    margin-bottom: 15px;
    display: block;
    color: #667eea;
  }
  .logout-btn {
    display: block;
    width: 260px;
    margin: 40px auto 0;
    padding: 14px 0;
    background: #ef4444;
    color: white;
    font-weight: 700;
    border-radius: 30px;
    text-align: center;
    text-decoration: none;
    box-shadow: 0 6px 20px rgba(239,68,68,0.5);
    user-select: none;
    transition: background-color 0.3s ease, box-shadow 0.3s ease;
  }
  .logout-btn:hover {
    background: #dc2626;
    box-shadow: 0 8px 25px rgba(220,38,38,0.7);
  }
  .home-btn {
    position: fixed;
    top: 20px;
    right: 20px;
    padding: 12px 28px;
    background-color: #2563EB;
    color: white;
    font-weight: 600;
    font-size: 16px;
    border-radius: 25px;
    box-shadow: 0 4px 15px rgba(37, 99, 235, 0.3);
    text-decoration: none;
    user-select: none;
    z-index: 1000;
    transition: all 0.3s ease;
    text-align: center;
  }
  .home-btn:hover {
    background-color: #1E40AF;
    transform: translateY(-2px);
    box-shadow: 0 6px 20px rgba(37, 99, 235, 0.4);
  }
  @media (max-width: 768px) {
    .menu {
      flex-direction: column;
      align-items: center;
    }
  }
</style>
</head>
<body>

<div class="container">
  <h1>Dobrodošao, <%= korisnik.getIme() %>!</h1>
  <div class="subtitle">Admin panel - upravljanje sistemom</div>

  <nav class="menu">
    <a href="UpravljajProizvodima.jsp" class="menu-item" title="Upravljaj proizvodima">
      <span class="menu-icon">📦</span>
      Upravljaj proizvodima
    </a>
    <a href="UpravljajPorudzbinama.jsp" class="menu-item" title="Upravljaj porudžbinama">
      <span class="menu-icon">🛒</span>
      Upravljaj porudžbinama
    </a>
    <a href="UpravljajKorisnicima.jsp" class="menu-item" title="Upravljaj korisnicima">
      <span class="menu-icon">👥</span>
      Upravljaj korisnicima
    </a>
  </nav>

  <a href="LogoutServlet" class="logout-btn" title="Odjava">🚪 Odjava</a>
</div>

</body>
</html>
