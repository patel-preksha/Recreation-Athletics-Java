<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login Page</title>
    <style>
        body {
            font-family: 'Arial', sans-serif;
            background-image: url('your-background-image.jpg');
            background-size: cover;
            margin: 0;
            padding: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            height: 100vh;
        }

        .login-container {
            background-color: rgba(255, 255, 255, 0.8);
            border-radius: 10px;
            padding: 20px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
            width: 450px;
            /*height:500px;*/
        }

        h1 {
            color: #333;
            text-align: center;
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-size:20px;
        }

        input {
            width: 100%;
            padding: 8px;
            margin-bottom: 16px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }

        input[type="submit"] {
          /*  background-color: #4caf50;*/
          background-color:#0077c8;
            color: #fff;
            cursor: pointer;
            transition: background-color 0.3s;
            font-size:20px;
        }

        input[type="submit"]:hover {
           /* background-color: #45a049;*/
           background-color:#381460;
        }

        p {
            text-align: center;
            margin-top: 16px;
            color: #555;
        }

        a {
            /*color: #4caf50;*/
            color:#0077c8;
            text-decoration: none;
            transition: color 0.3s;
        }

        a:hover {
           /* color: #45a049;*/
            color:#381460;
         /*background-color:#381460;*/
        }

        p.error-message {
            color: red;
            text-align: center;
            margin-top: 16px;
        }
        #para1{
        font-weight:bold;
        font-size:20px;
        }
    </style>
</head>

<body>
    <div class="login-container">
        <h1>Hi, Welcome to register for Membership </h1><br>
        <p id="para1">Enter your details to log in your account</p><br><br>

        <%-- Display error message if present --%>
        <% String errorMessage = (String) request.getAttribute("errorMessage"); %>
        <% if (errorMessage != null) { %>
            <p class="error-message"><%= errorMessage %></p>
        <% } %>

        <form action="LoginCheck" method="post">
            <label for="username">Username:</label>
            <input type="text" id="username" name="username" required>
            <br>
            <label for="password">Password:</label>
            <input type="password" id="password" name="password" required>
            <br>
            <input type="submit" value="Login">
             <input type="submit" value="Back" onclick="window.location.href='/Project_GroupD/AllinMembership'">
        </form>
        <p>Don't have an account? <a href="SignUp.jsp">Create New Account</a></p>
    </div>
</body>

</html>
