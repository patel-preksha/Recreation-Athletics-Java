<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
<link rel="stylesheet" href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"> 
<style>
 body, h1, h2, h3, p, ul, li, a {
    		margin: 0;
    		padding: 0;
		}
        body {
            font-family: Arial, sans-serif;
            background-color: #f7f7f7;
           /* background-image: url('Images/Img1.jpg'); 
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            overflow-x: hidden;*/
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
		
		
		
		.slider-section {
		    position: relative;
		}
		
		.owl-carousel .owl-item img {
		    width: 100%;
		}
		
		.slider-quote {
		    position: absolute;
		    top: 50%;
		    left: 50%;
		    transform: translate(-50%, -50%);
		    text-align: center;
		    color: white;
		}
		
		
		
		.carousel-item {
		    height: 70vh; /* Adjust the height of the carousel items */
		    transition: transform 0.5s ease-in-out;
		}
		.carousel-item img {
		    object-fit: cover;
		    height: 100%;
		    width: 100%;
		}
		.carousel-caption {
		    top: 50%;
		    transform: translateY(-50%);
		    background-color: rgba(0, 0, 0, 0.5); /* Semi-transparent background */
		    padding: 20px;
		    border-radius: 10px;
		}
		.carousel-caption h1, .carousel-caption p {
		    color: white;
		    margin: 0;
		    text-align: center;
		}
		.carousel-item:hover {
		    transform: scale(1.05);
		}
		/* Custom styles for the new section */
		#featured-section {
		   /* background-color: #f8f9fa; */
		   	background-color: #0077c8;
		    padding: 50px 0;
		}
		#featured-section .carousel-item {
		    height: 300px; /* Adjust the height of the carousel items */
		}
		#featured-section .carousel-item img {
		    object-fit: cover;
		    height: 100%;
		    width: 100%;
		}
		#featured-section .carousel-caption {
		    background-color: rgba(0, 0, 0, 0.5); /* Semi-transparent background */
		    padding: 20px;
		    border-radius: 10px;
		}
		#featured-section .carousel-caption h5, #featured-section .carousel-caption p {
		    color: white;
		    margin: 0;
		    text-align: center;
		}
		/* Custom CSS for venue cards */
		.venue-card {
		    transition: 0.5s;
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
		
		.modal-toggle {
		    display: none;
		}
		
		.modal-toggle:checked + .modal {
		    display: block;
		}
		
		.modal {
		    display: none;
		    position: fixed;
		    z-index: 1;
		    left: 0;
		    top: 0;
		    width: 100%;
		    height: 100%;
		    overflow: auto;
		    background-color: rgba(0, 0, 0, 0.4);
		}
		
		.modal-content {
		    background-color: #fefefe;
		    margin: 15% auto;
		    padding: 20px;
		    border: 1px solid #888;
		    width: 80%;
		}
		
		.modal-header {
		    padding: 10px 20px;
		  /*  background-color: #5cb85c;*/
		  background-color: #0077c8;
		    color: white;
		}
		
		.modal-body {
		    padding: 20px;
		}
		
		.close {
		    color: #aaa;
		    float: right;
		    font-size: 28px;
		    font-weight: bold;
		}
		
		.close:hover,
		.close:focus {
		    color: black;
		    text-decoration: none;
		    cursor: pointer;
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
                        
                        <li><a href="/Project_GroupD/AllinMembership">Membership</a></li>
                        <li><a href="camps.jsp">Campus</a></li>
                    </ul>
                </nav>
            </div>
     </header>

<br><br>

    <main>


        <!-- slider section-->
        <section id="slider" class="carousel slide" data-ride="carousel" data-interval="5000">
            <div class="carousel-inner">
                <div class="carousel-item active">
                    <img src="Images/camp1.png" class="d-block w-100" alt="Camping Image">
                    <div class="carousel-caption">
                        <h1>Outdoor Adventure</h1></br></br>
                        <h3><p>Discover nature and make memories at our camps!</p></h3>
                    </div>
                </div>
                <div class="carousel-item">
                    <img src="Images/camp2.png" class="d-block w-100" alt="Fitness Image">
                    <div class="carousel-caption">
                        <h1>Fitness and Wellness</h1></br></br>
                        <h3><p>Join us for an invigorating fitness experience!</p></h3>
                    </div>
                </div>
                <div class="carousel-item">
                    <img src="Images/camp3.png" class="d-block w-100" alt="Hiking Image">
                    <div class="carousel-caption">
                        <h1>Explore Nature</h1></br></br>
                    <h3><p>Embark on thrilling hiking adventures!</p></h3>
                    </div>
                </div>
            </div>
            <a class="carousel-control-prev" href="#slider" role="button" data-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="sr-only">Previous</span>
            </a>
            <a class="carousel-control-next" href="#slider" role="button" data-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="sr-only">Next</span>
            </a>
        </section>
        
        
                <!-- Featured Section -->
<section id="featured-section" class="bg-light py-5">
    <div class="container">
        <h2 class="text-center mb-4">Featured Activities</h2>
        <div id="featured-carousel" class="carousel slide" data-ride="carousel" data-interval="5000">
            <div class="carousel-inner">
                <div class="carousel-item active">
                    <div class="carousel-caption">
                        <h3 class="text-primary">Outdoor Adventure</h3></br>
                        <p>Embark on thrilling hiking adventures!</p>
                    </div>
                </div>
                <div class="carousel-item">
                    <div class="carousel-caption">
                        <h3 class="text-danger">Swimming Classes</h3></br>
                        <p>Dive into our refreshing swimming classes!</p>
                    </div>
                </div>
                <div class="carousel-item">
                    <div class="carousel-caption">
                        <h3 class="text-success">Yoga Sessions</h3></br>
                        <p>Find inner peace and balance with our yoga sessions!</p>
                    </div>
                </div>
            </div>
            <a class="carousel-control-prev" href="#featured-carousel" role="button" data-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="sr-only">Previous</span>
            </a>
            <a class="carousel-control-next" href="#featured-carousel" role="button" data-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="sr-only">Next</span>
            </a>
        </div>
    </div>
</section>
       
       
       
       
       <!-- Activities Section -->
<section id="activities" class="py-5">
    <div class="container">
        <h2 class="text-center mb-4">Our Activities</h2>
        <div class="row">
            <!-- Creative Activity -->
            <div class="col-lg-4 mb-4">
                <div class="card">
                    <div id="creative-carousel" class="carousel slide" data-ride="carousel">
                        <div class="carousel-inner">
                            <div class="carousel-item active">
                                <img src="Images/camp1_1.png" class="d-block w-100" alt="Creative 1">
                                <div class="carousel-caption d-none d-md-block">
                                    <h3>Creative Workshops</h3>
                                    <p>Unlock your creativity with our engaging workshops!</p>
                                </div>
                            </div>
                            <div class="carousel-item">
                                <img src="Images/camp1_2.png" class="d-block w-100" alt="Creative 2">
                                <div class="carousel-caption d-none d-md-block">
                                    <h5>Creative Workshops</h5>
                                    <p>Express yourself through various art forms!</p>
                                </div>
                            </div>
                            <div class="carousel-item">
                                <img src="Images/camp1_3.png" class="d-block w-100" alt="Creative 3">
                                <div class="carousel-caption d-none d-md-block">
                                    <h5>Sports Workshops</h5>
                                    <p>Discover new talents and skills in a fun environment!</p>
                                </div>
                            </div>
                        </div>
                        <a class="carousel-control-prev" href="#creative-carousel" role="button" data-slide="prev">
                            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                            <span class="sr-only">Previous</span>
                        </a>
                        <a class="carousel-control-next" href="#creative-carousel" role="button" data-slide="next">
                            <span class="carousel-control-next-icon" aria-hidden="true"></span>
                            <span class="sr-only">Next</span>
                        </a>
                    </div>
                    <div class="card-body">
                          <h5 class="card-title">Learning Workshops</h5>
                        <p class="card-text">Hands-on and interactive camps include science, engineering and robotics, technology, and our natural environment.Expand your knowledge and broaden your horizons with our learning workshops! From language classes and STEM courses to personal development seminars, embark on a journey of discovery and growth.</p>
                        <br><label for="toggle-registration" class="btn btn-primary">Register</label>
                        <!-- <h5 class="card-title">Creative Workshops</h5>
                        <p class="card-text">Explore your creative side with our range of artistic workshops.Camps like Dance,
                             Creative Writing, Visual & Digital Arts, Drama, and Music encourage creativity and imaginative thinking.
                             Join our creative workshops and unlock your artistic potential! From painting and drawing to pottery and sculpture, 
                             explore a variety of mediums and techniques under the guidance of experienced artists. 
                             Express yourself in a supportive and inspiring environment, where your imagination knows no bounds.</p>
                        <a href="#" class="btn btn-primary register-btn">Register</a> -->
                    </div>
                </div>
            </div>

            <!-- Sports Activity -->
            <div class="col-lg-4 mb-4">
                <div class="card">
                    <div id="creative-carousel" class="carousel slide" data-ride="carousel">
                        <div class="carousel-inner">
                            <div class="carousel-item active">
                                <img src="Images/camp2_1.png" class="d-block w-100" alt="Creative 1">
                                <div class="carousel-caption d-none d-md-block">
                                    <h5>Sports Workshops</h5>
                                    <p>Dive into the world of sports with our dynamic workshops! </p>
                                </div>
                            </div>
                            <div class="carousel-item">
                                <img src="Images/camp2_2.png" class="d-block w-100" alt="Creative 2">
                                <div class="carousel-caption d-none d-md-block">
                                    <h5>Sports Workshops</h5>
                                    <p>Team sports like basketball and soccer to individual pursuits !</p>
                                </div>
                            </div>
                            <div class="carousel-item">
                                <img src="camp2_3.png" class="d-block w-100" alt="Creative 3">
                                <div class="carousel-caption d-none d-md-block">
                                    <h5>Sports Workshops</h5>
                                    <p> Get ready to elevate your game and embrace the thrill of competition.!</p>
                                </div>
                            </div>
                        </div>
                        <a class="carousel-control-prev" href="#creative-carousel" role="button" data-slide="prev">
                            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                            <span class="sr-only">Previous</span>
                        </a>
                        <a class="carousel-control-next" href="#creative-carousel" role="button" data-slide="next">
                            <span class="carousel-control-next-icon" aria-hidden="true"></span>
                            <span class="sr-only">Next</span>
                        </a>
                    </div>
                    <div class="card-body">
                        <h5 class="card-title">Learning Workshops</h5>
                        <p class="card-text">Hands-on and interactive camps include science, engineering and robotics, technology, and our natural environment.Expand your knowledge and broaden your horizons with our learning workshops! From language classes and STEM courses to personal development seminars, embark on a journey of discovery and growth.</p>
                        <br><label for="toggle-registration" class="btn btn-primary">Register</label>
                        <!-- <h5 class="card-title">Sports Workshops</h5>
                        <p class="card-text">Instruction for all skill levels. Sports camps like biking, 
                            golf, soccer, basketball, skateboarding, and tennis include skills development, techniques, and sportsmanship.Dive into the world of sports with our dynamic workshops! Whether you're a 
                            beginner looking to learn the basics or a seasoned athlete aiming to refine your skills, our workshops offer something for everyone. </p>
                        <a href="#" class="btn btn-primary  register-btn">Register</a> -->
                    </div>
                </div>
            </div>

            <!-- Learning Activity -->
            <div class="col-lg-4 mb-4">
                <div class="card">
                    <div id="creative-carousel" class="carousel slide" data-ride="carousel">
                        <div class="carousel-inner">
                            <div class="carousel-item active">
                                <img src="Images/camp3_1.png" class="d-block w-100" alt="Creative 1">
                                <div class="carousel-caption d-none d-md-block">
                                    <h5>Learning Workshops</h5>
                                    <p>Expand your knowledge and broaden your horizons with our learning workshops!</p>
                                </div>
                            </div>
                            <div class="carousel-item">
                                <img src="Images/camp3_2.png" class="d-block w-100" alt="Creative 2">
                                <div class="carousel-caption d-none d-md-block">
                                    <h5>Learning Workshops</h5>
                                    <p> connect with like-minded individuals in a collaborative and intellectually stimulating environment!</p>
                                </div>
                            </div>
                            <div class="carousel-item">
                                <img src="Images/camp3_3.png" class="d-block w-100" alt="Creative 3">
                                <div class="carousel-caption d-none d-md-block">
                                    <h5>Learing Workshops</h5>
                                    <p>Discover new talents and skills in a fun environment!</p>
                                </div>
                            </div>
                        </div>
                        <a class="carousel-control-prev" href="#creative-carousel" role="button" data-slide="prev">
                            <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                            <span class="sr-only">Previous</span>
                        </a>
                        <a class="carousel-control-next" href="#creative-carousel" role="button" data-slide="next">
                            <span class="carousel-control-next-icon" aria-hidden="true"></span>
                            <span class="sr-only">Next</span>
                        </a>
                    </div>
                    <div class="card-body">
                        <!-- <h5 class="card-title">Learning Workshops</h5>
                        <p class="card-text">Hands-on and interactive camps include science, engineering and robotics, technology, and our natural environment.Expand your knowledge and broaden your horizons with our
                             learning workshops! From language classes and STEM courses to personal development seminars, embark on a journey of discovery and growth.</p>
                        <a href="#" class="btn btn-primary register-btn">Register</a> -->
                        <h5 class="card-title">Learning Workshops</h5>
                        <p class="card-text">Hands-on and interactive camps include science, engineering and robotics, technology, and our natural environment.Expand your knowledge and broaden your horizons with our learning workshops! From language classes and STEM courses to personal development seminars, embark on a journey of discovery and growth.</p>
                       <br> <label for="toggle-registration" class="btn btn-primary">Register</label>
                    
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

     <!-- Registration Form Modal -->
<input type="checkbox" id="toggle-registration" class="modal-toggle">
<div class="modal">
    <div class="modal-content">
        <div class="modal-header">
            <h5 class="modal-title">Registration Form</h5>
            <label for="toggle-registration" class="close">&times;</label>
        </div>
        <div class="modal-body">
            <form id="popupRegistrationForm" action="AvtivityRegistration" method="post">
                <!-- Your form fields go here -->
                
             <div class="form-group">
        <label for="name">Name</label>
        <input type="text" class="form-control" id="name" name="name" placeholder="Enter your name" required>
    </div>
    <div class="form-group">
        <label for="contactNumber">Contact Number</label>
        <input type="text" class="form-control" id="contactNumber" name="number" placeholder="Enter your contact number" required>
    </div>
    <div class="form-group">
        <label for="email">Email</label>
        <input type="email" class="form-control" id="email" name="email" placeholder="Enter your email" required>
    </div>
    <div class="form-group">
        <label for="venue">Venue</label>
        <select class="form-control" id="venue" name="venue" required>
            <option value="">Select Venue</option>
            <option value="Burnhamthorpe Community Centre">Burnhamthorpe Community Centre</option>
            <option value="Erin Mills Twin Arena">Erin Mills Twin Arena</option>
            <option value="Streetsville Heritage Hall">Streetsville Heritage Hall</option>
            <option value="Clarke Hall">Clarke Hall</option>
        </select>
    </div>
    <div class="form-group">
        <label for="date">Date of Booking</label>
        <input type="date" class="form-control" id="date" name="date" required>
    </div>
    <div class="form-group">
        <label for="age">Age</label>
        <select class="form-control" id="age" name="age" required>
            <option value="">Select Age Group</option>
            <option value="5+">5+</option>
            <option value="10+">10+</option>
            <option value="15+">15+</option>
            <option value="20+">20+</option>
            <option value="25+">25+</option>
            <option value="30+">30+</option>
        </select>
    </div>
    <div class="form-group">
        <label for="numPeople">Number of People</label>
        <input type="number" class="form-control" id="numPeople" name="numPeople" required>
    </div>
    <div class="form-group">
        <label for="activity">Activity Selected</label>
        <select class="form-control" id="activity" name="activity" required>
            <option value="">Select Activity</option>
            <option value="Learning">Learning</option>
            <option value="Sport">Sport</option>
            <option value="Creative">Creative</option>
        </select>
    </div>

        <button type="submit" class="btn btn-primary">Submit</button>
    <a href="camps.jsp" class="btn btn-primary">Back</a>
    
    
    <%-- Get the message attribute from the request --%>
<%
    String message = (String) request.getAttribute("message");
    if (message != null && !message.isEmpty()) {
%>
        <div class="alert alert-primary" role="alert">
            <%= message %>
        </div>
<%
    }
%>
            </form>
        </div>
    </div>
</div>
  
  <script>
 
  </script>
  
 
  <!-- Testimonials Section -->
<section id="testimonials" class="py-5 bg-light">
    <div class="container">
        <h2 class="text-center mb-4">Happy Testimonies</h2>
        <div id="testimonialCarousel" class="carousel slide" data-ride="carousel">
            <div class="carousel-inner">
                <!-- Testimony 1 -->
                <div class="carousel-item active">
                    <div class="row align-items-center">
                        <div class="col-lg-4 text-center">
                            <img src="Images/person1.jpg" class="img-fluid rounded-circle testimonial-img" alt="Person 1">
                        </div>
                        <div class="col-lg-8">
                            <p class="lead mb-0">"I can't stop smiling just thinking about my time at the recreation camps. From sunrise hikes to late-night campfires, every moment was filled with laughter and joy. It's incredible how these camps bring people together from all walks of life and create a sense of community unlike any other. Thank you for an unforgettable experience!"</p>
                            <p class="font-weight-bold">- John Doe</p>
                        </div>
                    </div>
                </div>
                <!-- Testimony 2 -->
                <div class="carousel-item">
                    <div class="row align-items-center">
                        <div class="col-lg-4 text-center">
                            <img src="Images/person2.jpg" class="img-fluid rounded-circle testimonial-img" alt="Person 2">
                        </div>
                        <div class="col-lg-8">
                            <p class="lead mb-0">"What an adventure! The recreation camps exceeded all my expectations. I was initially hesitant to try new activities, but the friendly and encouraging atmosphere made me feel right at home. Whether it was kayaking on the lake or performing in the talent show, each day brought new experiences and opportunities for growth. I highly recommend these camps to anyone looking for a fun and rewarding summer!"</p>
                            <p class="font-weight-bold">- Jane Doe</p>
                        </div>
                    </div>
                </div>
                <!-- Testimony 3 -->
                <div class="carousel-item">
                    <div class="row align-items-center">
                        <div class="col-lg-4 text-center">
                            <img src="Images/person3.jpg" class="img-fluid rounded-circle testimonial-img" alt="Person 3">
                        </div>
                        <div class="col-lg-8">
                            <p class="lead mb-0">"Attending the recreation camps was an incredible experience! I had so much fun exploring new activities and making friends along the way. It's amazing how these camps offer such a wide range of activities, from sports to arts and everything in between. Can't wait to go back next year!"</p>
                            <p class="font-weight-bold">- Emily Smith</p>
                        </div>
                    </div>
                </div>
            </div>
            <a class="carousel-control-prev" href="#testimonialCarousel" role="button" data-slide="prev">
                <span class="carousel-control-prev-icon" aria-hidden="true"></span>
                <span class="sr-only">Previous</span>
            </a>
            <a class="carousel-control-next" href="#testimonialCarousel" role="button" data-slide="next">
                <span class="carousel-control-next-icon" aria-hidden="true"></span>
                <span class="sr-only">Next</span>
            </a>
        </div>
    </div>
</section>

 </main>
 
 <script>

 // Get the current date
 var currentDate = new Date();
 // Format the current date in yyyy-mm-dd format
 var formattedCurrentDate = currentDate.toISOString().slice(0,10);
 
 // Set the min attribute of the date input to the current date
 document.getElementById('date').setAttribute('min', formattedCurrentDate);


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