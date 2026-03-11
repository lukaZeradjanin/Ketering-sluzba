package servlet;

import models.Korisnik;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;
import java.sql.*;

@WebServlet("/AzurirajProfilServlet")
public class AzurirajProfilServlet extends HttpServlet {

    String DB_URL = "jdbc:mysql://localhost:3306/ketering?useSSL=false&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "Plazmica123!";

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        
        HttpSession session = request.getSession(false);
        Korisnik k = (session != null) ? (Korisnik) session.getAttribute("ulogovaniKorisnik") : null;

        if (k == null) { 
            response.sendRedirect("login.jsp");
            return;
        }

        String korisnickoime = request.getParameter("korisnickoime");
        String ime          = request.getParameter("ime");
        String prezime      = request.getParameter("prezime");
        String email        = request.getParameter("email");
        String lozinkaNova  = request.getParameter("password");   
        String telefon      = request.getParameter("telefon");
        String adresa       = request.getParameter("adresa");
        String drzava       = request.getParameter("drzava");
        String grad         = request.getParameter("grad");
        String postanski    = request.getParameter("postanski");

        
        String sql;
        boolean menjaLozinku = lozinkaNova != null && !lozinkaNova.trim().isEmpty();

        if (menjaLozinku) {
            sql = "UPDATE korisnici SET korisnickoime=?, ime=?, prezime=?, email=?, lozinka=?, "
                + "telefon=?, adresa=?, drzava=?, grad=?, postanski=? WHERE id=?";
        } else {
            sql = "UPDATE korisnici SET korisnickoime=?, ime=?, prezime=?, email=?, "
                + "telefon=?, adresa=?, drzava=?, grad=?, postanski=? WHERE id=?";
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");  

            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
                 PreparedStatement ps = conn.prepareStatement(sql)) {

                int idx = 1;
                ps.setString(idx++, korisnickoime);
                ps.setString(idx++, ime);
                ps.setString(idx++, prezime);
                ps.setString(idx++, email);

                if (menjaLozinku) {
                    ps.setString(idx++, lozinkaNova); 
                }

                ps.setString(idx++, telefon);
                ps.setString(idx++, adresa);
                ps.setString(idx++, drzava);
                ps.setString(idx++, grad);
                ps.setString(idx++, postanski);
                ps.setInt(idx, k.getId());  

                int updatedRows = ps.executeUpdate();
                if (updatedRows > 0) {
                    
                    k.setKorisnickoime(korisnickoime);
                    k.setIme(ime);
                    k.setPrezime(prezime);
                    k.setEmail(email);
                    if (menjaLozinku) k.setLozinka(lozinkaNova);
                    try {
                        k.setTelefon(Integer.parseInt(telefon));
                    } catch (NumberFormatException e) {
                        k.setTelefon(0); 
                    }
                    k.setAdresa(adresa);
                    k.setDrzava(drzava);
                    k.setGrad(grad);
                    try {
                        k.setPostanski(Integer.parseInt(postanski));
                    } catch (NumberFormatException e) {
                        k.setPostanski(0);
                    }

                    session.setAttribute("ulogovaniKorisnik", k);
                    response.sendRedirect("mojProfil.jsp?msg=updated");
                } else {
                    response.sendRedirect("mojProfil.jsp?msg=error");
                }

            }

        } catch (ClassNotFoundException | SQLException ex) {
            ex.printStackTrace();
            response.sendRedirect("mojProfil.jsp?msg=error");
        }
    }
}