<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="sr">
<head>
    <meta charset="UTF-8" />
    <title>Login</title>
    <meta name="viewport" content="width=device-width, initial-scale=1" />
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
    form input[type="password"] {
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

  <div class="floating-circle circle1"></div>
  <div class="floating-circle circle2"></div>

  <div class="container">
    <h2>Login</h2>

    <form action="LoginServlet" method="post">
        <input type="text" name="korisnickoime" placeholder="Korisničko ime" required />
        <input type="password" name="lozinka" placeholder="Lozinka" required />
        <button type="submit">Uloguj se</button>
    </form>
  </div>

<%
    String msg = request.getParameter("msg");
%>

<div id="modal" class="modal" style="display: <%= (msg != null) ? "block" : "none" %>;">
    <div class="modal-content <%= msg %>">
        <span class="close" onclick="closeModal()">&times;</span>
        <%
            if ("success".equals(msg)) {
        %>
            <h3>Success</h3>
            <p>Uspešno ste se ulogovali kao klijent.</p>
        <%
            } else if ("error".equals(msg)) {
        %>
            <h3>Error</h3>
            <p>Neispravno korisničko ime ili lozinka! Pokušajte ponovo.</p>
        <%
            } else if ("empty".equals(msg)) {
        %>
            <h3>Warning</h3>
            <p>Morate uneti korisničko ime i lozinku.</p>
        <%
            } else if ("registration_success".equals(msg)) {
        %>
            <h3>Success</h3>
            <p>Uspešno ste se registrovali! Možete se ulogovati.</p>
        <%
            }
        %>
        <button onclick="closeModal()">OK</button>
    </div>
</div>

<script>
  function closeModal() {
    document.getElementById('modal').style.display = 'none';
    window.history.replaceState({}, document.title, window.location.pathname);
  }
</script>

</body>
</html>
