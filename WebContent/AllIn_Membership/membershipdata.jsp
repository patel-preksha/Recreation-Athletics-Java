<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
    <%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%
    List<Map<String, Object>> memberships = (List<Map<String, Object>>) request.getAttribute("memberships");
%>
<!DOCTYPE html>
<html>
<head>
<!-- <meta charset="ISO-8859-1"> -->
<meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Insert title here</title>
<style>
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
		    width: 60%; /* Fixed width for the navigation */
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
		    /*background-color: #555;*/
		     background-color:#000000;
		     color: #fff;
		    text-decoration:none;
		}
		h2 {
		    color: #007bff;
		    margin-top: 10px;
		    margin-bottom: 5px;
		}
		
		h3 {
		    margin-top: 10px;
		    margin-bottom: 5px;
		}
		
		p {
		    margin-bottom: 10px;
		
		}
		
		ul {
		    margin-bottom: 10px;
		    padding-left: 20px;
		}
		
		table {
		    border-collapse: collapse;
		    width: 100%;
		}
		
		th, td {
		    border: 1px solid #ccc;
		    padding: 8px;
		    text-align: left;
		}
		
		th {
		    background-color: #f2f2f2;
		}
		
		/* Specific styles */
		.container {
		    max-width: 800px;
		    margin: 0 auto;
		    padding: 20px;
		}
		
		.membership-details {
		    background-color: #fff;
		    padding: 20px;
		    margin-bottom: 20px;
		    border-radius: 10px;
		    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
		}
		
		.membership-options {
		    display: flex;
		    flex-wrap: wrap;
		    justify-content: center;
		    gap: 20px;
		}
		
		.membership-option {
		    border: 1px solid #ccc;
		    border-radius: 5px;
		    padding: 20px;
		    flex: 1 1 300px;
		    text-align: center;
		   
		}
		
		.membership-option button {
		    background-color: #007bff;
		    color: #fff;
		    border: none;
		    padding: 10px 20px;
		    border-radius: 5px;
		    cursor: pointer;
		    transition: background-color 0.3s ease;
		}
		
		.membership-option button:hover {
		    background-color: #0056b3;
		}
		
		.footer_font_style {
		    background-color: #0077c8;
		    color: #fff;
		    text-align: center;
		    padding: 20px 0;
		}
		
		.footer_font_style h2 {
		            text-align: center;
		            color: rgb(247, 247, 251);
		            font-size: 17px;
		        }
		
		.footer_font_style p {
		            text-align: center;
		            color: rgb(244, 244, 251);
		            font-size: 17px;
		            margin:0;
		        }
		
		.footer-social img {
		    width: 30px;
		    margin: 0 5px;
		}
		
		
		/* Dropdown button */
		.dropbtn {
		    color: #fff;
		    text-decoration: none;
		    padding: 10px;
		    border-radius: 5px;
		    transition: background-color 0.3s ease;
		}
		
		/* Dropdown container */
		.dropdown {
		    position: relative;
		}
		
		/* Dropdown content */
		.dropdown-content {
		    display: none;
		    position: absolute;
		    background-color: #f9f9f9;
		    min-width: 160px;
		    box-shadow: 0px 8px 16px 0px rgba(0,0,0,0.2);
		    z-index: 1;
		    border-radius: 0 0 5px 5px;
		    width: auto; 
		    min-width: 100%;
		    white-space: nowrap; 
		}
		
		/* Show dropdown content on hover */
		.dropdown:hover .dropdown-content {
		    display: block;
		}
		
		/* Dropdown links */
		.dropdown-content a {
		    display: block;
		    padding: 10px 15px;
		    color: #0000FF;
		    text-decoration: none;
		    border-radius: 0;
		    transition: background-color 0.3s ease;
		    line-height: 30px; /* Adjust line height for vertical alignment */
		    text-align: center; /* Center text horizontally */
		    /*margin-left:30px;*/
		}
		
		/* Change color of dropdown links on hover */
		.dropdown-content a:hover {
		    background-color: #FFFFFF;
		    color:#0000FF;
		}
		
		/* Hide checkbox */
		input[type="checkbox"] {
		    display: none;
		}
		
		/* Show the dropdown content when checkbox is checked */
		input[type="checkbox"]:checked + .dropdown-content {
		    display: block;
		}
