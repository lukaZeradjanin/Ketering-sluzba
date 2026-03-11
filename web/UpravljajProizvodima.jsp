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

    List<Map<String, Object>> proizvodi = new ArrayList<>();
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
                    proizvodi.add(p);
                }
            }
        }
    } catch (Exception e) {
        poruka = "Greška pri učitavanju proizvoda: " + e.getMessage();
    }

    String pocetnaStranica = "login.jsp"; 
    if (korisnik != null) {
        if ("Administrator".equalsIgnoreCase(korisnik.getRola())) {
            pocetnaStranica = "Admin.jsp";
        } else if ("Moderator".equalsIgnoreCase(korisnik.getRola())) {
            pocetnaStranica = "Moderator.jsp";
        } else {
            pocetnaStranica = "pocetna.jsp";
        }
    }
%>

<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8">
    <title>Upravljaj proizvodima</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@300;600;800&display=swap" rel="stylesheet" />
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: 'Nunito', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 40px 20px;
            background-image: url('https://www.transparenttextures.com/patterns/stardust.png');
            color: #222222; 
        }

        .container {
            max-width: 1000px;
            margin: auto;
            background: rgba(255, 255, 255, 0.9); 
            border-radius: 20px;
            padding: 40px 30px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.15);
            backdrop-filter: blur(12px);
            color: #222222; 
        }

        h1 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 2.4rem;
            font-weight: 800;
            color: #1f2937; 
            letter-spacing: 0.05em;
        }

        .poruka {
            background-color: #fee2e2; 
            padding: 12px 20px;
            border-radius: 12px;
            margin-bottom: 20px;
            text-align: center;
            font-weight: 700;
            color: #b91c1c; 
            box-shadow: 0 0 10px rgba(185,28,28,0.4);
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: #f9fafb;
            border-radius: 12px;
            overflow: hidden;
            color: #1f2937; 
            font-weight: 600;
        }

        th, td {
            padding: 14px 12px;
            text-align: center;
            border-bottom: 1px solid #e5e7eb;
        }

        th {
            background: #4338ca;
            color: #f9fafb; 
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        tr:hover td {
            background: #c7d2fe; 
            color: #1e293b; 
        }

        .button {
            display: inline-block;
            padding: 8px 16px;
            border-radius: 8px;
            font-weight: 700;
            text-decoration: none;
            transition: all 0.3s ease;
            user-select: none;
            cursor: pointer;
        }

        .edit {
            background-color: #22c55e; 
            color: white;
        }
        .edit:hover {
            background-color: #16a34a;
        }

        .delete {
            background-color: #ef4444; 
            color: white;
        }
        .delete:hover {
            background-color: #b91c1c;
        }

        .action-buttons a {
            margin: 0 5px;
        }

        .nav-btn {
            display: inline-block;
            margin-top: 30px;
            padding: 12px 25px;
            border-radius: 25px;
            font-weight: 700;
            text-decoration: none;
            background-color: #3b82f6; 
            color: white;
            transition: background 0.3s ease;
            box-shadow: 0 5px 20px rgba(59, 130, 246, 0.3);
            user-select: none;
        }

        .nav-btn:hover {
            background-color: #2563eb;
        }

        @media (max-width: 768px) {
            table, thead, tbody, th, td, tr {
                display: block;
            }

            th {
                display: none;
            }

            td {
                padding: 12px 10px;
                border: none;
                border-bottom: 1px solid #e5e7eb;
                position: relative;
            }

            td:before {
                content: attr(data-label);
                font-weight: 700;
                color: #4b5563; 
                position: absolute;
                left: 10px;
                top: 12px;
                font-size: 0.9rem;
                text-transform: uppercase;
                letter-spacing: 0.04em;
            }
        }
    </style>
    <script>
        function confirmDelete(naziv) {
            return confirm('Da li ste sigurni da želite da obrišete proizvod "' + naziv + '"?');
        }
    </script>
</head>
<body>

<div class="container">
    <h1>🧾 Upravljanje Proizvodima</h1>

    <% if (poruka != null) { %>
        <div class="poruka"><%= poruka %></div>
    <% } %>

    <% if (proizvodi.isEmpty()) { %>
        <p style="text-align:center; color: #334155;">Nema proizvoda za prikaz.</p>
    <% } else { %>
        <table>
            <thead>
            <tr>
                <th>ID</th>
                <th>Naziv</th>
                <th>Tip</th>
                <th>Cena (RSD)</th>
                <th>Poeni</th>
                <th>Akcije</th>
            </tr>
            </thead>
            <tbody>
            <% for (Map<String, Object> p : proizvodi) { %>
                <tr>
                    <td data-label="ID"><%= p.get("id") %></td>
                    <td data-label="Naziv"><%= p.get("naziv") %></td>
                    <td data-label="Tip"><%= p.get("tip") %></td>
                    <td data-label="Cena"><%= String.format("%.2f", p.get("cena")) %></td>
                    <td data-label="Poeni"><%= p.get("poeni") %></td>
                    <td data-label="Akcije" class="action-buttons">
                        <a href="IzmeniProizvodServlet?id=<%= p.get("id") %>" class="button edit">Izmeni</a>
                        <a href="ObrisiProizvodServlet?id=<%= p.get("id") %>"
                           onclick="return confirmDelete('<%= p.get("naziv") %>');"
                           class="button delete">Obriši</a>
                    </td>
                </tr>
            <% } %>
            </tbody>
        </table>
    <% } %>

    <div style="margin-top: 30px; text-align: center;">
        <a href="dodajProizvod.jsp" class="nav-btn" style="background-color:#22c55e;">+ Dodaj proizvod</a>
        <a href="<%= pocetnaStranica %>" class="nav-btn" style="background-color:#6b7280;">⬅ Nazad</a>
    </div>
</div>

</body>
</html>
