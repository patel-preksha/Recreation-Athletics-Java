<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<style>
    body {
        background-color: #f7f7f7;
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
    }

    .container {
        background-color: #fff;
        padding: 40px;
        border-radius: 10px;
        box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
        width: 500px;
    }

    .container h1 {
        text-align: center;
        color: #0077c8;
        margin-bottom: 30px;
    }

    form {
        margin-top: 20px;
    }

    label {
        display: inline-block;
        width: 120px;
        margin-bottom: 15px;
        color: #2e2e2e;
    }

    input[type="text"] ,input[type="email"],input[type="tel"]{
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 5px;
        width: calc(100% - 140px);
        margin-bottom: 15px;
        font-size: 16px;
    }

    button {
        background-color: #0077c8;
        border: none;
        color: #fff;
        padding: 12px 24px;
        text-align: center;
        text-decoration: none;
        display: inline-block;
        font-size: 18px;
        margin-top: 20px;
        cursor: pointer;
        border-radius: 5px;
        width: 100%;
    }

    a {
        color: #0077c8;
        text-decoration: none;
        display: block;
        margin-top: 20px;
        text-align: center;
        font-size: 16px;
    }
</style>
</head>
<body>
 <div class="container">
<h1>Edit Athlete Details</h1>
    
    <%-- Display error messages if any --%>
    <% String error = request.getParameter("error");
       if (error != null && !error.isEmpty()) { %>
        <p>Error: <%= error %></p>
    <% } %>
    
    <%-- Form to edit athlete details --%> 
  <!--   <form action="UpdateAthlete1" method="post">-->
  <form action="UpdateAthlete1" method="post">
        <input type="hidden" name="id" value="<%= request.getAttribute("id") %>">
        <label for="name">Name:</label>
        <input type="text" id="name" name="name" value="<%= request.getAttribute("name") %>"><br>
        <label for="email">Email:</label>
		<input type="email" id="email" name="email" value="<%= request.getAttribute("email") %>"><br>

		<label for="contactNumber">Phone:</label>
		<input type="tel" id="contact" name="contactNumber" value="<%= request.getAttribute("contactNumber") %>"><br>
        
        <label for="age">Age:</label>
        <input type="text" id="age" name="age" value="<%= request.getAttribute("age") %>"><br>
        
        <label for="gender">Gender:</label>
        <input type="text" id="gender" name="gender" value="<%= request.getAttribute("gender") %>"><br>
        
        <label for="sports">Sports:</label>
       <!--  <input type="text" id="sports" name="sports" value="<%= request.getAttribute("sports") %>"><br> -->
        
        
         <select id="sports" name="sports" required>
        <option value="" disabled>Select Sport</option>
        <option value="Running" <%= "Running".equals(request.getAttribute("sports")) ? "selected" : "" %>>Running</option>
        <option value="Swimming" <%= "Swimming".equals(request.getAttribute("sports")) ? "selected" : "" %>>Swimming</option>
        <option value="Cycling" <%= "Cycling".equals(request.getAttribute("sports")) ? "selected" : "" %>>Cycling</option>
        <option value="Basketball" <%= "Basketball".equals(request.getAttribute("sports")) ? "selected" : "" %>>Basketball</option>
        <option value="Soccer" <%= "Soccer".equals(request.getAttribute("sports")) ? "selected" : "" %>>Soccer</option>
        <option value="Volleyball" <%= "Volleyball".equals(request.getAttribute("sports")) ? "selected" : "" %>>Volleyball</option>
        <option value="Yoga" <%= "Yoga".equals(request.getAttribute("sports")) ? "selected" : "" %>>Yoga Classes</option>
        <option value="Zumba" <%= "Zumba".equals(request.getAttribute("sports")) ? "selected" : "" %>>Zumba</option>
        <option value="Rock Climbing" <%= "Rock Climbing".equals(request.getAttribute("sports")) ? "selected" : "" %>>Rock Climbing</option>
        <option value="Tennis" <%= "Tennis".equals(request.getAttribute("sports")) ? "selected" : "" %>>Tennis</option>
    </select><br>
        
        
        
        
        <button type="submit">Update</button>
        <p class="message">${message}</p>
        
    </form>
    
    <a href="Athlete/athlete-form.jsp">Back to Main Page</a>
    </div>
      
    <script src="../Validation/SignupValidation.js"></script>
</body>
</html>