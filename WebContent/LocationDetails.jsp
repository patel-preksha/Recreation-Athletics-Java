<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%
    List<Map<String, Object>> locations = (List<Map<String, Object>>) request.getAttribute("locations");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Locations</title>

<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"> 
<style>
 
    h2 {
        margin-top: 20px;
        margin-left: 135px;
        padding: 10px 20px;
    }
    table {
        margin: 20px auto;
    }
    th, td {
        text-align: left;
    }
    tr:hover {
        background-color: #f5f5f5;
    }
    #id1 {
        color: #0077c8;
    }
     body, h1, h2, h3, p, ul, li, a {
    		margin: 0;
    		padding: 0;
		}
        body {
            font-family: Arial, sans-serif;
            background-color: #f7f7f7;
        }
   .header-container {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 1rem;
    background-color: #0077c8;
    color: #fff;
	}
	
	.logo {
	    flex: 1;
	}
	
	nav {
	    width: 60%; 
	    text-align: right;
	}
	
	nav ul {
	    list-style-type: none;
	    margin: 0;
	    padding: 0;
	}
	
	nav ul li {
	    display: inline-block;
	    margin-left: 20px;
	    margin-right: 25px;
	}
	
	nav ul li:first-child {
	    margin-left: 0;
	}
	
	nav ul li a {
	    color: #fff;
	    text-decoration: none;
	    padding: 10px;
	    border-radius: 5px;
	    transition: background-color 0.3s ease;
	     font-size:20px;
	}
	
	nav ul li a:hover {
	   /* background-color: #555;*/
	   background-color:#000000;
	     color: #fff;
	    text-decoration:none;
	}
	/* Custom CSS for venue cards */
	.venue-card {
	    transition: 0.5s;
	     height: 350px; /* Set the height */
	    width: 350px; /* Set the width */
	    overflow: hidden; /* Ensure content does not overflow */
	    margin: 10px; /* Add margin between cards */
	    display: inline-block; /* Display cards in a row */
	    vertical-align: top; /* Align cards to the top */
	    border: 1px solid #ccc; /* Add border for visual separation */
	    border-radius: 10px; /* Add border radius for rounded corners */
	}
	
	/* Pop-out effect on hover */
	.venue-card:hover {
	    transform: translateY(-10px);
	}
	
	/* Add shadow on hover */
	.venue-card:hover {
	    box-shadow: 0 4px 8px 0 rgba(0, 0, 0, 0.2);
	}
	
	/* Style for card headers */
	.card-header {
	    background-color: #007bff;
	    color: white;
	    
	}  
	.card-title{
	display: flex; /* Use flexbox */
	    justify-content: center; /* Center content horizontally */
	    align-items: center; /* Center content vertically */
	    height: 100%; 
	    font-size:25px;
	    
	}
	.li1{
	font-size:20px;
	}
	    
	   /* .paragraph {
	    margin: 20px;
	    text-align: justify;
	}*/
	
	.container1 {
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
            text-align: justify;
           /* width:50%*/
           
        }

</style>
</head>
<body>
<header>
        <div class="header-container">
           
                <div class="logo">
                    <h1>Recreation and Athletics</h1>
                </div>
                <nav>
                    <ul>
                        <li><a href="Home.jsp">Home</a></li>
                        <li><a href="sports.html">Sports and Activities</a></li>
                        <li><a href="/Project_GroupD/LocationServlet">Locations and Rentals</a></li>                       
                        <li><a href="Athlete/athlete-form.jsp">Athlete Registration</a></li>
                       <li><a href="/Project_GroupD/AllinMembership">Membership</a></li>
                       <li><a href="camps.jsp">Campus</a></li>
                        
                    </ul>
                </nav>
            </div>
        
    </header>

<br><br>
<div class="container">
   <!--  <h2>Locations</h2>
    <table class="table table-striped table-bordered">
        <thead class="thead-dark">
            <tr>
                <th>Facility Name</th>
                <th>Address</th>
                <th>Facility Hours</th>
                <th>Contact Number</th>
            </tr>
        </thead>
        <tbody>
            <% if (locations != null && !locations.isEmpty()) {
                for (Map<String, Object> location : locations) { %>
                    <tr>
                        <td id="id1"><%= location.get("facility_name") %></td>
                        <td><%= location.get("address") %></td>
                        <td><%= location.get("facility_hours") %></td>
                        <td><%= location.get("contact_number") %></td>
                    </tr>
                <% } } else { %>
                    <tr>
                        <td colspan="4">No locations available</td>
                    </tr>
                <% } %>
        </tbody>
    </table>
     -->
     <div class="container1">
      <div class="paragraph">
     
     <p>"Welcome to our recreation and athletics center! Situated amidst picturesque surroundings, our location boasts 
     state-of-the-art facilities designed to cater to all your fitness and leisure needs. Dive into relaxation at our pristine 
     pools, perfect for laps or lounging in the sun. Explore our expansive club grounds, offering ample space for various sports 
     and outdoor activities. Whether you're seeking a refreshing swim, a challenging game, or simply a place to unwind, our location 
     has it all. Join us and discover the ultimate destination for recreation and fitness enthusiasts alike."</p></div></div>
    <section id="venues" class="mt-5">
    <div class="container">
        <!-- <h2 class="text-center mb-4">Venues</h2> -->

        <!-- Top 3 Venues -->
        <div class="row">
        <% 
// Counter variable to generate dynamic Venue ID
int venueIdCounter = 1;
         if (locations != null && !locations.isEmpty()) {
                    		for (Map<String, Object> location : locations) { %>
            <!-- Venue 1 -->
            <div class="col-md-4 mb-4">
                <!-- Venue Card -->
                <div class="card venue-card">
                    <!-- Card Header -->
                    <div class="card-header">
                        <h5 class="card-title" >Venue <%= venueIdCounter %></h5>
                    </div>
                    <!-- Card Body -->

                    		                    <div class="card-body">
                        <ul  style="list-style-type: none;" class="li1">
    
                            <li><strong>Facility Name: </strong> <%= location.get("facility_name") %></li>
                            <li><strong>Address: </strong> <%= location.get("address") %></li>
                           <li><strong>Facility Hours: </strong> <%= location.get("facility_hours") %></li>
                            <li><strong>Contact Number: </strong> <%= location.get("contact_number") %></</li>
  
                        </ul> 
                    </div>
                </div>
            </div> <%
        // Increment the venue ID counter for the next iteration
        venueIdCounter++;
        } 
    } else { %> <p>No locations available</p> <% } %></div></div></section>
</div>
</body>
</html>
