package recreation;

import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;



import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Types;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Servlet implementation class AthleteData
 */
@WebServlet("/AthleteData")
public class AthleteData extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AthleteData() {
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
	  
		
		String name = request.getParameter("name");
		int age = Integer.parseInt(request.getParameter("age"));
		String gender = request.getParameter("gender");
		
		String datebook = request.getParameter("date");
		String sports = request.getParameter("sports");
		//String[] sports = request.getParameterValues("sports");
		String email = request.getParameter("email");
		String contactNumber = request.getParameter("contact");

		//String sportsString = String.join(", ", sports);

		
		
	    Connection connection = null;
	    PreparedStatement pstmt = null;
	    ResultSet rs = null;
	    
	    try {
	        Class.forName("oracle.jdbc.driver.OracleDriver");
	        connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "SYSTEM", "Bapsorg$1010");

	        // Prepare the INSERT statement
	        pstmt = connection.prepareStatement("INSERT INTO athletes (name, email,contact_number, age,gender,date_of_booking, sports) VALUES (?, ?, ?, ?, ?, ?,?)");  
	        pstmt.setString(1, name);
	        pstmt.setString(2, email); // Index 2 for email
	        pstmt.setString(3, contactNumber); // Index 3 for contact number
	        pstmt.setInt(4, age); // Index 4 for age
	        pstmt.setString(5, gender); // Index 5 for gender
	        pstmt.setString(6, datebook); // Index 6 for sports
	        pstmt.setString(7, sports); // Index 7 for sports	        
	        //pstmt.setString(6, sportsString);
	        	
	        

	        // Execute the insertion operation
	        pstmt.executeUpdate();

	        // Retrieve the last inserted ID using the ROWID pseudo-column
	        pstmt = connection.prepareStatement("SELECT id FROM athletes WHERE ROWID = (SELECT MAX(ROWID) FROM athletes)");
	        rs = pstmt.executeQuery();

	        int generatedId = 0;
	        if (rs.next()) {
	            generatedId = rs.getInt("id");
	            System.out.println("Generated ID: " + generatedId);
	            
	        }
	        System.out.println("Inside Java3");
	        request.setAttribute("generatedId", generatedId);
            request.setAttribute("successMessage", "Athlete added successfully.");            
            response.setContentType("text/html");
            PrintWriter out = response.getWriter();
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Add Athlete Success</title>");
            out.println("<style>");
            out.println("body { font-family: Arial, sans-serif; background-color: #f7f7f7; margin: 0; padding: 0; display: flex; justify-content: center; align-items: center; height: 100vh; }");
            out.println(".container { width: 60%; padding: 20px; border: 1px solid #381460; background-color: #fff; text-align: center; }");
            out.println("h1 { color: #2e2e2e; }");
            out.println("p { color: #2e2e2e; font-size:20px; }");
            out.println(".btn { background-color: #381460; color: #fff; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }");
            out.println("</style>");
            out.println("</head>");
            out.println("<body>");
            out.println("<div class='container'>");
            out.println("<h1>Thank You For Registration !!</h1>");
            out.println("<p>Your registration was successful!</p>");
            out.println("<p>Your registration ID has been generated: <strong>" + request.getAttribute("generatedId") + "</strong></p>");
            out.println("<p>Please make sure to save this ID for future reference.</p>");
            out.println("<button class='btn'><a href='Athlete/athlete-form.jsp' style='color: inherit; text-decoration: none;'>Continue</a></button>");
            out.println("</div>");
            out.println("</body>");
            out.println("</html>");
	        
	    } catch (ClassNotFoundException | SQLException e) {
	        e.printStackTrace(); // Handle exceptions appropriately
	    } finally {
	        // Close resources in the finally block
	        try {
	            if (rs != null) rs.close();
	            if (pstmt != null) pstmt.close();
	            if (connection != null) connection.close();
	        } catch (SQLException ex) {
	            ex.printStackTrace();
	        }
	    }
	}
		
}	
		
	
