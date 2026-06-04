<%@ page import="java.sql.*" %>
<%@ page import="com.ecobin.utils.DBConnection" %>

<!DOCTYPE html>
<html>

<head>

<title>

Manage Users

</title>

<style>

body{
background:#0f172a;
font-family:Arial;
color:white;
}

.container{
width:90%;
margin:40px auto;
}

table{
width:100%;
border-collapse:collapse;
background:#111827;
}

th,td{
padding:18px;
border:1px solid #1f2937;
text-align:center;
}

th{
background:#1f2937;
}

</style>

</head>

<body>

<div class="container">

<h1>

Manage Users

</h1>

<br>

<table>

<tr>

<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Role</th>

</tr>

<%

try{

Connection con =
DBConnection.getConnection();

String sql =
"SELECT * FROM users";

PreparedStatement ps =
con.prepareStatement(sql);

ResultSet rs =
ps.executeQuery();

while(rs.next()){

%>

<tr>

<td>

<%=rs.getInt("id")%>

</td>

<td>

<%=rs.getString("name")%>

</td>

<td>

<%=rs.getString("email")%>

</td>

<td>

<%=rs.getString("role")%>

</td>

</tr>

<%

}

}catch(Exception e){
e.printStackTrace();
}

%>

</table>

</div>

</body>

</html>