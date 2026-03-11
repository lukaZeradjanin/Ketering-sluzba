<%@ page import="models.Korisnik" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    Korisnik korisnik = (Korisnik) session.getAttribute("ulogovaniKorisnik");
    if (korisnik == null) {
        response.sendRedirect("login.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html lang="sr">
<head>
<meta charset="UTF-8" />
<meta name="viewport" content="width=device-width, initial-scale=1" />
<title>Moj profil</title>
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
  form {
    width: 100%;
  }
  .form-section {
    display: flex;
    gap: 40px;
    flex-wrap: wrap;
    justify-content: center;
  }
  .info-card {
    background: #f9faff;
    border-radius: 15px;
    padding: 25px 30px;
    box-shadow: 0 5px 15px rgba(102,126,234,0.15);
    flex: 1 1 400px;
    min-width: 320px;
  }
  .info-card h2 {
    color: #4c51bf;
    margin-bottom: 25px;
    font-weight: 700;
    font-size: 1.4rem;
    border-bottom: 2px solid #667eea;
    padding-bottom: 8px;
  }
  label {
    display: block;
    margin-bottom: 8px;
    font-weight: 700;
    color: #333;
  }
  input[type="text"],
  input[type="email"],
  input[type="password"] {
    width: 100%;
    padding: 10px 14px;
    border-radius: 10px;
    border: 1.5px solid #667eea;
    font-size: 1rem;
    font-weight: 600;
    color: #222;
    transition: box-shadow 0.3s ease, border-color 0.3s ease;
    margin-bottom: 18px;
  }
  input[type="text"]:focus,
  input[type="email"]:focus,
  input[type="password"]:focus {
    outline: none;
    border-color: #4c51bf;
    box-shadow: 0 0 8px #4c51bf;
    background: #fff;
  }

  .points-display {
    margin-top: 30px;
    font-size: 1.2rem;
    text-align: center;
    font-weight: 700;
    color: #444;
  }
  .points-number {
    color: #22c55e;
    font-size: 1.5rem;
  }
  .discount-highlight {
    margin-top: 10px;
    text-align: center;
    font-size: 1.25rem;
    font-weight: 800;
    color: #2563eb;
  }
  .discount-percentage {
    color: #667eea;
    font-weight: 900;
  }
  button[type="submit"] {
    margin-top: 40px;
    display: block;
    width: 250px;
    margin-left: auto;
    margin-right: auto;
    background: #667eea;
    color: white;
    font-weight: 700;
    padding: 14px 0;
    border-radius: 30px;
    border: none;
    font-size: 1.1rem;
    box-shadow: 0 6px 20px rgba(102,126,234,0.5);
    cursor: pointer;
    transition: background-color 0.3s ease, box-shadow 0.3s ease;
    user-select: none;
  }
  button[type="submit"]:hover {
    background: #5561c9;
    box-shadow: 0 8px 25px rgba(85,97,201,0.7);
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
    .form-section {
      flex-direction: column;
      gap: 30px;
    }
    .info-card {
      min-width: 100%;
    }
  }
</style>
</head>
<body>
<a href="pocetna.jsp" class="home-btn" title="Početna">🏠 Početna</a>

<div class="container">
  <h1>Zdravo, <%= korisnik.getIme() %>!</h1>
  <div class="subtitle">Ovde možeš izmeniti podatke svog profila.</div>

  <form action="AzurirajProfilServlet" method="post" autocomplete="off">
    <div class="form-section">

      <div class="info-card">
        <h2><i class="fas fa-user"></i> Osnovni podaci</h2>
        <label for="korisnickoime">Korisničko ime:</label>
        <input type="text" id="korisnickoime" name="korisnickoime" value="<%= korisnik.getKorisnickoime() %>" required />

        <label for="ime">Ime:</label>
        <input type="text" id="ime" name="ime" value="<%= korisnik.getIme() %>" required />

        <label for="prezime">Prezime:</label>
        <input type="text" id="prezime" name="prezime" value="<%= korisnik.getPrezime() %>" required />

        <label for="email">Email:</label>
        <input type="email" id="email" name="email" value="<%= korisnik.getEmail() %>" required />

        <label for="password">Nova lozinka:</label>
        <input type="password" id="password" name="password" placeholder="Unesi ako želiš promenu" />
      </div>

      <div class="info-card">
        <h2><i class="fas fa-address-book"></i> Kontakt i adresa</h2>
        <label for="telefon">Telefon:</label>
        <input type="text" id="telefon" name="telefon" value="<%= korisnik.getTelefon() %>" required />

        <label for="adresa">Adresa:</label>
        <input type="text" id="adresa" name="adresa" value="<%= korisnik.getAdresa() %>" required />

        <label for="drzava">Država:</label>
        <input type="text" id="drzava" name="drzava" value="<%= korisnik.getDrzava() %>" required />

        <label for="grad">Grad:</label>
        <input type="text" id="grad" name="grad" value="<%= korisnik.getGrad() %>" required />

        <label for="postanski">Poštanski broj:</label>
        <input type="text" id="postanski" name="postanski" value="<%= korisnik.getPostanski() %>" required />
      </div>
    </div>

    <div class="points-display">
      Trenutno imaš <span class="points-number"><%= korisnik.getBrojPoena() %></span> osvojenih poena.
    </div>

    <div class="discount-highlight">
      <span class="discount-percentage"><%= korisnik.getBrojPoena() / 100 %>%</span> popusta na sledeću porudžbinu!
    </div>

    <button type="submit">Sačuvaj izmene</button>
  </form>
</div>

</body>
</html>
