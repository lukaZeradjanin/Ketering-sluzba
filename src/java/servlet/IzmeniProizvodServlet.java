package servlet;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/IzmeniProizvodServlet")
public class IzmeniProizvodServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    String DB_URL = "jdbc:mysql://localhost:3306/ketering?useSSL=false&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "Plazmica123!";

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("ulogovaniKorisnik") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            response.sendRedirect("UpravljajProizvodima.jsp");
            return;
        }

        int id = -1;
        try {
            id = Integer.parseInt(idStr);
        } catch (NumberFormatException e) {
            response.sendRedirect("UpravljajProizvodima.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
                String sql = "SELECT naziv, tip, cena, poeni FROM proizvodi WHERE id = ?";
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setInt(1, id);
                    ResultSet rs = stmt.executeQuery();
                    if (rs.next()) {
                        request.setAttribute("id", id);
                        request.setAttribute("naziv", rs.getString("naziv"));
                        request.setAttribute("tip", rs.getString("tip"));
                        request.setAttribute("cena", rs.getDouble("cena"));
                        request.setAttribute("poeni", rs.getInt("poeni"));
                        request.getRequestDispatcher("IzmeniProizvod.jsp").forward(request, response);
                        return;
                    } else {
                        // Proizvod ne postoji
                        session.setAttribute("poruka", "Proizvod nije pronađen.");
                        response.sendRedirect("UpravljajProizvodima.jsp");
                        return;
                    }
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("poruka", "Greška prilikom učitavanja proizvoda: " + e.getMessage());
            response.sendRedirect("UpravljajProizvodima.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("ulogovaniKorisnik") == null) {
            response.sendRedirect("login.jsp");
            return;
        }

        String idStr = request.getParameter("id");
        String naziv = request.getParameter("naziv");
        String tip = request.getParameter("tip");
        String cenaStr = request.getParameter("cena");
        String poeniStr = request.getParameter("poeni");

        if (idStr == null || naziv == null || tip == null || cenaStr == null || poeniStr == null ||
            idStr.trim().isEmpty() || naziv.trim().isEmpty() || tip.trim().isEmpty() || cenaStr.trim().isEmpty() || poeniStr.trim().isEmpty()) {
            session.setAttribute("poruka", "Sva polja su obavezna.");
            response.sendRedirect("UpravljajProizvodima.jsp");
            return;
        }

        int id;
        double cena;
        int poeni;

        try {
            id = Integer.parseInt(idStr);
            cena = Double.parseDouble(cenaStr);
            poeni = Integer.parseInt(poeniStr);
        } catch (NumberFormatException e) {
            session.setAttribute("poruka", "Neispravan format brojeva.");
            response.sendRedirect("UpravljajProizvodima.jsp");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
                String sql = "UPDATE proizvodi SET naziv = ?, tip = ?, cena = ?, poeni = ? WHERE id = ?";
                try (PreparedStatement stmt = conn.prepareStatement(sql)) {
                    stmt.setString(1, naziv);
                    stmt.setString(2, tip);
                    stmt.setDouble(3, cena);
                    stmt.setInt(4, poeni);
                    stmt.setInt(5, id);
                    int updated = stmt.executeUpdate();

                    if (updated > 0) {
                        session.setAttribute("poruka", "Proizvod uspešno izmenjen.");
                    } else {
                        session.setAttribute("poruka", "Proizvod nije pronađen.");
                    }
                    response.sendRedirect("UpravljajProizvodima.jsp");
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
            session.setAttribute("poruka", "Greška prilikom izmene proizvoda: " + e.getMessage());
            response.sendRedirect("UpravljajProizvodima.jsp");
        }
    }
}
