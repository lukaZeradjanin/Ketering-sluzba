<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.sql.*, java.util.*, models.Korisnik" %>

<%
    Korisnik korisnik = (Korisnik) session.getAttribute("ulogovaniKorisnik");
    if (korisnik == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    
    String DB_URL = "jdbc:mysql://localhost:3306/ketering?useSSL=false&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "Plazmica123!";

    List<Map<String, Object>> porudzbine = new ArrayList<>();
    
    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
        String sql = "SELECT id, datum, ukupna_cena, status FROM porudzbine WHERE korisnik_id = ? ORDER BY datum DESC";
        PreparedStatement ps = conn.prepareStatement(sql);
        ps.setInt(1, korisnik.getId());
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            Map<String, Object> p = new HashMap<>();
            p.put("id", rs.getInt("id"));
            p.put("datum", rs.getTimestamp("datum"));
            p.put("ukupna_cena", rs.getDouble("ukupna_cena"));
            p.put("status", rs.getString("status"));
            porudzbine.add(p);
        }
        rs.close();
        ps.close();
        conn.close();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>

<!DOCTYPE html>
<html lang="sr">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Moje Porudžbine</title>
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@300;600;800&display=swap" rel="stylesheet">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }
    body {
      font-family: 'Nunito', sans-serif;
      background: linear-gradient(to bottom right, #667eea, #764ba2);
      color: #222;
      min-height: 100vh;
      padding: 40px 20px;
      background-image: url('https://www.transparenttextures.com/patterns/stardust.png');
    }
    .container {
      max-width: 900px;
      margin: auto;
      background: rgba(255, 255, 255, 0.85);
      border-radius: 16px;
      padding: 40px 60px;
      box-shadow: 0 10px 30px rgba(0,0,0,0.25);
      text-align: center;
    }
    h1 {
      font-size: 2.4rem;
      color: #667eea;
      margin-bottom: 30px;
      font-weight: 800;
      letter-spacing: 0.05em;
    }
    table {
      width: 100%;
      border-collapse: separate;
      border-spacing: 0 12px;
      margin-bottom: 30px;
    }
    thead th {
      color: #764ba2;
      font-weight: 700;
      font-size: 1.1rem;
      padding: 12px 15px;
      text-align: center;
      border-bottom: 2px solid #667eea;
    }
    tbody tr {
      background: #f3f4f6;
      box-shadow: 0 2px 5px rgba(0,0,0,0.1);
      border-radius: 10px;
    }
    tbody tr td {
      padding: 15px 10px;
      text-align: center;
      font-weight: 600;
      color: #333;
    }
    tbody tr:hover {
      background: #e0e7ff;
      box-shadow: 0 4px 10px rgba(102,126,234,0.3);
      cursor: default;
    }
    .btn-back {
      display: inline-block;
      background: #667eea;
      color: white;
      padding: 14px 40px;
      border-radius: 30px;
      text-decoration: none;
      font-weight: 700;
      box-shadow: 0 6px 20px rgba(102,126,234,0.5);
      transition: background-color 0.3s ease;
      user-select: none;
    }
    .btn-back:hover {
      background: #5561c9;
    }
    .btn-action {
      margin-left: 12px;
      padding: 9px 20px;
      border-radius: 30px;
      border: none;
      font-weight: 700;
      cursor: pointer;
      transition: background-color 0.3s ease, box-shadow 0.3s ease;
      color: white;
      font-size: 0.95rem;
      user-select: none;
      box-shadow: 0 3px 10px rgba(0,0,0,0.15);
      display: inline-flex;
      align-items: center;
      gap: 6px;
      font-family: 'Nunito', sans-serif;
    }
    .btn-cancel {
      background-color: #ef4444;
      box-shadow: 0 6px 15px rgba(239, 68, 68, 0.5);
    }
    .btn-cancel:hover {
      background-color: #dc2626;
      box-shadow: 0 8px 20px rgba(220, 38, 38, 0.7);
    }
    .btn-discount {
      background-color: #22c55e;
      box-shadow: 0 6px 15px rgba(34, 197, 94, 0.5);
    }
    .btn-discount:hover {
      background-color: #16a34a;
      box-shadow: 0 8px 20px rgba(22, 163, 74, 0.7);
    }
    .msg-box {
      background: #e0e7ff;
      color: #1e293b;
      font-weight: 700;
      padding: 15px 20px;
      margin-bottom: 25px;
      border-radius: 12px;
      box-shadow: 0 5px 15px rgba(102,126,234,0.3);
      user-select: none;
    }
  </style>
</head>
<body>
  <div class="container">
    <h1>📋 Moje Porudžbine</h1>

    <% 
      String msg = request.getParameter("msg");
      if (msg != null) {
    %>
      <div class="msg-box">
        <%
          switch (msg) {
            case "discount_applied": out.print("Popust je uspešno iskorišćen!"); break;
            case "no_discount": out.print("Nemate dovoljno poena za popust."); break;
            case "order_not_found": out.print("Porudžbina nije pronađena."); break;
            case "error": out.print("Došlo je do greške. Pokušajte ponovo."); break;
          }
        %>
      </div>
    <% } %>

    <table>
      <thead>
        <tr>
          <th>ID</th>
          <th>Datum</th>
          <th>Ukupna cena (RSD)</th>
          <th>Status</th>
        </tr>
      </thead>
      <tbody>
        <% if (porudzbine.isEmpty()) { %>
          <tr>
            <td colspan="4" style="color:#555; font-weight: 600;">Nemate nijednu porudžbinu.</td>
          </tr>
        <% } else {
          for (Map<String, Object> p : porudzbine) { %>
            <tr>
              <td><%= p.get("id") %></td>
              <td><%= new java.text.SimpleDateFormat("dd.MM.yyyy HH:mm").format((java.util.Date) p.get("datum")) %></td>
              <td><%= String.format("%.2f", p.get("ukupna_cena")) %></td>
              <td>
                <%= p.get("status") %>
                <% if ("u toku".equals(p.get("status"))) { %>
                  <form method="post" action="OtkaziPorudzbinuServlet" style="display:inline;">
                    <input type="hidden" name="porudzbinaId" value="<%= p.get("id") %>" />
                    <button type="submit" class="btn-action btn-cancel" title="Otkaži porudžbinu">🛑 Otkaži</button>
                  </form>

                  <form method="post" action="IskoristiPopustServlet" style="display:inline;">
                    <input type="hidden" name="porudzbinaId" value="<%= p.get("id") %>" />
                    <button type="submit" class="btn-action btn-discount" title="Iskoristi poene">💎 Iskoristi poene</button>
                  </form>
                <% } %>
              </td>
            </tr>
        <%  }
        } %>
      </tbody>
    </table>

    <a href="pocetna.jsp" class="btn-back">⬅ Nazad na Početnu</a>
  </div>
</body>
</html>
