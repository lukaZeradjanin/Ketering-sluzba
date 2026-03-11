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

@WebServlet("/ObrisiPorudzbinuServlet")
public class ObrisiPorudzbinuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    String DB_URL = "jdbc:mysql://localhost:3306/ketering?useSSL=false&serverTimezone=UTC";
    String DB_USER = "root";
    String DB_PASS = "Plazmica123!";

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");
        if (idParam == null) {
            response.sendRedirect("UpravljajPorudzbinama.jsp");
            return;
        }

        int idPorudzbine = Integer.parseInt(idParam);

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            try (Connection conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS)) {
                
                String deleteStavke = "DELETE FROM stavke_porudzbine WHERE porudzbina_id = ?";
                try (PreparedStatement stmtStavke = conn.prepareStatement(deleteStavke)) {
                    stmtStavke.setInt(1, idPorudzbine);
                    stmtStavke.executeUpdate();
                }

                
                String deletePorudzbina = "DELETE FROM porudzbine WHERE id = ?";
                try (PreparedStatement stmtPorudzbina = conn.prepareStatement(deletePorudzbina)) {
                    stmtPorudzbina.setInt(1, idPorudzbine);
                    stmtPorudzbina.executeUpdate();
                }
            }
        } catch (Exception e) {
            e.printStackTrace();
        }

        response.sendRedirect("UpravljajPorudzbinama.jsp");
    }
}
