<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
<style>
		.container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            margin-top:70px;
        }
        .paragraph {
            background-color: #fff;
            padding: 30px;
            border-radius: 20px;
            margin-bottom: 40px;
           /* font-size: 1.2em;*/
           font-size:30px;
            line-height: 1.6;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            text-align: center;
           /* width:50%*/
           
        }
		a {
		            display: inline-block;
		            background-color: #381460;
		            color: #fff;
		            text-decoration: none;
		            padding: 15px 20px;
		            border-radius: 5px;
		            margin-bottom: 10px;
		            transition: background-color 0.3s ease;
		            text-align: center;
		        }
		        a:hover {
		            background-color: #5c3f7a;
		        }
		        .c1{
		        color: #007bff;
		        }
</style>
</head>
<body>
   
    <div class="container">
        <div class="paragraph">
    <p>
    	Thank you for choosing our <i class="c1" ><%= request.getAttribute("membershipName") %> </i>membership program! Your decision to 
    	join us marks the beginning of an exciting journey towards unlocking a world of exclusive benefits and privileges 
    	tailored just for you. We're thrilled to have you onboard, and we can't wait to accompany you on this enriching 
    	experience as a <i class="c1" ><%= request.getAttribute("membershipType") %> </i>member.</p>
    	<a href="Home.jsp">Go To Main Page</a>
    	          <a href="/Project_GroupD/LogoutServlet" class="payment-button">Logout</a>
    	</div>
    	
    <!-- <p>Name: <%= request.getAttribute("membershipName") %></p>
    <p>Type: <%= request.getAttribute("membershipType") %></p>
    <p>Time: <%= request.getAttribute("timePeriod") %></p> -->
</body>
</html>