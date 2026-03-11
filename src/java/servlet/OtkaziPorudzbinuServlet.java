package servlet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;
import models.Korisnik;

@WebServlet("/OtkaziPorudzbinuServlet")
public class OtkaziPorudzbinuServlet extends HttpServlet {

    String DB_URL = "jdbc:mysql://localhost:3306/ketering?useSSL=false&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "Plazmica123!";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String porudzbinaIdStr = request.getParameter("porudzbinaId");
        if (porudzbinaIdStr == null) {
            response.sendRedirect("mojePorudzbine.jsp");
            return;
        }

        int porudzbinaId = Integer.parseInt(porudzbinaIdStr);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
                conn.setAutoCommit(false); 

                
                String sqlPorudzbina = "SELECT korisnik_id, status FROM porudzbine WHERE id = ? FOR UPDATE";
                int korisnikId = -1;
                String status = null;
                try (PreparedStatement ps = conn.prepareStatement(sqlPorudzbina)) {
                    ps.setInt(1, porudzbinaId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            korisnikId = rs.getInt("korisnik_id");
                            status = rs.getString("status");
                        } else {
                            conn.rollback();
                            response.sendRedirect("mojePorudzbine.jsp?msg=order_not_found");
                            return;
                        }
                    }
                }

                if (!"u toku".equalsIgnoreCase(status)) {
                    conn.rollback();
                    response.sendRedirect("mojePorudzbine.jsp?msg=order_not_in_progress");
                    return;
                }

                String sqlPoeni = "SELECT SUM(p.poeni * sp.kolicina) AS ukupno_poena " +
                        "FROM stavke_porudzbine sp " +
                        "JOIN proizvodi p ON sp.proizvod_id = p.id " +
                        "WHERE sp.porudzbina_id = ?";
                int ukupnoPoena = 0;
                try (PreparedStatement ps = conn.prepareStatement(sqlPoeni)) {
                    ps.setInt(1, porudzbinaId);
                    try (ResultSet rs = ps.executeQuery()) {
                        if (rs.next()) {
                            ukupnoPoena = rs.getInt("ukupno_poena");
                        }
                    }
                }

                if (ukupnoPoena > 0) {
                    String sqlUpdatePoeni = "UPDATE korisnici SET broj_poena = broj_poena - ? WHERE id = ?";
                    try (PreparedStatement ps = conn.prepareStatement(sqlUpdatePoeni)) {
                        ps.setInt(1, ukupnoPoena);
                        ps.setInt(2, korisnikId);
                        ps.executeUpdate();
                    }

                    HttpSession session = request.getSession(false);
                    if (session != null) {
                        Korisnik korisnik = (Korisnik) session.getAttribute("ulogovaniKorisnik");
                        if (korisnik != null && korisnik.getId() == korisnikId) {
                            int noviBrojPoena = korisnik.getBrojPoena() - ukupnoPoena;
                            if (noviBrojPoena < 0) noviBrojPoena = 0; 
                            korisnik.setBrojPoena(noviBrojPoena);
                            session.setAttribute("ulogovaniKorisnik", korisnik);
                        }
                    }
                }

                String sqlUpdatePorudzbina = "UPDATE porudzbine SET status = 'otkazana' WHERE id = ?";
                try (PreparedStatement ps = conn.prepareStatement(sqlUpdatePorudzbina)) {
                    ps.setInt(1, porudzbinaId);
                    ps.executeUpdate();
                }

                conn.commit();

            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("mojePorudzbine.jsp?msg=error");
            return;
        }

        response.sendRedirect("mojePorudzbine.jsp?msg=Uspesno otkazana");
    }
}
