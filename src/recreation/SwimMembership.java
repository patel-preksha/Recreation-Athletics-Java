package recreation;

import java.io.IOException;
import java.sql.Connection;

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
 * Servlet implementation class SwimMembership
 */
@WebServlet("/SwimMembership")
public class SwimMembership extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SwimMembership() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		List<Map<String, Object>> swimMemberships = getSwimMembershipDataFromDatabase();
		request.setAttribute("swimMemberships", swimMemberships);
		System.out.println("Before");
		request.getRequestDispatcher("Swim_Membership/Swim.jsp").forward(request, response);
		System.out.println("After");
		}

		private List<Map<String, Object>> getSwimMembershipDataFromDatabase() {
		    List<Map<String, Object>> swimMemberships = new ArrayList<>();      
		    try {
		        System.out.println("Fetching swim membership data from database...");
		        Class.forName("oracle.jdbc.driver.OracleDriver");
		        try (Connection connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","SYSTEM","Bapsorg$1010")) {
		            String sql = "SELECT membership_type, twelve_months, three_months, one_month FROM SwimMembership";
		            try (PreparedStatement statement = connection.prepareStatement(sql);
		                    ResultSet resultSet = statement.executeQuery()) {
		                while (resultSet.next()) {
		                    Map<String, Object> swimMembershipData = new HashMap<>();
		                    swimMembershipData.put("membership_type", resultSet.getString("membership_type"));
		                    swimMembershipData.put("twelve_months", resultSet.getDouble("twelve_months"));
		                    swimMembershipData.put("three_months", resultSet.getDouble("three_months"));
		                    swimMembershipData.put("one_month", resultSet.getDouble("one_month"));
		                    swimMemberships.add(swimMembershipData);    
		                    
		                    String membershipType = resultSet.getString("membership_type");
		                    System.out.println("Swim Membership Type: " + membershipType);
		                }
		                System.out.println("Swim membership data fetched from database successfully.");
		            }
		        }
		    } catch (ClassNotFoundException | SQLException e) {
		        e.printStackTrace();
		        System.out.println("Exception Message: " + e.getMessage());
		    }

		    return swimMemberships;
		}
	

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//doGet(request, response);
	}

}
