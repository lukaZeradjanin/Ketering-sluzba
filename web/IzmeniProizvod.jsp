<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="models.Korisnik" %>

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
    <title>Izmeni proizvod</title>
    <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@300;600;800&display=swap" rel="stylesheet" />
    <style>
        body {
            font-family: 'Nunito', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            padding: 40px 20px;
            color: #222222; 
            background-image: url('https://www.transparenttextures.com/patterns/stardust.png');
            min-height: 100vh;
        }
        .container {
            max-width: 450px;
            margin: auto;
            background: rgba(255, 255, 255, 0.9); 
            border-radius: 20px;
            padding: 30px 35px;
            box-shadow: 0 8px 32px rgba(0,0,0,0.12);
            backdrop-filter: blur(12px);
            color: #222222; 
        }
        h2 {
            font-weight: 800;
            font-size: 2rem;
            margin-bottom: 25px;
            color: #1f2937;
            text-align: center;
            letter-spacing: 0.05em;
        }
        label {
            display: block;
            margin-top: 18px;
            font-weight: 700;
            color: #374151;
        }
        input[type="text"], input[type="number"] {
            width: 100%;
            padding: 10px 14px;
            margin-top: 8px;
            border-radius: 10px;
            border: 1.8px solid #667eea;
            font-size: 1rem;
            font-weight: 600;
            color: #1e293b; 
            background: #f9fafb;
            transition: border-color 0.3s ease, box-shadow 0.3s ease;
        }
        input[type="text"]:focus,
        input[type="number"]:focus {
            outline: none;
            border-color: #4c51bf;
            box-shadow: 0 0 8px #4c51bf;
            background: white;
        }
        button {
            margin-top: 30px;
            width: 100%;
            padding: 14px 0;
            background-color: #22c55e; 
            border: none;
            border-radius: 12px;
            font-weight: 700;
            color: white;
            cursor: pointer;
            font-size: 1.15rem;
            box-shadow: 0 6px 18px rgba(34, 197, 94, 0.5);
            transition: background-color 0.3s ease, box-shadow 0.3s ease;
            user-select: none;
        }
        button:hover {
            background-color: #16a34a;
            box-shadow: 0 8px 25px rgba(22, 163, 74, 0.7);
        }
        a.back {
            display: inline-block;
            margin-top: 22px;
            color: #4338ca; 
            font-weight: 700;
            text-decoration: none;
            text-align: center;
            width: 100%;
            user-select: none;
            transition: color 0.3s ease;
        }
        a.back:hover {
            color: #2563eb;
            text-decoration: underline;
        }
    </style>
</head>
<body>
<div class="container">
    <h2>Izmeni proizvod</h2>

    <form action="IzmeniProizvodServlet" method="post">
        <input type="hidden" name="id" value="<%= request.getAttribute("id") %>" />

        <label for="naziv">Naziv:</label>
        <input type="text" id="naziv" name="naziv" required value="<%= request.getAttribute("naziv") %>" />

        <label for="tip">Tip:</label>
        <input type="text" id="tip" name="tip" required value="<%= request.getAttribute("tip") %>" />

        <label for="cena">Cena (RSD):</label>
        <input type="number" step="0.01" id="cena" name="cena" required value="<%= request.getAttribute("cena") %>" />

        <label for="poeni">Poeni:</label>
        <input type="number" id="poeni" name="poeni" required value="<%= request.getAttribute("poeni") %>" />

        <button type="submit">Sačuvaj izmene</button>
    </form>

    <a href="UpravljajProizvodima.jsp" class="back">⬅ Nazad na upravljanje proizvodima</a>
</div>
</body>
</html>
