<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Select Membership</title>
<style>

 body {
        font-family: Arial, sans-serif;
        background-color: #f7f7f7;
        color: #2e2e2e;
        margin: 0;
        padding: 0;
        background-image: url('Images/BGImg.png');
            background-size: cover; /* Cover the entire body */
            background-position: center top; /* Center the image vertically and horizontally at the top */
           height: 200px; /* Set the height of the background image */
            width: 100%; /* Set the width of the background image */
    }

    header, footer {
        background-color: #0077c8;
        color: #fff;
        padding: 10px;
        text-align: center;
    }

    .container {
        max-width: 1000px;
        margin: 0 auto;
        padding: 20px;
       
    }

    .user-info, .membership-details, .payment-form {
        background-color: #fff;
        padding: 20px;
        border-radius: 5px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        flex-basis: 48%; /* Each section takes up 48% of the width */
    }
    .block {
     display: flex; /* Use Flexbox to align sections */
        justify-content: space-between; /* Space between the two sections */
    }
 .payment-form{
 margin-top:20px;
 margin-right:20px;
 }
    h1, h2, h3 {
        color: #0077c8;
    }

    label {
        color: #2e2e2e;
    }

    select, input[type="text"] {
        width: 100%;
        padding: 10px;
        margin-bottom: 10px;
        border: 1px solid #ccc;
        border-radius: 5px;
        box-sizing: border-box;
    }

    table {
        width: 100%;
        border-collapse: collapse;
    }

    th, td {
        padding: 8px;
        text-align: left;
        border-bottom: 1px solid #ddd;
    }

    th {
        background-color: #0077c8;
        color: #fff;
    }

    .payment-button {
        background-color: #381460;
        color: #fff;
        border: none;
        border-radius: 5px;
        padding: 10px 20px;
        cursor: pointer;
        transition: background-color 0.3s ease;
    }

    .payment-button:hover {
        background-color: #54298e;
    }
</style>
<script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
    
 // Function to redirect to the login page
    function redirectToLogin() {
        window.location.href = 'LoginPage.jsp'; // Change the URL to your login page
    }

    // Function to reset the idle timer
    function resetIdleTimer() {
        clearTimeout(idleTimer);
        idleTimer = setTimeout(redirectToLogin, 15000); // 5000 milliseconds = 5 seconds
    }

    // Initialize the idle timer
    let idleTimer;
    resetIdleTimer();

    // Add event listeners to reset the idle timer when user interacts with the page
    document.addEventListener('mousemove', resetIdleTimer);
    document.addEventListener('keypress', resetIdleTimer);
   
        $(document).ready(function() {
            $(document).on('change', '#membershipType', function() {
                var membershipType = $(this).val();
                $.post('MembershipServlet', { membershipType: membershipType, timestamp: new Date().getTime() })
                    .done(function(data) {
                        $('tbody').html(data);
                    })
                    .fail(function(jqXHR, textStatus, errorThrown) {
                        console.error('AJAX Error:', textStatus, errorThrown);
                        // Handle the error gracefully (e.g., display an error message to the user)
                    });
            });
        });        
</script>
</head>
<body>
 <div class="container">

<div class="block">
   <div class="container">
    <div class="user-info"> 
			<!-- First Div -->          
            <% String firstName = (String) request.getAttribute("firstName"); %>
            <h1>Hi <%= firstName %>! Get started with your membership registration today!"</h1>
            <p>Address: <%= request.getAttribute("address") %></p>
            <p>Contact Number: <%= request.getAttribute("contactInfo") %></p>
            <h2>Membership Details</h2>
    		<form action="MembershipServlet" method="post">
		        <label for="membershipType">Select Membership Type:</label>
		        <select name="membershipType" id="membershipType">
		        <option value="" selected disabled>Type</option> <!-- Default selection -->
		        	 <option value="allin">Allin Membership</option>            
		             <option value="fit">Fit Membership</option>
		             <option value="swim1">Swim Membership</option>
		           
		        </select>
		       <!--  <input type="submit" value="Submit"> -->
		    </form>
		    <hr>
		    <h3>Membership Data</h3>
		    <table border="1">
		        <thead>
		            <tr>
		                <th>Type</th>
		                <th>12 Months</th>
		                <th>3 Months</th>
		                <th>1 Months</th>
		            </tr>
		        </thead>
		        <tbody>
		            <!-- Table rows will be populated dynamically -->
		        </tbody>
		    </table>
		    
		          <hr>
		          <br>
		             <h3>Membership Details</h3>
            <form action="MembershipRegistration" method="post">
            <!-- Membership Name dropdown -->
		    <label for="membershipName">Membership Name:</label>
		    <select id="membershipName" name="membershipName">
		      <!--    <option value="allin">Allin</option>-->
		      <option value="AllinMembership">Allin</option>
		        <option value="SwimMembership">Swim</option>
		        <option value="FitMembership">Fit</option>
		    </select>
		    <br><br>
		    
		    <!-- Membership Type dropdown -->
		    <label for="membershipType">Membership Type New:</label>
		    <select id="membershipType" name="membershipType">
		        <option value="Adult">Adult</option>
		        <option value="Full-time students">Student</option>
		        <option value="Older adults">Older adults</option>
		        <option value="Youth">Youth</option>
		        <option value="Person with disability">Person with Disability</option>
		    </select>
		    <br><br>
		    
		    <!-- Time Period dropdown -->
		    <label for="timePeriod">Time Period:</label>
		    <select id="timePeriod" name="timePeriod">
		        <option value="twelve_months">12 Months</option>
		        <option value="three_months">3 Months</option>
		        <option value="one_month">1 Month</option>
		    </select>
		    <br><br>		    
		   <input type="submit" class="payment-button" id="generateAmountButton" value="Generate Amount">
<br><br>
</form> </div> </div>
		        
		          </div>  
		                
			</div>
		  

</body>
</html>