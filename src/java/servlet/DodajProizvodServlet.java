package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/DodajProizvodServlet")
public class DodajProizvodServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    String DB_URL = "jdbc:mysql://localhost:3306/ketering?useSSL=false&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "Plazmica123!";

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("ulogovaniKorisnik") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String naziv = request.getParameter("naziv");
        String tip = request.getParameter("tip");
        String cenaStr = request.getParameter("cena");
        String poeniStr = request.getParameter("poeni");

        if (naziv == null || tip == null || cenaStr == null || poeniStr == null ||
            naziv.trim().isEmpty() || tip.trim().isEmpty() || cenaStr.trim().isEmpty() || poeniStr.trim().isEmpty()) {
            session.setAttribute("poruka", "Sva polja su obavezna.");
            response.sendRedirect("DodajProizvod.jsp");
            return;
        }

        double cena;
        int poeni;
        try {
            cena = Double.parseDouble(cenaStr);
            poeni = Integer.parseInt(poeniStr);
        } catch (NumberFormatException e) {
            session.setAttribute("poruka", "Neispravan format brojeva.");
            response.sendRedirect("DodajProizvod.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
                String sql = "INSERT INTO proizvodi (naziv, tip, cena, poeni) VALUES (?, ?, ?, ?)";
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setString(1, naziv);
                    stmt.setString(2, tip);
                    stmt.setDouble(3, cena);
                    stmt.setInt(4, poeni);
                    stmt.executeUpdate();
                }
            }

            session.setAttribute("poruka", "Proizvod uspešno dodat.");
            response.sendRedirect("UpravljajProizvodima.jsp");
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("poruka", "Greška prilikom dodavanja proizvoda: " + e.getMessage());
            response.sendRedirect("DodajProizvod.jsp");
        }
    }
}
