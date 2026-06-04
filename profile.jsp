<%@ page import="java.sql.*" %>
<%@ page import="com.ecobin.utils.DBConnection" %>

<%

String email =
(String)session.getAttribute(
"email"
);

String name = "";
String role = "";

try{

Connection con =
DBConnection.getConnection();

PreparedStatement ps =
con.prepareStatement(

"SELECT * FROM users WHERE email=?"

);

ps.setString(1, email);

ResultSet rs =
ps.executeQuery();

if(rs.next()){

name =
rs.getString("name");

role =
rs.getString("role");

}

}catch(Exception e){

e.printStackTrace();

}

%>

<!DOCTYPE html>
<html>

<head>

<title>

Profile

</title>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<link rel="preconnect"
href="https://fonts.googleapis.com">

<link rel="preconnect"
href="https://fonts.gstatic.com"
crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap"
rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Poppins',sans-serif;
}

body{
background:#0f172a;
color:white;
padding:40px;
}

.container{
max-width:900px;
margin:auto;
}

.page-title{
font-size:42px;
font-weight:700;
margin-bottom:30px;
}

.profile-card{
background:#111827;
padding:30px;
border-radius:24px;
margin-bottom:24px;
border:1px solid rgba(255,255,255,0.05);
}

.label{
font-size:14px;
color:#94a3b8;
margin-bottom:12px;
}

.value{
font-size:28px;
font-weight:600;
}

.role{
display:inline-block;
padding:10px 18px;
background:#22c55e;
border-radius:14px;
font-size:14px;
margin-top:10px;
}

</style>

</head>

<body>

<div class="container">

<div class="page-title">

User Profile

</div>

<div class="profile-card">

<div class="label">

Full Name

</div>

<div class="value">

<%=name%>

</div>

</div>

<div class="profile-card">

<div class="label">

Email Address

</div>

<div class="value">

<%=email%>

</div>

</div>

<div class="profile-card">

<div class="label">

Account Role

</div>

<div class="role">

<%=role%>

</div>

</div>

</div>

</body>

</html>