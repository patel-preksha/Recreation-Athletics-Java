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
 * Servlet implementation class PaymentServlet
 */
@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public PaymentServlet() {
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
		String cardNumber = request.getParameter("cardNumber");
        String expiryDate = request.getParameter("expiryDate");
        String cvv = request.getParameter("cvv");
        String cardHolderName = request.getParameter("cardHolderName");
        String billingAddress = request.getParameter("billingAddress");
        System.out.println("before above");
        String membershipName = request.getParameter("membershipName");
        
        System.out.println("before above12");
        String membershipType = request.getParameter("membershipType");
        String timePeriod = request.getParameter("timePeriod");
        double amount= Double.parseDouble(request.getParameter("amount"));
        Connection connection = null;
       PreparedStatement preparedStatement = null;
        System.out.println("before");
     //   String address = (String) request.getAttribute("address");
        try {
            // Load Oracle JDBC Driver
            Class.forName("oracle.jdbc.driver.OracleDriver");
            connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","SYSTEM","Bapsorg$1010");                     
            String sql = "INSERT INTO membership_details (membership_name, membership_type, time_period, amount, cardholder_name, card_number, expiry_date, cvv, billing_address) VALUES ( ?, ?, ?, ?, ?, ?, ?, ?, ?)";
            preparedStatement = connection.prepareStatement(sql);

            // Set parameters for SQL statement
            preparedStatement.setString(1, request.getParameter("membershipName"));
            preparedStatement.setString(2, request.getParameter("membershipType"));
            preparedStatement.setString(3, request.getParameter("timePeriod"));
            preparedStatement.setDouble(4, Double.parseDouble(request.getParameter("amount")));            
            preparedStatement.setString(5, cardHolderName);
            preparedStatement.setString(6, cardNumber);
            preparedStatement.setString(7, expiryDate);
            preparedStatement.setString(8, cvv);
            preparedStatement.setString(9, billingAddress);
           
           
            // Execute SQL statement
            int rowsAffected = preparedStatement.executeUpdate();
            System.out.println("before12");
            // Check if the insertion was successful
            if (rowsAffected > 0) {
                // Insertion successful
            	System.out.println("Name New  "+membershipName);
	            System.out.println("Type "+membershipType);
	            System.out.println("Amount   "+amount);
	            
	            request.setAttribute("membershipName", membershipName);
	            request.setAttribute("membershipType", membershipType);
	            request.setAttribute("timePeriod", timePeriod);
	            request.getRequestDispatcher("payment-success.jsp").forward(request, response);

            } else {
                // Insertion failed
                response.sendRedirect("payment-failure.jsp");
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
        System.out.println("before123");
    
	}

}