</style>
</head>
<body>
<header>
        <div class="header-container">
            <!--<div class="wrapper">-->
                <div class="logo">
                    <h1>Recreation and Athletics</h1>
                </div>
                <nav>
                    <ul>
                        <li><a href="Home.jsp">Home</a></li>
                        <li><a href="sports.html">Sports and Activities</a></li>
                        <li><a href="/Project_GroupD/LocationServlet">Locations and Rentals</a></li>                       
                        <li><a href="Athlete/athlete-form.jsp">Athlete Registration</a></li>
			<li>
			<div class="dropdown">
			    <a href="#" class="dropbtn">Membership</a>
			    <input type="checkbox" id="dropdownCheckbox"> <!-- Checkbox for toggling dropdown -->
			    <ul class="dropdown-content">
			        <a href="/Project_GroupD/AllinMembership">AllIn Membership</a>
			        <a href="/Project_GroupD/SwimMembership">Swim Membership</a>
			        <a href="/Project_GroupD/FitMembership">Fit Membership</a>
			        <!-- Add more sports or activities as needed -->
			    </ul>
			</div></li>
			<li><a href="camps.jsp">Campus</a></li>
			                    </ul>
			                </nav>
			            </div>
     </header>
    <div class="container">
            <div class="membership-details">
        <h2>All-In Membership</h2>
        <p>The all-in membership is great for those who like a variety of activities and programs. 
        Get unlimited access to all amenities anda free 45-minute consultation with a personal trainer.
        Our memberships make it easy to get more recreation and fitness into your budget and busy life.</p>
        <p>We offer a variety of membership types and pricing options to help you customize your 
            visits based on amenities and frequency that best suits your needs. 
            All memberships grant Town-wide access, unless otherwise specified.</p>
        <p>A membership (Adult memberships only) can be purchased through your Recreation Account. 
            Youth and student memberships must be purchased in person, at 
            a Recreation facility. A parent/guardian must be present for any 
            membership purchase for individuals 17 years and under.</p></div>
        <div class="membership-details">
            <h2>Benefits</h2>
            <ul>
                <li>New! Unlimited access to 20 virtual fitness drop-in group exercise classes each week</li>
                <li>Over 350 drop-in group exercise classes per week</li>
                <li>Water exercise classes</li>
                <li>Fully equipped weight and cardiovascular equipment rooms</li>
                <li>Therapeutic pool time at 5 warm water (92°F) pools</li>
                <li>Snoezelen pool program</li>
                <li>Gym court sports</li>
                <li>Accessible pool equipment and change rooms</li>
                <li>Dry saunas and steam rooms</li>
            </ul>
        </div>
        <div class="membership-details">
            <h2>How much it costs</h2>
            <p>Choose from 12 months, 3 months, or 1-month membership options.</p>
            <ul><li>Discounted rates apply for youths (10-17 years)</li>
            <li>full-time students, older adults (55 and above)</li>
            <li>and persons with a disability. Proof is required for discounted rates.</li></ul>
            <h2>All-in membership rates</h2>
<table border="1">
    <thead>
        <tr>
            <th>Membership Type</th>
            <th>12 Months</th>
            <th>3 Months</th>
            <th>1 Month</th>
        </tr>
    </thead>
    <tbody>
        <% if (memberships != null && !memberships.isEmpty()) {
            for (Map<String, Object> membership : memberships) { %>
                <tr>
                    <td><%= membership.get("membership_type") %></td>
                    <td><%= membership.get("twelve_months") %></td>
                    <td><%= membership.get("three_months") %></td>
                    <td><%= membership.get("one_month") %></td>
                </tr>
        <% } } else { %>
            <tr>
                <td colspan="4">No membership data available</td>
            </tr>
        <% } %>
    </tbody>
</table><br>
 <ul>
                <li>All prices exclude tax and non-resident fee</li>
                <li>10% membership discount if purchased by 2 or more members of the same immediate family</li>
                <li>Corporate discount of 20% on fitness memberships for groups of 10 or more</li>
                <li>Discounts can only be applied to memberships purchased in-person</li>
            </ul>
            <p>To purchase an All-in membership, please visit your nearest community center. Adult All-in memberships can also be purchased 
            <a href="AllIn_Membership/allInOneMonth.html" style="font-size:18px; font-weight:bold;">Online</a>.
            To access virtual fitness classes, members must opt-in monthly to the All-in With Virtual: One Month at no additional cost.</p>
            <p>Prior to the purchase of any fitness membership or visits, youth are required to have a parent or guardian complete an annual Youth membership eligibility consent in person.
            If you are not satisfied or need to cancel your membership, you may do so at any time and receive a pro-rated refund.</p>
        </div>
    </div>
    <footer class="footer">
        <div class="footer_font_style">
            <h2><span>Recreation & Athletics</span></h2>
            <p>Address: B8T1K7 Mississauga, ON</p>
            <p>Phone: 223-654-4524</p>
            <p>recreation&athletics@example.com</p>
            <div class="footer-social">
                <img src="Images/facebook.png">
                <img src="Images/instagram.png">
                <img src="Images/twitter.png">
            </div>
        </div>
    </footer>
</body>
</html>