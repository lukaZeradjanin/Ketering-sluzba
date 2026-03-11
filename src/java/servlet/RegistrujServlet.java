package servlet;

import java.io.IOException;
import java.sql.*;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/RegistrujServlet")
public class RegistrujServlet extends HttpServlet {

    String DB_URL = "jdbc:mysql://localhost:3306/ketering?useSSL=false&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "Plazmica123!";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String korisnickoime = request.getParameter("username");
        String lozinka = request.getParameter("password");
        String ime = request.getParameter("ime");
        String prezime = request.getParameter("prezime");
        String email = request.getParameter("email");
        String telefonStr = request.getParameter("phone");
        String adresa = request.getParameter("address");
        String drzava = request.getParameter("country");
        String grad = request.getParameter("city");
        String postanskiStr = request.getParameter("zip");

        if (korisnickoime == null || korisnickoime.trim().isEmpty()) {
            response.sendRedirect("registracija.jsp?msg=empty");
            return;
        }

        if (ime == null || ime.trim().isEmpty() || !Character.isUpperCase(ime.trim().charAt(0))) {
            response.sendRedirect("registracija.jsp?msg=invalid_ime");
            return;
        }

        if (prezime == null || prezime.trim().isEmpty() || !Character.isUpperCase(prezime.trim().charAt(0))) {
            response.sendRedirect("registracija.jsp?msg=invalid_prezime");
            return;
        }

        try {
            Integer telefon = null;
            if (telefonStr != null && !telefonStr.trim().isEmpty()) {
                telefon = Integer.parseInt(telefonStr.trim());
            }

            Integer postanski = null;
            if (postanskiStr != null && !postanskiStr.trim().isEmpty()) {
                postanski = Integer.parseInt(postanskiStr.trim());
            }

            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {

                PreparedStatement checkStmt = conn.prepareStatement(
                        "SELECT id FROM korisnici WHERE korisnickoime = ?");
                checkStmt.setString(1, korisnickoime);
                ResultSet rs = checkStmt.executeQuery();
                if (rs.next()) {
                    response.sendRedirect("registracija.jsp?msg=exists");
                    return;
                }

                PreparedStatement insertStmt = conn.prepareStatement(
                        "INSERT INTO korisnici (korisnickoime, ime, prezime, email, lozinka, telefon, adresa, drzava, grad, postanski) " +
                                "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)");

                insertStmt.setString(1, korisnickoime);
                insertStmt.setString(2, ime);
                insertStmt.setString(3, prezime);
                insertStmt.setString(4, email);
                insertStmt.setString(5, lozinka); 
                if (telefon != null) {
                    insertStmt.setInt(6, telefon);
                } else {
                    insertStmt.setNull(6, Types.INTEGER);
                }
                insertStmt.setString(7, adresa);
                insertStmt.setString(8, drzava);
                insertStmt.setString(9, grad);
                if (postanski != null) {
                    insertStmt.setInt(10, postanski);
                } else {
                    insertStmt.setNull(10, Types.INTEGER);
                }

                insertStmt.executeUpdate();
                response.sendRedirect("index.html?registracija=uspesna");
            }

        } catch (NumberFormatException e) {
            e.printStackTrace();
            response.sendRedirect("registracija.jsp?msg=error_number");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            response.sendRedirect("registracija.jsp?msg=error_driver");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendRedirect("registracija.jsp?msg=error_sql");
        }
    }
}
