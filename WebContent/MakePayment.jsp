<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Make Payment</title>
<style>
body {
        font-family: Arial, sans-serif;
        background-color: #f7f7f7;
        color: #2e2e2e;
        margin: 0;
        padding: 0;
    }

 .payment-form{
 margin-top:20px;
 margin-right:20px;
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
    .user-info, .membership-details, .payment-form {
        background-color: #fff;
        padding: 20px;
        border-radius: 5px;
        box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        flex-basis: 48%; /* Each section takes up 48% of the width */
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
</style>
</head>
<body>
<div class="container">
    <div class="user-info">
 <div class="payment-form">
<form action="PaymentServlet" method="post">
<!-- <p>Congratulations on selecting the <%= request.getAttribute("membershipName") %> Membership for 
<%= request.getAttribute("membershipType") %>, valid for <%= request.getAttribute("timePeriod") %>. Your total amount due is 
<%= request.getAttribute("amount") %></p> -->

 <input type="text" id="membershipName" name="membershipName" value="<%= request.getAttribute("membershipName") %>" style="display: none;" > 
  <input type="text" id="membershipType" name="membershipType" value="<%= request.getAttribute("membershipType") %>" style="display: none;"> 
   <input type="text" id="timePeriod" name="timePeriod" value="<%= request.getAttribute("timePeriod") %>" style="display: none;"> 
 <input type="text" id="amount" name="amount" value="<%= request.getAttribute("amount") %>" placeholder="Amount To Pay"> 
 
 <!-- Payment form content -->
 
		                              <label for="cardHolderName">Cardholder Name:</label>
		                <input type="text" id="cardHolderName" name="cardHolderName" placeholder="Enter cardholder name" required>
				<br><br>
		            
		                <label for="cardNumber">Card Number:</label>
		                <input type="text" id="cardNumber" name="cardNumber" placeholder="Enter card number" required>
						<br><br>
		                <label for="expiryDate">Expiry Date:</label>
		                <input type="text" id="expiryDate" name="expiryDate" placeholder="MM/YY" required>
		<br><br>
		                <label for="cvv">CVV:</label>
		                <input type="text" id="cvv" name="cvv" placeholder="Enter CVV" required>
		<br><br>
		                              <label for="billingAddress">Billing Address:</label>
		                <input type="text" id="billingAddress" name="billingAddress" placeholder="Enter billing address" required>
		<br><br>
		                <!-- Add more fields for additional information (e.g., address, etc.) -->
			              <!--   <button type="submit" class="payment-button" onclick="window.location.href='LoginPage.jsp'">Back</button> -->
		                <button type="submit" class="payment-button">Submit Payment</button>
		          
		               <!--  <input type="text" id="displayInput"> -->
		
		                
		            </form>
		            </div></div></div>
 <script src="validation.js"></script>
</body>
</html>