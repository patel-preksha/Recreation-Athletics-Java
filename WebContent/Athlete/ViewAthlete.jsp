<%@ page language="java" contentType="text/html; charset=ISO-8859-1" pageEncoding="ISO-8859-1"%>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>
<%
    List<Map<String, Object>> athleteList = (List<Map<String, Object>>) request.getAttribute("athleteList");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Athlete List</title>
<style>
    body {
        background-color: #f7f7f7;
        font-family: Arial, sans-serif;
        margin: 0;
        padding: 0;
    }

    h1 {
        color: #0077c8;
        text-align: center;
    }
table {
    border-collapse: collapse;
    margin: 20px auto;
    width: 80%;
}

th, td {
    border: 1px solid #0077c8;
    padding: 8px;
    text-align: left;
    vertical-align: middle; /* Add this line */
}

th {
    background-color: #0077c8;
    color: #fff;
}

tr:nth-child(even) {
    background-color: #f2f2f2;
}

.no-athletes {
    text-align: center;
    vertical-align: middle; /* Add this line */
}
td, th {
    vertical-align: middle;
}

    form {
        text-align: center;
    }

    button {
        background-color: #381460;
        border: none;
        color: #fff;
        padding: 10px 20px;
        text-align: center;
        text-decoration: none;
        display: inline-block;
        font-size: 16px;
        margin-top: 20px;
        cursor: pointer;
        border-radius: 5px;
    }
</style>
</head>
<body>

<h1>Athlete List</h1>
<div style="margin: 20px auto; width: 80%;">
 <a href="Athlete/athlete-form.jsp" style="color: #0077c8; text-decoration: underline; margin-left:165px; font-size:20px;">Go to Previous Page</a> 
<table border="1">

    <tr>
    <!--     <th>ID New</th> -->
        <th>NAME</th>
        <th>AGE</th>
        <th>GENDER</th>
        <th>SPORTS</th>
     <!--    <th>DATE</th> -->
    </tr>
    <% if (athleteList != null && !athleteList.isEmpty()) {
        for (Map<String, Object> athlete : athleteList) { %>
            <tr>
                <!-- <td><%= athlete.get("id") %></td> -->
                <td><%= athlete.get("name") %></td>
                <td><%= athlete.get("age") %></td>
                <td><%= athlete.get("gender") %></td>
                <td><%= athlete.get("sports") %></td>
               <!--  <td><%= athlete.get("date") %></td> -->
            </tr>
        <% }
    } else { %>
        <tr>
            <td colspan="5">No athletes found</td>
        </tr>
    <% } %>
</table>
</div>
<hr>

</body>
</html>
