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

    List<Map<String, Object>> porudzbine = new ArrayList<>();
    String poruka = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
            String sql = "SELECT p.id, p.korisnik_id, p.datum, p.ukupna_cena, p.status, k.korisnickoime " +
                         "FROM porudzbine p JOIN korisnici k ON p.korisnik_id = k.id " +
                         "ORDER BY p.datum DESC";
            try (PreparedStatement stmt = conn.prepareStatement(sql);
                 ResultSet rs = stmt.executeQuery()) {

                while (rs.next()) {
                    Map<String, Object> porudzbina = new HashMap<>();
                    porudzbina.put("id", rs.getInt("id"));
                    porudzbina.put("korisnikId", rs.getInt("korisnik_id"));
                    porudzbina.put("datum", rs.getTimestamp("datum"));
                    porudzbina.put("ukupnaCena", rs.getDouble("ukupna_cena"));
                    porudzbina.put("status", rs.getString("status"));
                    porudzbina.put("korisnickoIme", rs.getString("korisnickoime"));
                    porudzbine.add(porudzbina);
                }
            }
        }
    } catch (Exception e) {
        poruka = "Greška pri učitavanju porudžbina: " + e.getMessage();
    }

    String pocetnaStranica = "pocetna.jsp";
    if ("Administrator".equalsIgnoreCase(korisnik.getRola())) {
        pocetnaStranica = "Admin.jsp";
    } else if ("Moderator".equalsIgnoreCase(korisnik.getRola())) {
        pocetnaStranica = "Moderator.jsp";
    }
%>

<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8" />
    <title>Upravljaj porudžbinama</title>
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@300;600;800&display=swap" rel="stylesheet" />
    <style>
        body {
            font-family: 'Nunito', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #222222;
            margin: 0;
            padding: 30px 20px;
            min-height: 100vh;
            background-image: url('https://www.transparenttextures.com/patterns/stardust.png');
        }
        .container {
            max-width: 1000px;
            margin: auto;
            background: rgba(255, 255, 255, 0.95);
            border-radius: 20px;
            padding: 35px 40px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.12);
            backdrop-filter: blur(14px);
            color: #222222;
        }
        h1 {
            text-align: center;
            margin-bottom: 30px;
            font-weight: 800;
            font-size: 2.4rem;
            letter-spacing: 0.07em;
            color: #374151;
        }
        .poruka {
            background-color: #fee2e2; 
            color: #b91c1c; 
            margin-bottom: 25px;
            font-weight: 700;
            text-align: center;
            border-radius: 10px;
            padding: 12px 20px;
            box-shadow: 0 2px 10px rgba(185, 28, 28, 0.3);
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 10px;
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 2px 12px rgba(0,0,0,0.05);
            background: #f9fafb;
        }
        th, td {
            border: 1px solid #e5e7eb;
            padding: 14px 20px;
            text-align: center;
            font-weight: 600;
            color: #374151;
        }
        th {
            background-color: #667eea;
            color: white;
            font-weight: 700;
        }
        a.button {
            padding: 8px 16px;
            border-radius: 10px;
            font-weight: 700;
            color: white;
            text-decoration: none;
            margin: 0 6px;
            user-select: none;
            display: inline-block;
            transition: background-color 0.3s ease, box-shadow 0.3s ease;
        }
        a.finish {
            background-color: #22c55e; 
            box-shadow: 0 6px 18px rgba(34, 197, 94, 0.5);
        }
        a.finish:hover {
            background-color: #16a34a;
            box-shadow: 0 8px 25px rgba(22, 163, 74, 0.7);
        }
        a.delete {
            background-color: #ef4444; 
            box-shadow: 0 6px 18px rgba(239, 68, 68, 0.5);
        }
        a.delete:hover {
            background-color: #dc2626;
            box-shadow: 0 8px 25px rgba(220, 38, 38, 0.7);
        }
        a.back {
            display: inline-block;
            margin-top: 28px;
            padding: 12px 28px;
            border-radius: 30px;
            font-weight: 700;
            text-decoration: none;
            background: #5561c9;
            color: white;
            box-shadow: 0 5px 20px rgba(85, 97, 201, 0.5);
            transition: background-color 0.3s ease, box-shadow 0.3s ease;
            user-select: none;
            text-align: center;
        }
        a.back:hover {
            background-color: #4452a3;
            box-shadow: 0 7px 25px rgba(68, 82, 163, 0.6);
        }

        @media (max-width: 768px) {
            table, thead, tbody, th, td, tr {
                display: block;
            }
            th {
                display: none;
            }
            td {
                padding: 12px 12px 12px 120px;
                position: relative;
                border: none;
                border-bottom: 1px solid #e5e7eb;
                text-align: left;
                font-weight: 600;
            }
            td:before {
                position: absolute;
                left: 16px;
                top: 12px;
                width: 100px;
                font-weight: 700;
                color: #6b7280;
                white-space: nowrap;
            }
            td:nth-of-type(1):before { content: "ID"; }
            td:nth-of-type(2):before { content: "Korisnik"; }
            td:nth-of-type(3):before { content: "Datum"; }
            td:nth-of-type(4):before { content: "Ukupna cena"; }
            td:nth-of-type(5):before { content: "Status"; }
            td:nth-of-type(6):before { content: "Akcije"; }
        }
    </style>
    <script>
        function confirmDelete(id) {
            return confirm('Da li ste sigurni da želite da obrišete porudžbinu sa ID ' + id + '?');
        }
        function confirmFinish(id) {
            return confirm('Završiti porudžbinu sa ID ' + id + '?');
        }
    </script>
</head>
<body>
<div class="container">
    <h1>📦 Upravljanje Porudžbinama</h1>

    <% if (poruka != null) { %>
        <div class="poruka"><%= poruka %></div>
    <% } %>

    <% if (porudzbine.isEmpty()) { %>
        <p style="text-align:center; font-weight: 600; color: #374151;">Nema porudžbina za prikaz.</p>
    <% } else { %>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Korisnik</th>
                    <th>Datum</th>
                    <th>Ukupna cena (RSD)</th>
                    <th>Status</th>
                    <th>Akcije</th>
                </tr>
            </thead>
            <tbody>
            <% for (Map<String, Object> p : porudzbine) {
                int id = (Integer) p.get("id");
                String status = (String) p.get("status");
            %>
                <tr>
                    <td><%= id %></td>
                    <td><%= p.get("korisnickoIme") %></td>
                    <td><%= p.get("datum") %></td>
                    <td><%= String.format("%.2f", p.get("ukupnaCena")) %></td>
                    <td><%= status %></td>
                    <td>
                        <% if ("otkazana".equalsIgnoreCase(status)) { %>
                            <a href="ObrisiPorudzbinuServlet?id=<%= id %>" class="button delete" onclick="return confirmDelete(<%= id %>);">Obriši</a>
                        <% } else if ("u toku".equalsIgnoreCase(status)) { %>
                            <a href="ZavrsiPorudzbinuServlet?id=<%= id %>" class="button finish" onclick="return confirmFinish(<%= id %>);">Završi</a>
                        <% } else { %>
                            -
                        <% } %>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    <% } %>

    <a href="<%= pocetnaStranica %>" class="back">⬅ Nazad na početnu</a>
</div>
</body>
</html>
