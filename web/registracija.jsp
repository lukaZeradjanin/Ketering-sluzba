<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="sr">
<head>
  <meta charset="UTF-8" />
  <title>Registracija</title>
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <link href="https://fonts.googleapis.com/css2?family=Nunito:wght@400;700&display=swap" rel="stylesheet">
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      font-family: 'Nunito', sans-serif;
      background: linear-gradient(to bottom right, #1f1f47, #3a3a6a);
      color: #fff;
      min-height: 100vh;
      display: flex;
      align-items: center;
      justify-content: center;
      padding: 40px 20px;
      background-image: url('https://www.transparenttextures.com/patterns/stardust.png');
    }

    .container {
      background: rgba(255, 255, 255, 0.07);
      border-radius: 16px;
      padding: 60px 40px;
      max-width: 420px;
      width: 100%;
      box-shadow: 0 10px 30px rgba(0,0,0,0.4);
      text-align: center;
      position: relative;
    }

    h2 {
      font-size: 2.2rem;
      margin-bottom: 30px;
      color: #90caf9;
    }

    form input[type="text"],
    form input[type="password"],
    form input[type="email"] {
      width: 100%;
      padding: 14px;
      margin-bottom: 20px;
      border: 1px solid rgba(255,255,255,0.4);
      border-radius: 10px;
      background-color: rgba(255,255,255,0.85);
      color: #1f1f47;
      font-size: 1rem;
      outline: none;
      transition: background-color 0.3s ease, border 0.3s ease;
    }

    form input::placeholder {
      color: #555;
    }

    form input:focus {
      border: 1px solid #90caf9;
      background-color: #ffffff;
    }

    button {
      width: 100%;
      padding: 14px;
      background-color: #90caf9;
      color: #1f1f47;
      font-weight: bold;
      border: none;
      border-radius: 10px;
      font-size: 1.1rem;
      cursor: pointer;
      transition: all 0.3s ease;
      box-shadow: 0 4px 10px rgba(0,0,0,0.2);
    }

    button:hover {
      background-color: #64b5f6;
      transform: translateY(-2px);
    }

    .modal {
      display: none;
      position: fixed;
      z-index: 10;
      left: 0;
      top: 0;
      width: 100%;
      height: 100%;
      background-color: rgba(0,0,0,0.5);
      backdrop-filter: blur(3px);
    }

    .modal-content {
      background-color: rgba(255,255,255,0.95);
      color: #1f1f47;
      margin: 15% auto;
      padding: 30px;
      width: 400px;
      border-radius: 16px;
      box-shadow: 0 8px 30px rgba(0,0,0,0.3);
      text-align: center;
      position: relative;
    }

    .modal-content.success { border-left: 6px solid #4caf50; }
    .modal-content.error { border-left: 6px solid #dc3545; }
    .modal-content.warning { border-left: 6px solid #ffc107; }

    .modal-content h3 {
      font-size: 1.8rem;
      margin-bottom: 10px;
    }

    .modal-content p {
      font-size: 1.1rem;
    }

    .modal-content button {
      margin-top: 20px;
      padding: 10px 25px;
      background-color: #1f1f47;
      color: #fff;
      border: none;
      border-radius: 10px;
      font-weight: bold;
      cursor: pointer;
      transition: background-color 0.3s ease;
    }

    .modal-content button:hover {
      background-color: #303067;
    }

    .close {
      position: absolute;
      top: 10px;
      right: 20px;
      font-size: 24px;
      font-weight: bold;
      cursor: pointer;
      color: #555;
    }

    @media (max-width: 480px) {
      .container, .modal-content {
        width: 90%;
        padding: 30px 20px;
      }

      h2, .modal-content h3 {
        font-size: 1.6rem;
      }
    }
  </style>
</head>
<body>

<div class="container">
  <h2>Registracija</h2>

  <form action="<%= request.getContextPath() %>/RegistrujServlet" method="post">
    <input type="text" name="username" placeholder="Korisničko ime" required>
    <input type="password" name="password" placeholder="Lozinka" required>
    <input type="text" name="ime" placeholder="Ime" required>
    <input type="text" name="prezime" placeholder="Prezime" required>
    <input type="email" name="email" placeholder="Email" required>
    <input type="text" name="phone" placeholder="Telefon" required>
    <input type="text" name="address" placeholder="Adresa" required>
    <input type="text" name="country" placeholder="Država" required>
    <input type="text" name="city" placeholder="Grad" required>
    <input type="text" name="zip" placeholder="Poštanski broj" required>
    <button type="submit">Registruj se</button>
  </form>
</div>

<%
    String msg = request.getParameter("msg");
    String modalClass = "";
    String modalTitle = "";
    String modalText = "";

    if ("success".equals(msg)) {
        modalClass = "success";
        modalTitle = "Uspešno!";
        modalText = "Registracija je uspešno završena.";
    } else if ("exists".equals(msg)) {
        modalClass = "error";
        modalTitle = "Greška!";
        modalText = "Korisničko ime je već zauzeto.";
    } else if ("empty".equals(msg)) {
        modalClass = "warning";
        modalTitle = "Upozorenje!";
        modalText = "Korisničko ime ne sme biti prazno.";
    } else if ("invalid_ime".equals(msg)) {
        modalClass = "warning";
        modalTitle = "Upozorenje!";
        modalText = "Ime mora početi velikim slovom i ne sme biti prazno.";
    } else if ("invalid_prezime".equals(msg)) {
        modalClass = "warning";
        modalTitle = "Upozorenje!";
        modalText = "Prezime mora početi velikim slovom i ne sme biti prazno.";
    } else if ("error_number".equals(msg)) {
        modalClass = "error";
        modalTitle = "Greška!";
        modalText = "Telefon i poštanski broj moraju biti brojevi.";
    } else if ("error_driver".equals(msg)) {
        modalClass = "error";
        modalTitle = "Greška!";
        modalText = "Greška u konekciji sa drajverom baze.";
    } else if ("error_sql".equals(msg)) {
        modalClass = "error";
        modalTitle = "Greška!";
        modalText = "Greška u bazi podataka.";
    }

    if (!modalClass.isEmpty()) {
%>
<div class="modal" style="display: block;">
  <div class="modal-content <%= modalClass %>">
    <span class="close" onclick="document.querySelector('.modal').style.display='none'">&times;</span>
    <h3><%= modalTitle %></h3>
    <p><%= modalText %></p>
    <button onclick="document.querySelector('.modal').style.display='none'">Zatvori</button>
  </div>
</div>
<% } %>

</body>
</html>
