<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%
    List<Map<String, Object>> memberships = (List<Map<String, Object>>) request.getAttribute("fitMemberships");
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Fit Membership</title>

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
            font-size: 20px;
        }

        nav ul li a:hover {
            /* background-color: #555; */
            background-color: #000000;
            color: #fff;
            text-decoration: none;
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
            border: 1px solid #ddd;
            padding: 10px;
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
            color: #333;
            font-weight: bold;
        }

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
            margin: 0;
        }

        .footer-social img {
            width: 30px;
            margin: 0 5px;
        }

        .dropbtn {
            color: #fff;
            text-decoration: none;
            padding: 10px;
            border-radius: 5px;
            transition: background-color 0.3s ease;
        }

        .dropdown {
            position: relative;
        }

        .dropdown-content {
            display: none;
            position: absolute;
            background-color: #f9f9f9;
            min-width: 160px;
            box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.2);
            z-index: 1;
            border-radius: 0 0 5px 5px;
            width: auto;
            min-width: 100%;
            white-space: nowrap;
        }

        .dropdown:hover .dropdown-content {
            display: block;
        }

        .dropdown-content a {
            display: block;
            padding: 10px 15px;
            color: #0000FF;
            text-decoration: none;
            border-radius: 0;
            transition: background-color 0.3s ease;
            line-height: 30px;
            text-align: center;
        }

        .dropdown-content a:hover {
            background-color: #FFFFFF;
            color: #0000FF;
        }

        input[type="checkbox"] {
            display: none;
        }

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
                            <input type="checkbox" id="dropdownCheckbox">

                            <ul class="dropdown-content">
                                <a href="/Project_GroupD/AllinMembership">AllIn Membership</a>
                                <a href="/Project_GroupD/SwimMembership">Swim Membership</a>
                                <a href="/Project_GroupD/FitMembership">Fit Membership</a>
                            </ul>
                        </div>
                    </li>

                    <li><a href="camps.jsp">Campus</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="membership-details">
            <h2>Fit Membership</h2>
            <p>
                Do you like to swim and skate? Enjoy a variety of fun, lane,
                and leisure swims for all ages and skill levels. If you prefer
                skating, all fun skates are also included.
            </p>
            <p>
                We offer a variety of membership types and pricing options to help you customize your
                visits based on amenities and frequency that best suits your needs.
                All memberships grant Town-wide access, unless otherwise specified.
            </p>
            <p>
                A membership (Adult memberships only) can be purchased through your Recreation Account.
                Youth and student memberships must be purchased in person, at
                a Recreation facility. A parent/guardian must be present for any
                membership purchase for individuals 17 years and under.
            </p>
        </div>

        <div class="membership-details">
            <h2>Benefits</h2>
            <ul>
                <li>Valid at all 11 indoor pools</li>
                <li>7 seasonal outdoor pools</li>
                <li>Access to both therapeutic land and water classes</li>
                <li>10 arenas</li>
                <li>Unlimited drop-in recreational swims (except therapeutic times)</li>
                <li>Unlimited drop-in recreational skates (except hockey stick & puck or shinny)</li>
                <li>Accessible pool equipment & change rooms</li>
            </ul>
        </div>

        <div class="membership-details">
            <h2>How much it costs</h2>

            <p>
                Choose from 12 months, 3 months, or 1-month membership options.
                Multi-visit passes are also available for those who like to drop in.
            </p>

            <p>
                Discounted rates apply for youths (10-17 years), full-time students,
                older adults (55 and above), and persons with a disability.
                Proof is required for discounted rates.
            </p>

            <h2>Fit Membership Rates</h2>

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
            </table>

            <br>

            <ul>
                <li>All prices exclude tax and non-resident fee</li>
                <li>Children three and under swim for free</li>
                <li>Groups are a combination of adults and/or children (maximum of five per group)</li>
                <li>Anyone entering the pool area must pay admission</li>
                <li>Corporate discount of 20% on fitness memberships for groups of 10 or more</li>
                <li>Discounts can only be applied to memberships purchased in-person</li>
            </ul>

            <p>
                To purchase an Fit membership, please visit your nearest community center.
                Adult Fit memberships can also be purchased
                <a href="Fit_Membership/fitOneMonth.html" style="font-size:18px; font-weight:bold;">online</a>.
                To access virtual fitness classes, members must opt-in monthly
                to the Fit With Virtual: One Month at no additional cost.
            </p>

            <p>
                Prior to the purchase of any fitness membership or visits,
                youth are required to have a parent or guardian complete
                an annual Youth membership eligibility consent in person.
                If you are not satisfied or need to cancel your membership, you
                may do so at any time and receive a pro-rated refund.
            </p>
        </div>
    </div>

    <footer class="footer_font_style">
        <div>
            <h2><span>Recreation & Athletics</span></h2>
            <br>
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