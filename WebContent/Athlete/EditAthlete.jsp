<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.*" %>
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
        width: 80%;
    }

    h1 {
        color: #0077c8;
        text-align: center;
    }

    form {
        margin: 20px auto;
        text-align: center;
    }

    label {
        display: block;
        margin-bottom: 5px;
        color: #2e2e2e;
        font-size:20px;
    }

    input[type="text"] {
        padding: 8px;
        border: 1px solid #0077c8;
        border-radius: 4px;
        margin-bottom: 10px;
    }

    button {
        background-color: #381460;
        border: none;
        color: #fff;
        padding: 10px 20px;
        text-align: center;
        text-decoration: none;
        display: inline-block;
        font-size: 16px;
        margin-top: 10px;
        cursor: pointer;
        border-radius: 5px;
    }

    p.error {
        color: red;
        text-align: center;
    }
</style>

</head>
<body>
  <div class="container">
<h1>Edit Athlete Details</h1>
    <%-- Display input field for ID --%>
    <form action="../UpdateAthlete" method="post">
        <label for="id">Enter Athlete ID</label><br>
        <input type="text" name="id"><br>
        <button type="submit">Submit</button><br><br>
        <% 
        // Check if error message exists in request attributes
        String errorMessage = (String) request.getAttribute("errorMessage");
        if (errorMessage != null) {
    %>
        <p style="color: red;"><%= errorMessage %></p>
    <% } %>

    </form>
            

   </div>
</body>
</html>