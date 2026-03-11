package servlet;

import models.Korisnik;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    String DB_URL = "jdbc:mysql://localhost:3306/ketering?useSSL=false&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "Plazmica123!";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String korisnickoime = request.getParameter("korisnickoime");
        String lozinka = request.getParameter("lozinka");

        if (korisnickoime == null || lozinka == null || korisnickoime.trim().isEmpty() || lozinka.trim().isEmpty()) {
            System.out.println(">>> Nisu uneti svi podaci.");
            response.sendRedirect("login.jsp?msg=empty");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {

                String sql = "SELECT * FROM korisnici WHERE korisnickoime = ? AND lozinka = ?";
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setString(1, korisnickoime.trim());
                    stmt.setString(2, lozinka.trim());

                    System.out.println(">>> Tražim korisnika: " + korisnickoime);

                    ResultSet rs = stmt.executeQuery();

                    if (rs.next()) {
                        System.out.println(">>> Prijava uspešna.");

                        // Kreiranje korisnik objekta
                        Korisnik korisnik = new Korisnik();
                        korisnik.setId(rs.getInt("id"));
                        korisnik.setIme(rs.getString("ime"));
                        korisnik.setPrezime(rs.getString("prezime"));
                        korisnik.setEmail(rs.getString("email"));
                        korisnik.setLozinka(rs.getString("lozinka"));
                        korisnik.setBrojPoena(rs.getInt("broj_poena"));
                        korisnik.setTelefon(rs.getInt("telefon"));
                        korisnik.setAdresa(rs.getString("adresa"));
                        korisnik.setDrzava(rs.getString("drzava"));
                        korisnik.setGrad(rs.getString("grad"));
                        korisnik.setPostanski(rs.getInt("postanski"));
                        korisnik.setKorisnickoime(rs.getString("korisnickoime"));

                        String rola = rs.getString("rola");
                        korisnik.setRola(rola);  // Dodaj ovo polje u model Korisnik

                        // Čuvanje u sesiji
                        HttpSession session = request.getSession();
                        session.setAttribute("ulogovaniKorisnik", korisnik);

                        // Redirect na osnovu role
                        if ("Moderator".equalsIgnoreCase(rola)) {
                            response.sendRedirect("Moderator.jsp");
                        }
                        else if ("Administrator".equalsIgnoreCase(rola)) {
                            response.sendRedirect("Admin.jsp");
                        }
                        else {
                            response.sendRedirect("pocetna.jsp");
                        }

                    } else {
                        System.out.println(">>> Pogrešni podaci - nema rezultata u bazi.");
                        response.sendRedirect("login.jsp?msg=error");
                    }
                }
            }
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            System.out.println(">>> Greška - MySQL driver nije pronađen.");
            response.sendRedirect("login.jsp?msg=error");
        } catch (SQLException e) {
            e.printStackTrace();
            System.out.println(">>> Izuzetak prilikom konekcije sa bazom: " + e.getMessage());
            response.sendRedirect("login.jsp?msg=error");
        }
    }
}
