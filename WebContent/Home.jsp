<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Home Page</title>
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"> 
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
		    font-size:20px;
		}
		
		nav ul li a:hover {
		    /*background-color: #555;*/
		    background-color:#000000;
		     color: #fff;
		    text-decoration:none;
		}
		
		.banner-image {
		            width: 100%;
		            height: 0%;
		            object-fit: cover;
		        }

        .welcome-text {
            text-align: center;
            background-color: rgba(255, 255, 255, 0.7); /* Added to create a semi-transparent background */
            padding: 20px;
        }

        .welcome-text h1 {
            color: #0077c8;
            text-transform: uppercase;
            font-size: 60px;
            margin-top: 20px; /* Adjusted for spacing */
        }

        .welcome-text p {
            color: #0077c8;
            font-size: 20px;
            margin-top: 20px; /* Adjusted for spacing */
        }

        span {
            font-family: segoe print;
            text-transform: capitalize;
        }

        .footer_font_style {
            background-color: #0077c8;
            color: #f7f9fa;
            text-align: center;
            padding: 20px 0;
        }

        .footer_font_style h2 {
            text-align: center;
            color: rgb(246,247, 249);
            font-size: 17px;
        }

        .footer_font_style p {
            text-align: center;
            color: rgb(244, 247, 250);
            font-size: 17px;
        }

        .footer-social img {
            width: 30px;
            margin: 0 5px;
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
                        <li><a href="#">Home</a></li>
                        <li><a href="sports.html">Sports and Activities</a></li>
                        <li><a href="/Project_GroupD/LocationServlet">Locations and Rentals</a></li>                       
                        <li><a href="Athlete/athlete-form.jsp">Athlete Registration</a></li>
                        
                        <li><a href="/Project_GroupD/AllinMembership">Membership</a></li>
                        <li><a href="camps.jsp">Campus</a></li>
                    </ul>
                </nav>
            </div>
            <img src="Images/BackgroundImg.jpg" alt="Sports Image" class="banner-image">
        <div class="welcome-text">
            <h1>Welcome to <br><span>Recreation and Athletics!!</span></h1>
            <p>Explore our facilities, activities, and membership options to stay active and healthy!</p>
        </div>
     </header>
    <footer class="footer_font_style">
        <h2><span>Recreation & Athletics</span></h2>
        <p>Address: B8T1K7 Mississauga, ON</p>
        <p>Phone: 223-654-4524</p>
        <p>recreation&athletics@example.com</p>
        <div class="footer-social">
            <img src="Images/facebook.png">
            <img src="Images/instagram.png">
            <img src="Images/twitter.png">
        </div>
    </footer>
     <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
     
     <script>
    
$(document).ready(function () {
    // Initialize Owl Carousel for sliders
    $('.owl-carousel').owlCarousel({
        loop: true,
        margin: 10,
        nav: true,
        items: 1,
        autoplay: true,
        autoplayTimeout: 5000,
        autoplayHoverPause: true
    });
    // Add hover effect to venue cards
    $('.venue-card').hover(
        function() {
            $(this).addClass('shadow-lg').css('transition', '0.5s');
        },
        function() {
            $(this).removeClass('shadow-lg');
        }
    );
    // Hover effect for carousel items
    $('.carousel-item').hover(
        function() {
            $(this).addClass('active');
        },
        function() {
            $(this).removeClass('active');
        }
    );
});

 </script>
 <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
 <script src="https://cdn.jsdelivr.net/npm/@popperjs/core@2.9.3/dist/umd/popper.min.js"></script>
 <script src="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/js/bootstrap.min.js"></script>
</body>
</html>
