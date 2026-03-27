<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Discard Data</title>
<link rel="stylesheet" href="header1.css">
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
 <h1>Delete Athlete Information</h1>
    
    <%-- Display any error messages if available --%>
   

    <form action="../DeleteAthlete" method="post">
        <label for="id">Enter Athlete ID</label>
        <input type="text" id="id" name="id"><br>
        <button type="submit">Delete</button>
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