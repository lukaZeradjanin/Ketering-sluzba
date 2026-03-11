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

@WebServlet("/ObrisiKorisnikaServlet")
public class ObrisiKorisnikaServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    
    private static final String DB_URL = "jdbc:mysql://localhost:3306/ketering?useSSL=false&serverTimezone=UTC";
    private static final String DB_USER = "root";
    private static final String DB_PASS = "Plazmica123!";
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        
        String idParam = request.getParameter("id");
        HttpSession session = request.getSession();
        
        // Proveri da li je ID parametar prosleđen
        if (idParam == null || idParam.trim().isEmpty()) {
            session.setAttribute("errorMessage", "ID korisnika nije specificiran!");
            response.sendRedirect("UpravljajKorisnicima.jsp");
            return;
        }
        
        int id;
        try {
            id = Integer.parseInt(idParam.trim());
        } catch (NumberFormatException e) {
            session.setAttribute("errorMessage", "Nevaljan ID korisnika!");
            response.sendRedirect("UpravljajKorisnicima.jsp");
            return;
        }
        
        // Dodaj debug ispis
        System.out.println("Pokušavam da obrišem korisnika sa ID: " + id);
        
        Connection conn = null;
        PreparedStatement stmt = null;
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection(DB_URL, DB_USER, DB_PASS);
            
            // Prvo proveri da li korisnik postoji
            String checkSql = "SELECT COUNT(*) FROM korisnici WHERE id = ?";
            try (PreparedStatement checkStmt = conn.prepareStatement(checkSql)) {
                checkStmt.setInt(1, id);
                var rs = checkStmt.executeQuery();
                if (rs.next() && rs.getInt(1) == 0) {
                    session.setAttribute("errorMessage", "Korisnik sa ID " + id + " ne postoji!");
                    response.sendRedirect("UpravljajKorisnicima.jsp");
                    return;
                }
            }
            
            // Proverava da li postoje foreign key ograničenja
            // Možda postoje reference u drugim tabelama
            String deleteSql = "DELETE FROM korisnici WHERE id = ?";
            stmt = conn.prepareStatement(deleteSql);
            stmt.setInt(1, id);
            
            int rowsAffected = stmt.executeUpdate();
            
            if (rowsAffected > 0) {
                session.setAttribute("successMessage", "Korisnik je uspešno obrisan!");
                System.out.println("Uspešno obrisan korisnik sa ID: " + id);
            } else {
                session.setAttribute("errorMessage", "Nije moguće obrisati korisnika!");
                System.out.println("Brisanje nije uspešno za ID: " + id);
            }
            
        } catch (java.sql.SQLIntegrityConstraintViolationException e) {
            session.setAttribute("errorMessage", 
                "Ne mogu da obrišem korisnika jer postoje povezani podaci u drugim tabelama!");
            System.err.println("Foreign key constraint violation: " + e.getMessage());
            e.printStackTrace();
            
        } catch (Exception e) {
            session.setAttribute("errorMessage", "Greška pri brisanju korisnika: " + e.getMessage());
            System.err.println("Greška pri brisanju korisnika sa ID " + id + ": " + e.getMessage());
            e.printStackTrace();
            
        } finally {
            try {
                if (stmt != null) stmt.close();
                if (conn != null) conn.close();
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        
        response.sendRedirect("UpravljajKorisnicima.jsp");
    }
    
    // Dodaj i GET metodu za debug
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        doPost(request, response);
    }
}