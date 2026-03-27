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
 * Servlet implementation class ViewAthlete
 */
@WebServlet("/ViewAthlete")
public class ViewAthlete extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ViewAthlete() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		//response.getWriter().append("Served at: ").append(request.getContextPath());
		 System.out.println("Before1");
		 List<Map<String, Object>> athleteList = new ArrayList<>();
	        try (Connection connection = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe", "SYSTEM","Bapsorg$1010")) {
	            try (Statement statement = connection.createStatement();
	                    ResultSet resultSet = statement.executeQuery("SELECT * FROM athletes")) {
	                while (resultSet.next()) {
	                    Map<String, Object> athlete = new HashMap<>();
	                    athlete.put("id", resultSet.getInt("id"));
	                    athlete.put("name", resultSet.getString("name"));
	                    athlete.put("age", resultSet.getInt("age"));
	                    athlete.put("gender", resultSet.getString("gender"));
	                    //athlete.put("date", resultSet.getString("date_of_booking"));
	                   // athlete.put("date", resultSet.getString("TO_CHAR(date_of_booking, 'YYYY-MM-DD')"));
	                    athlete.put("sports", resultSet.getString("sports"));
	                    athleteList.add(athlete);
	                    System.out.println("Before12");
	                }
	            }
	        } catch (SQLException e) {
	            e.printStackTrace();
	        }
	        System.out.println("Before123");
	        request.setAttribute("athleteList", athleteList);
	        RequestDispatcher dispatcher = request.getRequestDispatcher("Athlete/ViewAthlete.jsp");
	        dispatcher.forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		doGet(request, response);
	}

}
