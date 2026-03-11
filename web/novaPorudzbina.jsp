<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*, java.util.*" %>
<%@ page import="models.Korisnik" %>
<%
    Korisnik korisnik = (Korisnik) session.getAttribute("ulogovaniKorisnik");
    if (korisnik == null) {
        response.sendRedirect("login.jsp");
        return;
    }

    String DB_URL = "jdbc:mysql://localhost:3306/ketering?useSSL=false&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "Plazmica123!";

    List<Map<String, Object>> meni = new ArrayList<>();
    String poruka = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
            String sql = "SELECT id, naziv, tip, cena, poeni FROM proizvodi";
            try (PreparedStatement stmt = conn.prepareStatement(sql);
                 ResultSet rs = stmt.executeQuery()) {

                while (rs.next()) {
                    Map<String, Object> p = new HashMap<>();
                    p.put("id", rs.getInt("id"));
                    p.put("naziv", rs.getString("naziv"));
                    p.put("tip", rs.getString("tip"));
                    p.put("cena", rs.getDouble("cena"));
                    p.put("poeni", rs.getInt("poeni"));
                    meni.add(p);
                }
            }
        }
    } catch (Exception e) {
        poruka = "Greška pri učitavanju proizvoda iz baze: " + e.getMessage();
    }
%>

<!DOCTYPE html>
<html lang="sr">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Nova Porudžbina</title>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@300;600;800&display=swap" rel="stylesheet" />
  <style>
    body {
      font-family: 'Nunito', sans-serif;
      background: linear-gradient(to bottom right, #1f1f47, #3a3a6a);
      color: white;
      min-height: 100vh;
      margin: 0;
      padding: 40px 20px;
      background-image: url('https://www.transparenttextures.com/patterns/stardust.png');
    }
    .container {
      max-width: 700px;
      margin: auto;
      background: rgba(255, 255, 255, 0.07);
      border-radius: 16px;
      padding: 40px 50px;
      box-shadow: 0 10px 30px rgba(0,0,0,0.4);
      text-align: center;
      position: relative;
    }
    h1 {
      font-size: 2.2rem;
      margin-bottom: 25px;
      font-weight: 800;
      color: #90caf9;
      letter-spacing: 0.05em;
    }
    .poruka {
      color: #ff6b6b;
      margin-bottom: 20px;
      font-weight: 600;
      text-align: center;
    }
    .proizvod {
      background: rgba(255, 255, 255, 0.15);
      border-radius: 12px;
      padding: 15px 20px;
      margin-bottom: 15px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 15px;
      color: #1f1f47;
      font-weight: 600;
    }
    .proizvod label {
      flex-grow: 1;
      cursor: pointer;
      user-select: none;
    }
    input[type=checkbox] {
      width: 18px;
      height: 18px;
      cursor: pointer;
      accent-color: #667eea;
      flex-shrink: 0;
    }
    input[type=number] {
      width: 70px;
      padding: 6px 8px;
      border-radius: 10px;
      border: 1px solid rgba(31,31,71,0.7);
      outline: none;
      font-size: 14px;
      font-weight: 600;
      text-align: center;
      transition: border-color 0.3s ease;
    }
    input[type=number]::placeholder {
      color: #555;
      font-weight: normal;
    }
    input[type=number]:focus {
      border-color: #90caf9;
      background-color: #fff;
      color: #1f1f47;
    }
    input[type=submit] {
      background-color: #90caf9;
      border: none;
      color: #1f1f47;
      padding: 14px 35px;
      font-size: 18px;
      font-weight: 700;
      cursor: pointer;
      border-radius: 30px;
      box-shadow: 0 6px 20px rgba(144,202,249,0.5);
      transition: background-color 0.3s ease, transform 0.3s ease;
      display: block;
      margin: 25px auto 0 auto;
      user-select: none;
    }
    input[type=submit]:hover {
      background-color: #64b5f6;
      transform: translateY(-2px);
    }
    .btn-back {
      display: inline-block;
      margin-top: 20px;
      color: white;
      text-decoration: none;
      font-weight: 700;
      padding: 12px 30px;
      border-radius: 30px;
      background: #5561c9;
      box-shadow: 0 4px 15px rgba(85,97,201,0.6);
      transition: background 0.3s ease;
    }
    .btn-back:hover {
      background: #4452a3;
    }
    @media (max-width: 480px) {
      .container {
        padding: 30px 25px;
      }
      .proizvod {
        flex-direction: column;
        align-items: flex-start;
      }
      input[type=number] {
        width: 100%;
        margin-top: 8px;
      }
    }
  </style>
</head>
<body>
  <div class="container">
    <h1>🍽️ Napravite novu porudžbinu</h1>

    <% if (poruka != null) { %>
      <div class="poruka"><%= poruka %></div>
    <% } %>

    <% if (meni.isEmpty()) { %>
      <p style="color:#90caf9; text-align:center;">Nema dostupnih proizvoda u meniju.</p>
    <% } else { %>
      <form action="NovaPorudzbinaServlet" method="post">
        <% for (Map<String, Object> p : meni) { %>
          <div class="proizvod">
            <input type="checkbox" name="proizvodi" value="<%= p.get("id") %>" id="proizvod_<%= p.get("id") %>">
            <label for="proizvod_<%= p.get("id") %>">
              <%= p.get("naziv") %> (<%= p.get("tip") %>) - <%= String.format("%.2f", p.get("cena")) %> RSD - <%= p.get("poeni") %> poena
            </label>
            <input type="number" name="kolicina_<%= p.get("id") %>" min="1" placeholder="Količina">
          </div>
        <% } %>
        <input type="submit" value="Naruči" />
      </form>
    <% } %>

    <a href="pocetna.jsp" class="btn-back">⬅ Nazad na Početnu</a>
  </div>
</body>
</html>
