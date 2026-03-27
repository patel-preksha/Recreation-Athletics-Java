<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Signup Page</title>
<style>
    body {
        font-family: Arial, sans-serif;
        background-color: #f0f0f0;
        margin: 0;
        padding: 0;
    }
    .login-container {
        width: 50%;
        margin: 50px auto;
        background-color: #fff;
        border-radius: 8px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        padding: 20px;
    }
    h2 {
        text-align: center;
        color: #333;
    }
    .error-message {
        color: #ff0000;
        text-align: center;
    }
    form {
        width: 100%;
    }
    .form-part {
        width: 48%;
        float: left;
        margin-right: 2%;
        background-color: #f9f9f9;
        padding: 20px;
        border-radius: 8px;
        box-shadow: 0 0 8px rgba(0, 0, 0, 0.1);
        box-sizing: border-box;
    }
    .form-part:last-child {
        margin-right: 0;
    }
    input[type="text"],
    input[type="password"],
    input[type="email"],
    select {
        width: calc(100% - 16px);
        padding: 8px;
        margin: 5px 0;
        box-sizing: border-box;
    }
    input[type="submit"] {
       /* background-color: #4caf50;*/
        background-color:#0077c8;
        color: #fff;
        padding: 10px 15px;
        border: none;
        border-radius: 4px;
        margin-top: 20px;
        font-size: 16px;
        cursor: pointer;
        float: right;
    }
    input[type="submit"]:hover {
       /* background-color: #45a049;*/
       background-color:#381460;
       
    }
    .clearfix::after {
        content: "";
        clear: both;
        display: table;
    }
</style>
</head>
<body>
    <div class="login-container">
        <h2>SignUp Page</h2>

        <%-- Display error message if present --%>
        <% String errorMessage = (String) request.getAttribute("errorMessage"); %>
        <% if (errorMessage != null) { %>
            <p class="error-message"><%= errorMessage %></p>
        <% } %>

        <form id="signupForm" action="SignUpDetails" method="post">
            <div class="form-part" id="personalInformation">
                <h3>Personal Information</h3>
                <label for="first_name">First Name:</label>
                <input type="text" id="first_name" name="first_name" required>
                <br>
                <!-- Add other personal information fields here -->
                                <label for="last_name">Last Name:</label>
                <input type="text" id="last_name" name="last_name" required>
                <br>
                <label for="email">Email:</label>
                <input type="email" id="email" name="email" required>
                <br>
                <label for="password">Password:</label>
                <input type="password" id="password" name="password" required>
                <br>
                <label for="confirm_password">Confirm Password:</label>
                <input type="password" id="confirm_password" name="confirm_password" required>
                <br>
                <label for="gender">Gender:</label>
                <select id="gender" name="gender" required>
                    <option value="Male">Male</option>
                    <option value="Female">Female</option>
                    <option value="Other">Other</option>
                </select>
                <br>
                <label for="contact">Contact No:</label>
                <input type="text" id="contact" name="contact" required>
            </div>
            <div class="form-part" id="addressInformation">
                <h3>Address Information</h3>
                <label for="address">Address:</label>
                <input type="text" id="address" name="address" required>
                <br>
                 <label for="country">Country:</label>
                <input type="text" id="country" name="country" required>
                <br>
                <label for="city">City:</label>
                <input type="text" id="city" name="city" required>
                <br>
                <label for="province">Province:</label>
                <input type="text" id="province" name="province" required>
                <br>
                <label for="postal_code">Postal Code:</label>
                <input type="text" id="postal_code" name="postal_code" required><br><br><br><br><br><br><br>
            </div>
            <div class="clearfix"></div>
            <input type="submit" value="Signup">
        </form>

        <p>Already have an account? <a href="LoginPage.jsp">Login</a></p>
    </div>
    <script src="SignupValidation.js"></script>
</body>
</html>
