package servlet;

import java.io.IOException;
import java.sql.*;
import java.time.LocalDate;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import models.Korisnik;

@WebServlet("/NovaPorudzbinaServlet")
public class NovaPorudzbinaServlet extends HttpServlet {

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

        String[] proizvodiIds = request.getParameterValues("proizvodi");
        if (proizvodiIds == null || proizvodiIds.length == 0) {
            request.getSession().setAttribute("poruka", "Morate izabrati bar jedan proizvod.");
            response.sendRedirect("novaPorudzbina.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
        } catch (ClassNotFoundException e) {
            throw new ServletException("Nije pronađen MySQL driver.", e);
        }

        try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
            conn.setAutoCommit(false);  

            String insertPorudzbinaSql = "INSERT INTO porudzbine (korisnik_id, datum, ukupna_cena, status) VALUES (?, ?, ?, ?)";
            double ukupnaCena = 0;

            String getCenaSql = "SELECT cena, poeni FROM proizvodi WHERE id = ?";
            int ukupnoPoena = 0;

            
            String insertStavkaSql = "INSERT INTO stavke_porudzbine (porudzbina_id, proizvod_id, kolicina) VALUES (?, ?, ?)";

            
            for (String idStr : proizvodiIds) {
                int proizvodId = Integer.parseInt(idStr);
                String kolicinaStr = request.getParameter("kolicina_" + proizvodId);
                int kolicina = 1;
                try {
                    kolicina = Integer.parseInt(kolicinaStr);
                    if (kolicina < 1) kolicina = 1;
                } catch (Exception ignored) {}

                try (PreparedStatement psCena = conn.prepareStatement(getCenaSql)) {
                    psCena.setInt(1, proizvodId);
                    try (ResultSet rs = psCena.executeQuery()) {
                        if (rs.next()) {
                            double cena = rs.getDouble("cena");
                            int poeni = rs.getInt("poeni");
                            ukupnaCena += cena * kolicina;
                            ukupnoPoena += poeni * kolicina;
                        }
                    }
                }
            }

            LocalDate danas = LocalDate.now();

            int porudzbinaId = -1;
            try (PreparedStatement psInsert = conn.prepareStatement(insertPorudzbinaSql, Statement.RETURN_GENERATED_KEYS)) {
                psInsert.setInt(1, korisnik.getId());
                psInsert.setDate(2, java.sql.Date.valueOf(danas));
                psInsert.setDouble(3, ukupnaCena);
                psInsert.setString(4, "u toku");

                int affectedRows = psInsert.executeUpdate();
                if (affectedRows == 0) {
                    throw new SQLException("Neuspešno ubacivanje porudzbine.");
                }

                try (ResultSet generatedKeys = psInsert.getGeneratedKeys()) {
                    if (generatedKeys.next()) {
                        porudzbinaId = generatedKeys.getInt(1);
                    } else {
                        throw new SQLException("Neuspešno dobavljanje ID porudzbine.");
                    }
                }
            }

            
            try (PreparedStatement psInsertStavka = conn.prepareStatement(insertStavkaSql)) {
                for (String idStr : proizvodiIds) {
                    int proizvodId = Integer.parseInt(idStr);
                    String kolicinaStr = request.getParameter("kolicina_" + proizvodId);
                    int kolicina = 1;
                    try {
                        kolicina = Integer.parseInt(kolicinaStr);
                        if (kolicina < 1) kolicina = 1;
                    } catch (Exception ignored) {}

                    psInsertStavka.setInt(1, porudzbinaId);
                    psInsertStavka.setInt(2, proizvodId);
                    psInsertStavka.setInt(3, kolicina);
                    psInsertStavka.addBatch();
                }
                psInsertStavka.executeBatch();
            }

            
            String updatePoeniSql = "UPDATE korisnici SET broj_poena = broj_poena + ? WHERE id = ?";
            try (PreparedStatement psPoeni = conn.prepareStatement(updatePoeniSql)) {
                psPoeni.setInt(1, ukupnoPoena);
                psPoeni.setInt(2, korisnik.getId());
                psPoeni.executeUpdate();
            }

            
            korisnik.setBrojPoena(korisnik.getBrojPoena() + ukupnoPoena);
            session.setAttribute("ulogovaniKorisnik", korisnik);

            conn.commit();  

            response.sendRedirect("mojePorudzbine.jsp");

        } catch (SQLException e) {
            e.printStackTrace();
            throw new ServletException("Greška prilikom unosa porudzbine: " + e.getMessage(), e);
        }
    }
}
