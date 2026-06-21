<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="util.DBConnection"%>

<!DOCTYPE html>

<html>
<head>
    <meta charset="UTF-8">
    <title>View All Profiles</title>


<link rel="stylesheet" href="style.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">

</head>
<body>

<div class="container">


<div class="icon">
    <i class="fas fa-users"></i>
</div>

<h1>All Student Profiles</h1>

<table>
    <tr>
        <th>Student ID</th>
        <th>Name</th>
        <th>Programme</th>
        <th>Email</th>
        <th>Hobbies</th>
        <th>Introduction</th>
        <th>Action</th>
    </tr>


<%
try {


Connection con = DBConnection.getConnection();

PreparedStatement ps =
        con.prepareStatement("SELECT * FROM Profile");

ResultSet rs = ps.executeQuery();

while(rs.next()) {


%>

<tr>
    <td><%= rs.getString("studentID") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getString("programme") %></td>
    <td><%= rs.getString("email") %></td>
    <td><%= rs.getString("hobbies") %></td>
    <td><%= rs.getString("introduction") %></td>


<td>
    <a class="btn"
    href="DeleteServlet?studentID=<%= rs.getString("studentID") %>"
    onclick="return confirm('Are you sure you want to delete this profile?')">
    Delete
    </a>
</td>

</tr>

<%
}


con.close();


} catch(Exception e) {
out.println(e);
}
%>


</table>

<br>

<a class="btn" href="index.html">Back to Form</a>


</div>

</body>
</html>
