package servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import models.Korisnik;

@WebServlet("/IskoristiPopustServlet")
public class IskoristiPopustServlet extends HttpServlet {

    String DB_URL = "jdbc:mysql://localhost:3306/ketering?useSSL=false&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "Plazmica123!";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        Korisnik korisnik = (Korisnik) (session != null ? session.getAttribute("ulogovaniKorisnik") : null);

        if (korisnik == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String porudzbinaIdStr = request.getParameter("porudzbinaId");
        if (porudzbinaIdStr == null) {
            response.sendRedirect("mojePorudzbine.jsp?msg=greska_id");
            return;
        }

        int porudzbinaId;
        try {
            porudzbinaId = Integer.parseInt(porudzbinaIdStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("mojePorudzbine.jsp?msg=greska_id");
            return;
        }

        int poeni = korisnik.getBrojPoena();
        int popust = 0;

        if (poeni >= 50) {
            popust = 25;
        } else if (poeni >= 30) {
            popust = 20;
        } else if (poeni >= 20) {
            popust = 15;
        } else if (poeni >= 10) {
            popust = 10;
        } else {
            
            response.sendRedirect("mojePorudzbine.jsp?msg=nema_popusta");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ServletException("MySQL Driver nije pronađen.", e);
        }

        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {

            
            String sqlSelect = "SELECT ukupna_cena FROM porudzbine WHERE id = ? AND korisnik_id = ?";
            double staraCena = 0;

            try (PreparedStatement ps = conn.prepareStatement(sqlSelect)) {
                ps.setInt(1, porudzbinaId);
                ps.setInt(2, korisnik.getId());
                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        staraCena = rs.getDouble("ukupna_cena");
                    } else {
                        response.sendRedirect("mojePorudzbine.jsp?msg=nema_porudzbine");
                        return;
                    }
                }
            }

            
            double novaCena = staraCena * (1 - popust / 100.0);

            
            String sqlUpdateCena = "UPDATE porudzbine SET ukupna_cena = ? WHERE id = ?";
            try (PreparedStatement ps = conn.prepareStatement(sqlUpdateCena)) {
                ps.setDouble(1, novaCena);
                ps.setInt(2, porudzbinaId);
                ps.executeUpdate();
            }

            
            String sqlResetPoeni = "UPDATE korisnici SET broj_poena = 0 WHERE id = ?";
            try (PreparedStatement ps = conn.prepareStatement(sqlResetPoeni)) {
                ps.setInt(1, korisnik.getId());
                ps.executeUpdate();
            }

            
            korisnik.setBrojPoena(0);
            session.setAttribute("ulogovaniKorisnik", korisnik);

            response.sendRedirect("mojePorudzbine.jsp?msg=popust_iskoriscen");

        } catch (SQLException e) {
            throw new ServletException("Greška prilikom iskoriscavanja popusta: " + e.getMessage(), e);
        }
    }
}
