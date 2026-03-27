package recreation;

import java.io.IOException;
import java.io.PrintWriter;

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
/**
 * Servlet implementation class UpdateAthlete1
 */
@WebServlet("/UpdateAthlete1")
public class UpdateAthlete1 extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UpdateAthlete1() {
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
	    String name = request.getParameter("name");
	    int age = Integer.parseInt(request.getParameter("age"));
	    String gender = request.getParameter("gender");
	    String sports = request.getParameter("sports");
	    String email = request.getParameter("email");
	    String contactNumber = request.getParameter("contactNumber");
	    // Update the athlete details in the database
	    try {
	        // Load the JDBC driver and establish a connection
	        Class.forName("oracle.jdbc.driver.OracleDriver");
	        Connection connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","SYSTEM","Bapsorg$1010");
	        PreparedStatement statement = connection.prepareStatement("UPDATE athletes SET name = ?, email = ?, contact_number = ?, age = ?, gender = ?, sports = ? WHERE id = ?");
	        statement.setString(1, name);
	        statement.setString(2, email); // Index 2 for email
	        statement.setString(3, contactNumber); // Index 3 for contact number
	        statement.setInt(4, age); // Index 4 for age
	        statement.setString(5, gender); // Index 5 for gender
	        statement.setString(6, sports); // Index 6 for sports
	        statement.setString(7, id); // Index 7 for id

	        
	        // Execute the update query
	        int rowsAffected = statement.executeUpdate();
	        
	        // Close resources
	        statement.close();
	        connection.close();
	        
	        // Check if the update was successful
	        if (rowsAffected > 0) {
	        	   response.setContentType("text/html");
	               PrintWriter out = response.getWriter();
	               out.println("<!DOCTYPE html>");
	        	    out.println("<html>");
	        	    out.println("<head>");
	        	    out.println("<title>Update Successful</title>");
	        	    out.println("<style>");
	        	    out.println("body { font-family: Arial, sans-serif; background-color: #f7f7f7; margin: 0; padding: 0; display: flex; justify-content: center; align-items: center; height: 100vh; }");
	        	    out.println(".container { width: 60%; padding: 20px; border: 1px solid #381460; background-color: #fff; text-align: center; }");
	        	    out.println("h1 { color: #2e2e2e; }");
	        	    out.println("p { color: #2e2e2e; }");
	        	    out.println(".btn { background-color: #381460; color: #fff; padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; }");
	        	    out.println("</style>");
	        	    out.println("</head>");
	        	    out.println("<body>");
	        	    out.println("<div class='container'>");
	        	    out.println("<h1>Update Successful</h1>");
	        	    out.println("<p>Your update was successful!</p>");
	        	    out.println("<button class='btn'><a href='Athlete/athlete-form.jsp' style='color: inherit; text-decoration: none;'>Continue</a></button>");
	        	    out.println("</div>");
	        	    out.println("</body>");
	        	    out.println("</html>");
	        } else {
	            // No rows were affected, indicating the ID was not found
	            //response.sendRedirect("edit-athlete.jsp?error=notfound");
	        	request.setAttribute("message", "Error: Update failed");
	        }
	       // request.getRequestDispatcher("EditData.jsp").forward(request, response);
	    } catch (ClassNotFoundException | SQLException e) {
	        e.printStackTrace();
	        response.sendRedirect("edit-athlete.jsp?error=dberror");
	    }
	}

}
