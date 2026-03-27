<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="ISO-8859-1">
<title>Insert title here</title>
</head>
<body>
 <h1>Athlete List</h1>
    <table border="1">
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Age</th>
            <th>Gender</th>
            <th>Sports</th>
        </tr>
        <c:forEach var="athlete" items="${requestScope.athleteList}">
            <tr>
                <td>${athlete.id}</td>
                <td>${athlete.name}</td>
                <td>${athlete.age}</td>
                <td>${athlete.gender}</td>
                <td>${athlete.sports}</td>
            </tr>
        </c:forEach>
    </table>
    <br>
   <a href="athlete?action=form">Add Athlete</a> 
</body>
</html>