<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.sql.*, java.util.*" %>
<%@ page import="models.Korisnik" %>

<%
    Korisnik korisnik = (Korisnik) session.getAttribute("ulogovaniKorisnik");
    if (korisnik == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    if (!"Administrator".equalsIgnoreCase(korisnik.getRola())) {
        response.sendRedirect("Moderator.jsp");
        return;
    }

    String DB_URL = "jdbc:mysql://localhost:3306/ketering?useSSL=false&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "Plazmica123!";

    List<Map<String, Object>> korisnici = new ArrayList<>();
    String poruka = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
            String sql = "SELECT id, ime, prezime, email, korisnickoime, rola FROM korisnici WHERE rola <> 'Administrator'";
            try (PreparedStatement stmt = conn.prepareStatement(sql);
                 ResultSet rs = stmt.executeQuery()) {

                while (rs.next()) {
                    Map<String, Object> k = new HashMap<>();
                    k.put("id", rs.getInt("id"));
                    k.put("ime", rs.getString("ime"));
                    k.put("prezime", rs.getString("prezime"));
                    k.put("email", rs.getString("email"));
                    k.put("korisnickoime", rs.getString("korisnickoime"));
                    k.put("rola", rs.getString("rola"));
                    korisnici.add(k);
                }
            }
        }
    } catch (Exception e) {
        poruka = "Greška pri učitavanju korisnika: " + e.getMessage();
    }
%>

<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8" />
    <title>Admin panel - Upravljanje korisnicima</title>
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
        select {
            padding: 6px 8px;
            border-radius: 6px;
            border: none;
            font-weight: 600;
            background-color: #e0e7ff;
            color: #111827;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        select:hover, select:focus {
            background-color: #c7d2fe;
            outline: none;
        }
        .submit-btn {
            background-color: red;
            color: white;
            border: none;
            border-radius: 6px;
            padding: 6px 12px;
            cursor: pointer;
            font-weight: 600;
            transition: background-color 0.3s ease, box-shadow 0.3s ease;
        }
        .submit-btn:hover {
            background-color: #059669;
            box-shadow: 0 4px 12px rgba(5, 150, 105, 0.5);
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
        form {
            display: inline;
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
                color: #374151;
            }
            td:before {
                position: absolute;
                left: 16px;
                top: 12px;
                width: 110px;
                font-weight: 700;
                color: #6b7280;
                white-space: nowrap;
            }
            td:nth-of-type(1):before { content: "ID"; }
            td:nth-of-type(2):before { content: "Ime"; }
            td:nth-of-type(3):before { content: "Prezime"; }
            td:nth-of-type(4):before { content: "Email"; }
            td:nth-of-type(5):before { content: "Korisničko ime"; }
            td:nth-of-type(6):before { content: "Rola"; }
            td:nth-of-type(7):before { content: "Akcije"; }
        }
    </style>
</head>
<body>
<div class="container">
    <h1>👤 Upravljanje Korisnicima</h1>

    <% if (poruka != null) { %>
        <div class="poruka"><%= poruka %></div>
    <% } %>

    <% if (korisnici.isEmpty()) { %>
        <p style="text-align:center; font-weight: 600; color: #374151;">Nema korisnika za prikaz.</p>
    <% } else { %>
        <table>
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Ime</th>
                    <th>Prezime</th>
                    <th>Email</th>
                    <th>Korisničko ime</th>
                    <th>Rola</th>
                    <th>Akcije</th>
                </tr>
            </thead>
            <tbody>
                <% for (Map<String, Object> k : korisnici) { %>
                    <tr>
                        <td><%= k.get("id") %></td>
                        <td><%= k.get("ime") %></td>
                        <td><%= k.get("prezime") %></td>
                        <td><%= k.get("email") %></td>
                        <td><%= k.get("korisnickoime") %></td>
                        <td>
                            <form method="post" action="PromeniRoluServlet">
                                <input type="hidden" name="id" value="<%= k.get("id") %>" />
                                <select name="rola" onchange="this.form.submit()">
                                    <option value="Moderator" <%= "Moderator".equals(k.get("rola")) ? "selected" : "" %>>Moderator</option>
                                    <option value="Korisnik" <%= "Korisnik".equals(k.get("rola")) ? "selected" : "" %>>Korisnik</option>
                                </select>
                            </form>
                        </td>
                        <td>
                            <form method="post" action="ObrisiKorisnikaServlet" onsubmit="return confirm('Da li ste sigurni da želite da obrišete korisnika <%= k.get("korisnickoime") %>?');">
                                <input type="hidden" name="id" value="<%= k.get("id") %>" />
                                <button type="submit" class="submit-btn">Obriši</button>
                            </form>
                        </td>
                    </tr>
                <% } %>
            </tbody>
        </table>
    <% } %>

    <a href="Admin.jsp" class="back">⬅ Nazad na početnu</a>
</div>
</body>
</html>
