package recreation;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.ResultSetMetaData;
import java.sql.SQLException;
import java.sql.Statement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class MembershipRegistration
 */
@WebServlet("/MembershipRegistration")
public class MembershipRegistration extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public MembershipRegistration() {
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
		 String firstName = (String)request.getAttribute("firstName");
	     String contactInfo = request.getParameter("contactInfo");	      
	     Connection connection = null;
	     PreparedStatement preparedStatement = null;
	     System.out.println("before");
	     String address = (String) request.getAttribute("address");
	        
	        // Print the address to the console
	        System.out.println("Address: " + address);
	        try {
	            // Load Oracle JDBC Driver
	            Class.forName("oracle.jdbc.driver.OracleDriver");
	            connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","SYSTEM","Bapsorg$1010"); 	            
	            // Additional code to fetch amount based on membership type
	            
	            String membershipName = request.getParameter("membershipName");
	            String membershipType = request.getParameter("membershipType");
	            String timePeriod = request.getParameter("timePeriod");       	            
	           String amountQuery = "SELECT ";	        
	           switch (timePeriod) {
	             case "twelve_months":
	                 amountQuery += "twelve_months";
	                 break;
	             case "three_months":
	                 amountQuery += "three_months";
	                 break;
	             case "one_month":
	                 amountQuery += "one_month";
	                 break;
	             default:	              
	                 System.err.println("Invalid time period");
	                 
	         }

	         amountQuery += " FROM " + membershipName + " WHERE membership_type = '"+membershipType+"'";
	         System.out.println("Query: " + amountQuery);
	         Statement statement = connection.createStatement();
	         ResultSet resultSet = statement.executeQuery(amountQuery);
        
          if (resultSet.next()) {
              ResultSetMetaData metaData = resultSet.getMetaData();
              int columnCount = metaData.getColumnCount();
              String resultValue = resultSet.getString(1); 

              System.out.println("Result: " + resultValue);
           
              request.setAttribute("amount", resultValue);
              request.setAttribute("membershipName", membershipName);
              request.setAttribute("membershipType", membershipType);
              request.setAttribute("timePeriod", timePeriod);
             
              request.getRequestDispatcher("MakePayment.jsp").forward(request, response);
          } else {
              System.out.println("No data found for the given membership type.");
          }                
	        } catch (ClassNotFoundException | SQLException e) {
	            e.printStackTrace(); // Handle exceptions appropriately
	        } finally {
	            // Close resources in the reverse order of their creation
	            try {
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
	    }
	}

