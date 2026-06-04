<%@ page import="java.sql.*" %>
<%@ page import="com.ecobin.utils.DBConnection" %>

<%

String id =
request.getParameter("id");

String name="";
String price="";
String category="";

try{

Connection con =
DBConnection.getConnection();

String sql =
"SELECT * FROM products WHERE id=?";

PreparedStatement ps =
con.prepareStatement(sql);

ps.setString(1,id);

ResultSet rs =
ps.executeQuery();

if(rs.next()){

name =
rs.getString("name");

price =
rs.getString("price");

category =
rs.getString("category");

}

}catch(Exception e){
e.printStackTrace();
}

%>

<!DOCTYPE html>
<html>

<head>

<title>

Edit Product

</title>

<style>

body{
background:#0f172a;
font-family:Arial;
color:white;
}

.container{
width:90%;
max-width:700px;
margin:40px auto;
background:#111827;
padding:40px;
border-radius:20px;
}

input,
select{
width:100%;
padding:16px;
margin-bottom:20px;
border:none;
border-radius:12px;
background:#1f2937;
color:white;
}

button{
width:100%;
padding:16px;
background:#22c55e;
border:none;
border-radius:12px;
color:white;
font-size:18px;
font-weight:bold;
cursor:pointer;
}

</style>

</head>

<body>

<div class="container">

<h1>

Edit Product

</h1>

<br>

<form action="../updateProduct"
method="post">

<input type="hidden"
name="id"
value="<%=id%>">

<input type="text"
name="name"
value="<%=name%>">

<input type="text"
name="price"
value="<%=price%>">

<select name="category">

<option>

<%=category%>

</option>

<option>Laptop</option>
<option>Mobile</option>
<option>Accessories</option>

</select>

<button type="submit">

Update Product

</button>

</form>

</div>

</body>

</html>