<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
 <title>Registration Successful & Payment</title>
    <style>
        /* CSS for arranging elements side by side */
        .container {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
        }
        .user-info, .payment-form {
            width: 48%; /* Adjust as needed */
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            margin-bottom: 20px;
        }
        .payment-button {
            margin-top: 20px;
            width: 100%;
            padding: 10px;
            background-color: #007bff;
            color: #fff;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
        .payment-button:hover {
            background-color: #0056b3;
        }
    </style>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script>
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
	<!-- <h2>Registration Successful</h2>
    <p>Welcome <%= request.getAttribute("firstName") %> to our membership program!!!!</p>
    <p>Address: <%= request.getAttribute("address") %></p>
    <p>Contact Number: <%= request.getAttribute("contactInfo") %></p>
    <p><a href="loginpage.jsp">Login</a></p> -->
    <h2>Registration Successful & Payment</h2>
    <div class="container">
        <div class="user-info">
            <h3>User Information</h3>
            <% String firstName = (String) request.getAttribute("firstName"); %>
            <p>Data received from servlet: <%= firstName %></p>
            <!-- Add more user information here -->
            <!-- <p>Welcome <%= request.getAttribute("firstName") %> to our membership program!!!!</p> -->
            <p>Address: <%= request.getAttribute("address") %></p>
            <p>Contact Number: <%= request.getAttribute("contactInfo") %></p>
            <!-- Add more user information here -->
        </div>
        <div class="payment-form">
            <h3>Enter Payment Details</h3>
            <form action="PaymentServletNew" method="post">
            <!-- Membership Name dropdown -->
    <label for="membershipName">Membership Name:</label>
    <select id="membershipName" name="membershipName">
        <option value="allin">Allin</option>
        <option value="swim">Swim</option>
        <option value="fit">Fit</option>
    </select>
    <br><br>
    
    <!-- Membership Type dropdown -->
    <label for="membershipType">Membership Type:</label>
    <select id="membershipType" name="membershipType">
        <option value="adult">Adult</option>
        <option value="student">Student</option>
        <option value="group">Group</option>
        <option value="youth">Youth</option>
        <option value="disability">Person with Disability</option>
    </select>
    <br><br>
    
    <!-- Time Period dropdown -->
    <label for="timePeriod">Time Period:</label>
    <select id="timePeriod" name="timePeriod">
        <option value="12months">12 Months</option>
        <option value="6months">6 Months</option>
        <option value="1month">1 Month</option>
    </select>
    <br><br>
    
    <!-- Amount input box -->
    <label for="amount">Amount:</label>
    <input type="text" id="amount" name="amount" placeholder="Enter amount" required>
    <br><br>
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

                <button type="submit" class="payment-button">Submit Payment</button>
               <!--  <input type="text" id="displayInput"> -->

                
            </form>
        </div>
    </div>
    <h2>Membership Details</h2>
    <form action="MembershipServlet" method="post">
        <label for="membershipType">Select Membership Type:</label>
        <select name="membershipType" id="membershipType">
            <option value="swim">Swim</option>
            <option value="allin">Allin</option>
        </select>
        <input type="submit" value="Submit">
    </form>
    <hr>
    <h3>Membership Data</h3>
    <table border="1">
        <thead>
            <tr>
                <th>Type</th>
                <th>12 Months</th>
                <th>6 Months</th>
            </tr>
        </thead>
        <tbody>
            <!-- Table rows will be populated dynamically -->
        </tbody>
    </table>
            	<!-- <script src="validation.js"></script> -->
</body>
</html>