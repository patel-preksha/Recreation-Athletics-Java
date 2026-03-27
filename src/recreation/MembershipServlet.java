package recreation;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class MembershipServlet
 */
@WebServlet("/MembershipServlet")
public class MembershipServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public MembershipServlet() {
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
String membershipType = request.getParameter("membershipType");
        
        
        
        // JDBC connection and data retrieval
        try {
        	System.out.println("Before1");
            Class.forName("oracle.jdbc.driver.OracleDriver");
            Connection con = DriverManager.getConnection("jdbc:oracle:thin:@localhost:1521:xe","SYSTEM","Bapsorg$1010");
            String sql = "";
            if ("allin".equals(membershipType)) {            	
                sql = "SELECT membership_type, twelve_months, three_months,one_month FROM AllinMembership";
            } 
            if ("fit".equals(membershipType)) {           
                    sql = "SELECT membership_type, twelve_months, three_months,one_month FROM FitMembership";
               }
           if ("swim1".equals(membershipType)) {
            	System.out.println("Before13 Swim");                
                 sql = "SELECT membership_type, twelve_months, three_months,one_month FROM SwimMembership";
                 System.out.println("Before13 Swim After");
            }
           
            PreparedStatement ps = con.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            
            // Prepare HTML table rows
            StringBuilder htmlRows = new StringBuilder();
            while (rs.next()) {
                htmlRows.append("<tr>");
                htmlRows.append("<td>").append(rs.getString("membership_type")).append("</td>");
                htmlRows.append("<td>").append(rs.getString("twelve_months")).append("</td>");
                htmlRows.append("<td>").append(rs.getString("three_months")).append("</td>");
                htmlRows.append("<td>").append(rs.getString("one_month")).append("</td>");
                htmlRows.append("</tr>");
                System.out.println("Beforesjdhfb");
            }
            con.close();
            System.out.println("Before555555");
            // Send HTML response
            response.setContentType("text/html");
            PrintWriter out = response.getWriter();
            out.println(htmlRows.toString());
        } catch (Exception e) {
            e.printStackTrace();
        }
	}

}
