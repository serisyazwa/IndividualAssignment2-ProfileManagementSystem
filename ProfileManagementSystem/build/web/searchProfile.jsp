<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.sql.*"%>
<%@page import="util.DBConnection"%>

<!DOCTYPE html>

<html>
<head>
    <meta charset="UTF-8">
    <title>Search Profile</title>


<link rel="stylesheet" href="style.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">


</head>
<body>

<div class="container">


<div class="icon">
    <i class="fas fa-search"></i>
</div>

<h1>Search Student Profile</h1>

<form method="post">

    <label>Student ID</label>

    <input type="text"
           name="studentID"
           required>

    <input type="submit"
           value="Search Profile">

</form>


<%
if(request.getParameter("studentID") != null){


String studentID = request.getParameter("studentID");

try{

    Connection con = DBConnection.getConnection();

    PreparedStatement ps = con.prepareStatement(
        "SELECT * FROM Profile WHERE studentID=?"
    );

    ps.setString(1, studentID);

    ResultSet rs = ps.executeQuery();

    if(rs.next()){


%>


<h2>Profile Found</h2>

<p><b>Student ID:</b> <%= rs.getString("studentID") %></p>

<p><b>Name:</b> <%= rs.getString("name") %></p>

<p><b>Programme:</b> <%= rs.getString("programme") %></p>

<p><b>Email:</b> <%= rs.getString("email") %></p>

<p><b>Hobbies:</b> <%= rs.getString("hobbies") %></p>

<p><b>Introduction:</b> <%= rs.getString("introduction") %></p>


<%
} else {
%>


<h2>Profile Not Found</h2>


<%
}


    con.close();

} catch(Exception e){
    out.println(e);
}


}
%>

<a class="btn" href="index.html">Back to Form</a>

<a class="btn" href="viewProfiles.jsp">View All Profiles</a>


</div>

</body>
</html>
