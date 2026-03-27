<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Athlete News</title>
    <link rel="stylesheet" href="header1.css">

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

        h1 {
            font-size: 40px;
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
            margin-top: 70px;
        }

        .paragraph {
            background-color: #fff;
            padding: 30px;
            border-radius: 20px;
            margin-bottom: 40px;
            /* font-size: 1.2em; */
            font-size: 30px;
            line-height: 1.6;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            text-align: center;
            /* width:50% */
        }

        .options-container {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
        }

        .options {
            width: auto;
            background-color: #fff;
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
        }

        .options h3 {
            color: #381460;
            margin-bottom: 20px;
            text-align: center;
        }

        .options a {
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

        .options a:hover {
            background-color: #5c3f7a;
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
                    <li><a href="../Home.jsp">Home</a></li>
                    <li><a href="../sports.html">Sports and Activities</a></li>
                    <li><a href="/Project_GroupD/LocationServlet">Locations and Rentals</a></li>
                    <li><a href="athlete-form.jsp">Athlete Registration</a></li>
                    <li><a href="/Project_GroupD/AllinMembership">Membership</a></li>
                    <li><a href="../camps.jsp">Campus</a></li>
                </ul>
            </nav>
        </div>
    </header>

    <div class="container">
        <div class="paragraph">
            <p>
                Welcome to our vibrant hub of activities! Whether you're seeking exhilarating challenges or serene relaxation, this is the place to be. Join us in a 
                world of endless possibilities, where you can register for thrilling activities, modify your information with ease, and explore the details of fellow 
                participants. Dive into the excitement, register yourself for an adventure, or unwind with our rejuvenating offerings. With just a click, embark on a 
                journey of discovery, growth, and unforgettable experiences. <br><br>Let's make every moment count together!
            </p>
        </div>

        <div class="options-container">
            <div class="options">
                <!-- <h3>Options</h3> -->

                <a href="AddAthlete.jsp">Registration for Activity</a>
                <a href="EditAthlete.jsp">Edit Information</a>
                <a href="/Project_GroupD/ViewAthlete">View All Athlete</a>
                <a href="DeleteAthlete.jsp">Delete Information</a>
            </div>
        </div>
    </div>
</body>
</html>