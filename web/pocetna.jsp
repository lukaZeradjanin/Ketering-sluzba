<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.*, models.Korisnik"%>
<%
    Korisnik korisnik = (Korisnik) session.getAttribute("ulogovaniKorisnik");
    if (korisnik == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    int poeni = korisnik.getBrojPoena();
    int popust = 0;
    String statusNaziv = "Početnik";
    String statusColor = "#6B7280";
    String statusEmoji = "🎓";
    String titleSuffix = "Početna";

    if (poeni >= 50) {
        popust = 25;
        statusNaziv = "VIP Član";
        statusColor = "#DC2626";
        statusEmoji = "👑";
        titleSuffix = "VIP Član";
    } else if (poeni >= 30) {
        popust = 20;
        statusNaziv = "Gold Član";
        statusColor = "#D97706";
        statusEmoji = "🥇";
        titleSuffix = "Gold Član";
    } else if (poeni >= 20) {
        popust = 15;
        statusNaziv = "Silver Član";
        statusColor = "#6B7280";
        statusEmoji = "🥈";
        titleSuffix = "Silver Član";
    } else if (poeni >= 10) {
        popust = 10;
        statusNaziv = "Bronze Član";
        statusColor = "#92400E";
        statusEmoji = "🥉";
        titleSuffix = "Bronze Član";
    }

    int sledeciBodovi = 0;
    String sledeciStatus = "";
    if (poeni < 10) {
        sledeciBodovi = 10 - poeni;
        sledeciStatus = "Bronze Član";
    } else if (poeni < 20) {
        sledeciBodovi = 20 - poeni;
        sledeciStatus = "Silver Član";
    } else if (poeni < 30) {
        sledeciBodovi = 30 - poeni;
        sledeciStatus = "Gold Član";
    } else if (poeni < 50) {
        sledeciBodovi = 50 - poeni;
        sledeciStatus = "VIP Član";
    }

    java.util.Calendar cal = java.util.Calendar.getInstance();
    int sat = cal.get(java.util.Calendar.HOUR_OF_DAY);
    String pozdrav = "Dobrodošli";
    String emoji = "👋";
    if (sat >= 6 && sat < 12) {
        pozdrav = "Dobro jutro";
        emoji = "🌅";
    } else if (sat >= 12 && sat < 17) {
        pozdrav = "Dobar dan";
        emoji = "☀️";
    } else if (sat >= 17 && sat < 22) {
        pozdrav = "Dobro veče";
        emoji = "🌆";
    } else {
        pozdrav = "Laku noć";
        emoji = "🌙";
    }
%>
<!DOCTYPE html>
<html lang="sr">
<head>
  <meta charset="UTF-8" />
  <title><%= titleSuffix %> - Ketering Servis</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@300;600;800&display=swap" rel="stylesheet">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Nunito', sans-serif;
      background: linear-gradient(to bottom right, #1f1f47, #3a3a6a);
      background-image: url('https://www.transparenttextures.com/patterns/stardust.png');
      color: #fff;
      min-height: 100vh;
      padding: 30px 20px;
      display: flex;
      align-items: center;
      justify-content: center;
      animation: fadeIn 1s ease;
    }

    @keyframes fadeIn {
      from { opacity: 0; transform: translateY(20px); }
      to { opacity: 1; transform: translateY(0); }
    }

    .container {
      max-width: 1000px;
      width: 100%;
      background: rgba(255, 255, 255, 0.07);
      backdrop-filter: blur(5px);
      border-radius: 20px;
      padding: 40px;
      box-shadow: 0 10px 30px rgba(0, 0, 0, 0.4);
    }

    .header {
      text-align: center;
      margin-bottom: 30px;
    }

    .header h1 {
      font-size: 2.2rem;
      color: #90caf9;
    }

    .status-badge {
  display: inline-block;
  margin-top: 10px;
  padding: 10px 18px;
  background-color: #1f1f47; 
  color: #90caf9; 
  border-radius: 30px;
  font-weight: 700;
  font-size: 1rem;
  box-shadow: 0 2px 10px rgba(0,0,0,0.4);
}

    .section {
      margin-top: 30px;
      background: rgba(255,255,255,0.1);
      padding: 25px;
      border-radius: 16px;
    }

    .section h2 {
      font-size: 1.5rem;
      margin-bottom: 15px;
      color: #90caf9;
    }

    .info p {
  margin: 8px 0;
  color: #1f1f47;
  background: rgba(255, 255, 255, 0.85);
  padding: 6px 12px;
  border-radius: 8px;
  font-weight: 600;
}

    .points-display {
      font-size: 2rem;
      font-weight: bold;
      color: #90caf9;
    }

    .progress-bar {
      background: rgba(255,255,255,0.2);
      border-radius: 12px;
      height: 22px;
      overflow: hidden;
      margin: 15px 0;
      box-shadow: inset 0 2px 6px rgba(0,0,0,0.3);
    }

    .progress-fill {
      background: linear-gradient(90deg, #64b5f6, #2196f3);
      height: 100%;
      animation: fillAnim 1.5s ease-out forwards;
    }

    @keyframes fillAnim {
      from { width: 0; }
      to { width: 100%; }
    }

    .menu {
      display: flex;
      justify-content: space-between;
      flex-wrap: wrap;
      margin-top: 30px;
      gap: 15px;
    }

    .menu a {
      background: #fff;
      color: #1f1f47;
      padding: 20px;
      border-radius: 12px;
      text-decoration: none;
      width: 30%;
      text-align: center;
      font-weight: 600;
      font-size: 1rem;
      box-shadow: 0 4px 10px rgba(0,0,0,0.2);
      transition: all 0.3s ease;
    }

    .menu a:hover {
      background: #e0f2fe;
      transform: translateY(-5px);
    }

    @media (max-width: 768px) {
      .menu a {
        width: 100%;
      }
    }
  </style>
</head>
<body>
  <div class="container">
    <div class="header">
      <h1><%= emoji %> <%= pozdrav %>, <%= korisnik.getIme() %>!</h1>
      <div class="status-badge"><%= statusEmoji %> <%= statusNaziv %></div>
    </div>

    <div class="section">
      <h2>👤 Vaši Podaci</h2>
      <div class="info">
        <p><strong>Ime i prezime:</strong> <%= korisnik.getIme() %> <%= korisnik.getPrezime() %></p>
        <p><strong>Email:</strong> <%= korisnik.getEmail() %></p>
        <p><strong>Korisničko ime:</strong> <%= korisnik.getKorisnickoime() %></p>
        <% if (korisnik.getTelefon() != 0) { %>
        <p><strong>Telefon:</strong> <%= korisnik.getTelefon() %></p>
        <% } %>
        <% if (korisnik.getGrad() != null && !korisnik.getGrad().isEmpty()) { %>
        <p><strong>Grad:</strong> <%= korisnik.getGrad() %></p>
        <% } %>
        <% if (korisnik.getAdresa() != null && !korisnik.getAdresa().isEmpty()) { %>
        <p><strong>Adresa:</strong> <%= korisnik.getAdresa() %></p>
        <% } %>
      </div>
    </div>

    <div class="section">
      <h2>🎯 Loyalty Program</h2>
      <div class="points-display"><%= poeni %> bodova</div>
      <% if (popust > 0) { %>
      <p>Trenutni popust: <strong><%= popust %>%</strong></p>
      <% } %>
      <% if (sledeciBodovi > 0) {
        int trenutniMin = 0;
        int sledeciMax = 10;
        if (poeni >= 10) { trenutniMin = 10; sledeciMax = 20; }
        if (poeni >= 20) { trenutniMin = 20; sledeciMax = 30; }
        if (poeni >= 30) { trenutniMin = 30; sledeciMax = 50; }
        int progress = (int)(((double)(poeni - trenutniMin) / (sledeciMax - trenutniMin)) * 100);
      %>
        <p>Do statusa <%= sledeciStatus %> vam nedostaje <%= sledeciBodovi %> bodova.</p>
        <div class="progress-bar">
          <div class="progress-fill" style="width: <%= progress %>%"></div>
        </div>
      <% } else { %>
        <p>🎉 Dostigli ste maksimalan nivo!</p>
      <% } %>
    </div>

    <div class="menu">
      <a href="novaPorudzbina.jsp">🍽️ Nova Porudžbina</a>
      <a href="mojePorudzbine.jsp">📋 Moje Porudžbine</a>
      <a href="mojProfil.jsp">👤 Moj Profil</a>
     <a href="LogoutServlet" class="logout-btn" title="Odjava">🚪 Odjava</a>
    </div>
  </div>
</body>
</html>
