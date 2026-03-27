package recreation;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

/**
 * Servlet implementation class RegisterServlet
 */
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public RegisterServlet() {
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
		String firstName = request.getParameter("first_name");
        String lastName = request.getParameter("last_name");
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String address = request.getParameter("address");
        String contact = request.getParameter("contact");

        // Validate the data
        if (isEmpty(firstName) || isEmpty(lastName) || isEmpty(username) || isEmpty(password) || isEmpty(address)
                || isEmpty(contact)) {
            // Handle empty fields (redirect to an error page)
            response.sendRedirect("error.jsp");
            return;
        }

        // Validate email address
        if (!isValidEmailAddress(username)) {
            // Handle invalid email address (redirect to an error page)
            response.sendRedirect("error.jsp");
            return;
        }

        // Validate contact number
        if (!isValidContactNumber(contact)) {
            // Handle invalid contact number (redirect to an error page)
            response.sendRedirect("error.jsp");
            return;
        }

        // Other validation logic can be added as needed

        // Create a User object with the form data
        User user = new User();
        user.setFirstName(firstName);
        user.setLastName(lastName);
        user.setUsername(username);
        user.setPassword(password);
        user.setAddress(address);
        user.setContact(contact);

        // Perform any additional processing or validation if needed

        // Forward the user object to another servlet or JSP for further processing
        request.setAttribute("user", user);
        request.getRequestDispatcher("/success.jsp").forward(request, response);
    }

    // Simple email validation method
    private boolean isValidEmailAddress(String email) {
        // You can use a more sophisticated email validation logic if needed
        return email.matches("^[a-zA-Z0-9_]+@[a-zA-Z]+\\.[a-zA-Z]{2,4}$");
    }

    // Simple contact number validation method
    private boolean isValidContactNumber(String contact) {
        // You can use a more sophisticated contact number validation logic if needed
        return contact.matches("^\\d{10}$");
    }

    // Simple method to check if a string is empty
    private boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }
}


