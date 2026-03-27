package recreation;
import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;


/**
 * Servlet implementation class LoginCheck
 */
@WebServlet("/LoginCheck")
public class LoginCheck extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginCheck() {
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
		String enteredUsername = request.getParameter("username");
        String enteredPassword = request.getParameter("password");
		Connection connection = null;
	     PreparedStatement preparedStatement = null;
	     ResultSet resultSet = null;
	     
	     try {
	            // Load Oracle JDBC Driver
	            Class.forName("oracle.jdbc.driver.OracleDriver");

	            // Establish a connection
	            connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","SYSTEM","Bapsorg$1010");
	            String sql = "SELECT * FROM UserDetails_New WHERE email = ?";
	            preparedStatement = connection.prepareStatement(sql);
	            preparedStatement.setString(1, enteredUsername);

	            // Execute the query
	            resultSet = preparedStatement.executeQuery();

	            if (resultSet.next()) {
	                // User found, compare passwords
	                String storedPassword = resultSet.getString("password");

	                if (enteredPassword.equals(storedPassword)) {
	                   
	                    String firstName = resultSet.getString("first_name");
	                    String address = resultSet.getString("address");
	                    String contactInfo = resultSet.getString("contact");

	                    // Set user information as request attributes
	                    request.setAttribute("firstName", firstName);
	                    request.setAttribute("address", address);
	                    request.setAttribute("contactInfo", contactInfo);
	                    request.getRequestDispatcher("RegisterMembership.jsp").forward(request, response);
	                    return; // Exit the method to avoid further processing              	
	                	
	                	
	                } else {
	                    // Passwords do not match, set error message
	                    request.setAttribute("errorMessage", "Incorrect Username or password. Please try again.");
	                }
	            } else {
	                // User not found, set error message
	                request.setAttribute("errorMessage", "User not found. Please check your username.");
	            }

	        } catch (ClassNotFoundException | SQLException e) {
	            e.printStackTrace(); // Handle exceptions appropriately
	        } finally {
	            // Close resources in the reverse order of their creation
	            try {
	                if (resultSet != null) {
	                    resultSet.close();
	                }
	                if (preparedStatement != null) {
	                    preparedStatement.close();
	                }
	                if (connection != null) {
	                    connection.close();
	                }
	            } catch (SQLException e) {
	                e.printStackTrace(); // Handle exceptions appropriately
	            }
	        }

	        // Forward to the login page only if there's an error
	        request.getRequestDispatcher("/LoginPage.jsp").forward(request, response);
	}

}
