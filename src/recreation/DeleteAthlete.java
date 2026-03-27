package recreation;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpServletResponse;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
/**
 * Servlet implementation class DeleteAthlete
 */
@WebServlet("/DeleteAthlete")
public class DeleteAthlete extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DeleteAthlete() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//doGet(request, response);
		  String id = request.getParameter("id");
	        
	        // Delete the athlete from the database
	        try {
	            // Load the JDBC driver and establish a connection
	            Class.forName("oracle.jdbc.driver.OracleDriver");
	            Connection connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","SYSTEM","Bapsorg$1010");
	            
	            // Prepare the SQL statement to delete athlete based on ID
	            PreparedStatement statement = connection.prepareStatement("DELETE FROM athletes WHERE id = ?");
	            statement.setString(1, id);
	            
	            // Execute the delete query
	            int rowsAffected = statement.executeUpdate();
	            
	            // Close resources
	            statement.close();
	            connection.close();
	            
	            // Check if the deletion was successful
	            if (rowsAffected > 0) {
	                
	            	 	response.setContentType("text/html");
	            	    PrintWriter out = response.getWriter();
	            	    out.println("<!DOCTYPE html>");
	            	    out.println("<html>");
	            	    out.println("<head>");
	            	    out.println("<meta charset=\"UTF-8\">");
	            	    out.println("<title>Success</title>");
	            	    out.println("<style>");
	            	    out.println("body {");
	            	    out.println("    font-family: Arial, sans-serif;");
	            	    out.println("    background-color: #f7f7f7;");
	            	    out.println("    margin: 0;");
	            	    out.println("    padding: 0;");
	            	    out.println("}");
	            	    out.println(".container {");
	            	    out.println("    max-width: 600px;");
	            	    out.println("    margin: 100px auto;");
	            	    out.println("    padding: 20px;");
	            	    out.println("    background-color: #fff;");
	            	    out.println("    border-radius: 10px;");
	            	    out.println("    box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);");
	            	    out.println("    text-align: center;");
	            	    out.println("}");
	            	    out.println("h1 {");
	            	    out.println("    color: #0077c8;");
	            	    out.println("}");
	            	    out.println("p {");
	            	    out.println("    color: #333;");
	            	    out.println("}");
	            	    out.println("</style>");
	            	    out.println("</head>");
	            	    out.println("<body>");
	            	    out.println("<div class=\"container\">");
	            	    out.println("    <h1>Deletion Successful</h1>");
	            	    out.println("    <p>The record has been deleted successfully.</p>");
	            	    out.println("    <p><a href=\"Athlete/athlete-form.jsp\">Go to Main Page</a></p>");
	            	    out.println("</div>");
	            	    out.println("</body>");
	            	    out.println("</html>");
	            } else {
	                
	                request.setAttribute("errorMessage", "ID not found");
	                RequestDispatcher dispatcher = request.getRequestDispatcher("Athlete/DeleteAthlete.jsp");
	                dispatcher.forward(request, response);
	            }
	        } catch (ClassNotFoundException | SQLException e) {
	            e.printStackTrace();
	            response.sendRedirect("edit-athlete.jsp?error=dberror");
	        }
	}

}
