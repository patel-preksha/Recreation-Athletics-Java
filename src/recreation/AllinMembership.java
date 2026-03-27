package recreation;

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

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class AllinMembership
 */
@WebServlet("/AllinMembership")
public class AllinMembership extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AllinMembership() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		List<Map<String, Object>> memberships = getMembershipDataFromDatabase();
	    request.setAttribute("memberships", memberships);
	    request.getRequestDispatcher("AllIn_Membership/membershipdata.jsp").forward(request, response);
	}

	private List<Map<String, Object>> getMembershipDataFromDatabase() {
		 List<Map<String, Object>> memberships = new ArrayList<>();      
		    try {
		        System.out.println("Fetching membership data from database...");
		        Class.forName("oracle.jdbc.driver.OracleDriver");
		        try (Connection connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","SYSTEM","Bapsorg$1010")) {
		            String sql = "SELECT membership_type, twelve_months, three_months, one_month FROM AllinMembership";
		            try (PreparedStatement statement = connection.prepareStatement(sql);
		                    ResultSet resultSet = statement.executeQuery()) {
		                while (resultSet.next()) {
		                    Map<String, Object> membershipData = new HashMap<>();
		                    membershipData.put("membership_type", resultSet.getString("membership_type"));
		                    membershipData.put("twelve_months", resultSet.getDouble("twelve_months"));
		                    membershipData.put("three_months", resultSet.getDouble("three_months"));
		                    membershipData.put("one_month", resultSet.getDouble("one_month"));
		                    memberships.add(membershipData);    		                    
		                    String membershipType = resultSet.getString("membership_type");
		                    System.out.println("Membership Type: " + membershipType);
		                }
		                System.out.println("Membership data fetched from database successfully.");
		            }
		        }
		    } catch (ClassNotFoundException | SQLException e) {
		        e.printStackTrace();
		        System.out.println("Exception Message: " + e.getMessage());
		    }

		    return memberships;
	    }
	

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//doGet(request, response);
	}

}
