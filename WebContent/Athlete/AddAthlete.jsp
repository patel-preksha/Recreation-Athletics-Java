<!DOCTYPE html>
<html>
<head>
    <meta charset="ISO-8859-1">
    <title>Register for Athletic Activities</title>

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
            background-color: #555;
        }

        #id1 {
            /* background-color: #0077c8; */
            /* color: white; */
            text-align: center;
            padding: 10px 0;
            color: black;
            margin-top: 30px;
        }

        form {
            max-width: 400px;
            margin: 20px auto;
            padding: 20px;
            background-color: #fff;
            border-radius: 10px;
            box-shadow: 0 0 10px rgba(0, 0, 0, 0.1);
        }

        label {
            display: block;
            margin-bottom: 10px;
            color: #2e2e2e;
            font-size: 20px;
        }

        input[type="text"],
        input[type="number"],
        input[type="email"],
        input[type="tel"],
        select {
            width: 100%;
            padding: 10px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }

        button[type="submit"] {
            background-color: #381460;
            color: white;
            padding: 10px 20px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
            font-size: 20px;
        }

        button[type="submit"]:hover {
            background-color: #5f3d8e;
        }

        .gender-labels {
            display: flex;
            align-items: center;
        }

        .gender-label {
            margin-right: 20px;
        }

        .error-message {
            color: red;
            font-size: 20px;
        }

        .checkbox-container {
            display: flex;
            flex-wrap: wrap;
        }

        /* Style for each checkbox and label */
        .checkbox-label {
            width: 50%;
            box-sizing: border-box;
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

    <!-- <header>
        <h1>Register Yourself in Athletic Activities</h1>
    </header> -->

    <h1 id="id1">Register Yourself in Athletic Activities</h1>

    <form action="../AthleteData" method="post">
        <input type="hidden" name="action" value="add">

        <label for="name">Name:</label>
        <input type="text" id="name" name="name" required><br>

        <label for="email">Email:</label>
        <input type="email" id="email" name="email" required><br>

        <label for="contact">Contact Number:</label>
        <input type="tel" id="contact" name="contact" required><br>

        <label for="age">Age:</label>
        <input type="number" id="age" name="age" required><br>

        <label for="gender">Gender:</label>
        <div class="gender-labels">
            <label class="gender-label">
                <input id="gender-male" type="radio" name="gender" value="Male">
                Male
            </label>

            <label class="gender-label">
                <input type="radio" name="gender" value="Female">
                Female
            </label>

            <label class="gender-label">
                <input type="radio" name="gender" value="Other">
                Other
            </label>

            <br><br>
        </div>
        <br>

        <label for="date">
            Date:
            <input type="date" class="form-control" id="date" name="date" required>
        </label>
        <br>

        <label for="sports">Sports:</label>
        <select id="sports" name="sports" required>
            <option value="" disabled selected>Select Sport</option>
            <option value="Running">Running</option>
            <option value="Swimming">Swimming</option>
            <option value="Cycling">Cycling</option>
            <option value="Basketball">Basketball</option>
            <option value="Soccer">Soccer</option>
            <option value="Vollyball">Vollyball</option>
            <option value="Yoga">Yoga Classes</option>
            <option value="Zumba">Zumba</option>
            <option value="Rock Climbing">Rock Climbing</option>
            <option value="Tennis">Tennis</option>
        </select>
        <br>

        <button type="submit">Add Athlete</button>
        <br><br>
    </form>

    <script src="../Validation/SignupValidation.js"></script>

    <script>
        var currentDate = new Date();

        // Format the current date in yyyy-mm-dd format
        var formattedCurrentDate = currentDate.toISOString().slice(0, 10);

        // Set the min attribute of the date input to the current date
        document.getElementById('date').setAttribute('min', formattedCurrentDate);
    </script>
</body>
</html>