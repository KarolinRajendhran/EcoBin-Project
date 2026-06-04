<%@ page import="java.sql.*" %>
<%@ page import="com.ecobin.utils.DBConnection" %>

<!DOCTYPE html>
<html>

<head>

<title>

Manage Products

</title>

<link rel="stylesheet"
href="../css/style.css">

<style>

body{
background:#0f172a;
color:white;
font-family:Arial;
}

.container{
width:95%;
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

img{
width:100px;
height:80px;
object-fit:cover;
border-radius:10px;
}

.delete-btn{
background:#ef4444;
padding:10px 16px;
border-radius:10px;
color:white;
text-decoration:none;
font-weight:bold;
}

.delete-btn:hover{
background:#dc2626;
}

</style>

</head>

<body>

<div class="container">

<h1>

Manage Products

</h1>

<br>

<table>

<tr>

<th>ID</th>
<th>Image</th>
<th>Name</th>
<th>Category</th>
<th>Price</th>
<th>Action</th>

</tr>

<%

try{

Connection con =
DBConnection.getConnection();

String sql =
"SELECT * FROM products";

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

<img src="<%=rs.getString("image")%>">

</td>

<td>

<%=rs.getString("name")%>

</td>

<td>

<%=rs.getString("category")%>

</td>

<td>

₹ <%=rs.getString("price")%>

</td>

<td>

<a href="../deleteProduct?id=<%=rs.getInt("id")%>"
class="delete-btn"
onclick="return confirm('Delete this product?')">

Remove

</a>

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