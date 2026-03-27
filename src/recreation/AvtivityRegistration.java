package recreation;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;


/**
 * Servlet implementation class AvtivityRegistration
 */
@WebServlet("/AvtivityRegistration")
public class AvtivityRegistration extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AvtivityRegistration() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	/*protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}*/

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//doGet(request, response);
		
		
		 	String name = request.getParameter("name");
	        String contactNumber = request.getParameter("number");
	        String email = request.getParameter("email");
	        String venue = request.getParameter("venue");
	        String dateOfBooking = request.getParameter("date");
	        String ageGroup = request.getParameter("age");   	        
	        String numPeopleParameter = request.getParameter("numPeople");
	        int numPeople;
	        if (numPeopleParameter != null && !numPeopleParameter.isEmpty()) {
	            numPeople = Integer.parseInt(numPeopleParameter);
	        } else {
	            // Handle the case where numPeople parameter is not provided or is empty
	            response.getWriter().println("Invalid number of people");
	            return; // Optionally, return from the servlet to avoid further execution
	        }
	        String activitySelected = request.getParameter("activity");
	        try {
	            // Load the JDBC driver
	            Class.forName("oracle.jdbc.driver.OracleDriver");
	            
	            // Establish the database connection
	            Connection conn = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","SYSTEM","Bapsorg$1010");
	            
	            // SQL query to insert data into the database
	            String sql = "INSERT INTO ActivityRegistration (name, contact_number, email, venue, date_of_booking, age_group, num_people, activity_selected) VALUES (?, ?, ?, ?, ?, ?, ?, ?)";
	            
	            // Prepare the SQL statement
	            PreparedStatement statement = conn.prepareStatement(sql);
	            statement.setString(1, name);
	            statement.setString(2, contactNumber);
	            statement.setString(3, email);
	            statement.setString(4, venue);
	            statement.setString(5, dateOfBooking);
	            statement.setString(6, ageGroup);
	            statement.setInt(7, numPeople);
	            statement.setString(8, activitySelected);
	            
	            // Execute the SQL statement
	           int rowsInserted = statement.executeUpdate();
	            if (rowsInserted > 0) {
	                	            	 request.setAttribute("message", "Registration successful!");
	            	 	            } else {
	                response.getWriter().println("Registration failed!");
	            }
	            request.getRequestDispatcher("camps.jsp").forward(request, response);      
	            
	            // Close the database connection
	            conn.close();
	        } catch (ClassNotFoundException | SQLException e) {
	            e.printStackTrace();
	            response.getWriter().println("Database error: " + e.getMessage());
	        }
	    }
}


