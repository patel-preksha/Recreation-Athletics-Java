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

@WebServlet("/LocationServlet")
public class LocationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Map<String, Object>> locations = getLocationsFromDatabase();
        request.setAttribute("locations", locations);
        request.getRequestDispatcher("/LocationDetails.jsp").forward(request, response);
    }
    private List<Map<String, Object>> getLocationsFromDatabase() {
        List<Map<String, Object>> locations = new ArrayList<>();      
        try {
        	System.out.println("Before");
            
        	Class.forName("oracle.jdbc.driver.OracleDriver");
            try (Connection connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","SYSTEM","Bapsorg$1010")) {
          
                //String sql = "SELECT location_id, facility_name,date_column,address,time_column FROM Locations";
            	String sql = "SELECT location_id, facility_name,address,facility_hours,contact_number FROM Location_New";
                try (PreparedStatement statement = connection.prepareStatement(sql);
                        ResultSet resultSet = statement.executeQuery()) {
                    while (resultSet.next()) {
                        Map<String, Object> location = new HashMap<>();
                        location.put("location_id", resultSet.getInt("location_id"));
                        location.put("facility_name", resultSet.getString("facility_name"));
                        location.put("address", resultSet.getString("address"));
                        location.put("facility_hours", resultSet.getString("facility_hours"));
                        location.put("contact_number", resultSet.getString("contact_number"));
                    	locations.add(location);    
                    	String facilityName = resultSet.getString("facility_name");
                        System.out.println("Facility Name: " + facilityName);
                    }
                    System.out.println("Before123");
                }
            }
        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            System.out.println("Exception Message: " + e.getMessage());
        }
        return locations;
    }
}
