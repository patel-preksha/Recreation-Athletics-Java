package recreation;

import java.io.IOException;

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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * Servlet implementation class UpdateAthlete
 */
@WebServlet("/UpdateAthlete")
public class UpdateAthlete extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateAthlete() {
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
	//	doGet(request, response);
		String id = request.getParameter("id");
	    
	    // Check if the ID is provided
	    if (id != null && !id.isEmpty()) {
	        try {
	            // Load the JDBC driver and establish a connection
	            Class.forName("oracle.jdbc.driver.OracleDriver");
	            Connection connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","SYSTEM","Bapsorg$1010");
	            
	            // Prepare the SQL statement to select athlete details based on ID
	            PreparedStatement statement = connection.prepareStatement("SELECT * FROM athletes WHERE id = ?");
	            statement.setString(1, id);
	            
	            // Execute the query
	            ResultSet resultSet = statement.executeQuery();
	            
	            // Check if athlete with given ID exists
	            if (resultSet.next()) {
	                // Set attributes with athlete details
	                request.setAttribute("id", resultSet.getString("id"));
	                request.setAttribute("name", resultSet.getString("name"));
	                request.setAttribute("email", resultSet.getString("email")); // Add email attribute
	                request.setAttribute("contactNumber", resultSet.getString("contact_number")); // Add contact_number attribute
	                request.setAttribute("age", resultSet.getInt("age"));
	                request.setAttribute("gender", resultSet.getString("gender"));
	                request.setAttribute("sports", resultSet.getString("sports"));
	                
	                // Forward the request to the edit-athlete-details.jsp page
	                RequestDispatcher dispatcher = request.getRequestDispatcher("Athlete/EditData.jsp");
	                dispatcher.forward(request, response);
	            } else {
	                // ID not found, redirect back to edit page with error message
	               // response.sendRedirect("edit-athlete.jsp?error=notfound");
	            	request.setAttribute("errorMessage", "Error! Data not found");
	            	RequestDispatcher dispatcher = request.getRequestDispatcher("Athlete/EditAthlete.jsp");
	            	dispatcher.forward(request, response);
	            }
	            
	            // Close resources
	            resultSet.close();
	            statement.close();
	            connection.close();
	        } catch (ClassNotFoundException | SQLException e) {
	            e.printStackTrace();
	            response.sendRedirect("edit-athlete.jsp?error=dberror");
	        }
	    } else {
	        // No ID provided, redirect back to edit page with error message
	        response.sendRedirect("edit-athlete.jsp?error=noid");
	    }
		
    }
	}

