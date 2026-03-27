package recreation;

import java.io.IOException;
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
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
/**
 * Servlet implementation class FitMembership
 */
@WebServlet("/FitMembership")
public class FitMembership extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public FitMembership() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		
		List<Map<String, Object>> fitMemberships = getFitMembershipDataFromDatabase();
		request.setAttribute("fitMemberships", fitMemberships);
		System.out.println("Before");
		request.getRequestDispatcher("Fit_Membership/Fit.jsp").forward(request, response);
		System.out.println("After");
		}

		private List<Map<String, Object>> getFitMembershipDataFromDatabase() {
		    List<Map<String, Object>> fitMemberships = new ArrayList<>();      
		    try {
		        System.out.println("Fetching fit membership data from database...");
		        Class.forName("oracle.jdbc.driver.OracleDriver");
		        try (Connection connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","SYSTEM","Bapsorg$1010")) {
		            String sql = "SELECT membership_type, twelve_months, three_months, one_month FROM FitMembership";
		            try (PreparedStatement statement = connection.prepareStatement(sql);
		                    ResultSet resultSet = statement.executeQuery()) {
		                while (resultSet.next()) {
		                    Map<String, Object> fitMembershipData = new HashMap<>();
		                    fitMembershipData.put("membership_type", resultSet.getString("membership_type"));
		                    fitMembershipData.put("twelve_months", resultSet.getDouble("twelve_months"));
		                    fitMembershipData.put("three_months", resultSet.getDouble("three_months"));
		                    fitMembershipData.put("one_month", resultSet.getDouble("one_month"));
		                    fitMemberships.add(fitMembershipData);    
		                    
		                    String membershipType = resultSet.getString("membership_type");
		                    System.out.println("Fit Membership Type: " + membershipType);
		                }
		                System.out.println("Fit membership data fetched from database successfully.");
		            }
		        }
		    } catch (ClassNotFoundException | SQLException e) {
		        e.printStackTrace();
		        System.out.println("Exception Message: " + e.getMessage());
		    }

		    return fitMemberships;
		
		
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
	//	doGet(request, response);
	}

}
