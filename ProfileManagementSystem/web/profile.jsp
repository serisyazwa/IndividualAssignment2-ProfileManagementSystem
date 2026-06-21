<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="bean.ProfileBean"%>

<!DOCTYPE html>

<html>
<head>
    <meta charset="UTF-8">
    <title>Student Profile</title>

```
<link rel="stylesheet" href="style.css">

<link rel="stylesheet"
href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
```

</head>
<body>

<%
ProfileBean profile = (ProfileBean) request.getAttribute("profile");

if(profile == null){
out.println("Profile object is NULL");
return;
}
%>

<div class="container">


<div class="icon">
    <i class="fas fa-id-card"></i>
</div>

<h1>Student Profile Information</h1>

<p><b>Student ID:</b> <%= profile.getStudentID() %></p>

<p><b>Name:</b> <%= profile.getName() %></p>

<p><b>Programme:</b> <%= profile.getProgramme() %></p>

<p><b>Email:</b> <%= profile.getEmail() %></p>

<p><b>Hobbies:</b> <%= profile.getHobbies() %></p>

<p><b>Introduction:</b> <%= profile.getIntroduction() %></p>

<a class="btn" href="index.html">Back to Form</a>

<a class="btn" href="viewProfiles.jsp">View All Profiles</a>


</div>

</body>
</html>
