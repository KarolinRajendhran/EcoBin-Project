<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="com.ecobin.utils.DBConnection" %>

<%

String id = request.getParameter("id");

Connection con = null;
PreparedStatement ps = null;
ResultSet rs = null;

%>

<!DOCTYPE html>
<html>

<head>

<title>

Product Details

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
background:#0b1120;
color:white;
}

/* NAVBAR */

.navbar{
background:#111827;
padding:18px 40px;
display:flex;
justify-content:space-between;
align-items:center;
border-bottom:1px solid rgba(255,255,255,0.05);
}

.logo{
font-size:30px;
font-weight:700;
color:#22c55e;
}

.nav-links{
display:flex;
gap:28px;
}

.nav-links a{
text-decoration:none;
color:#d1d5db;
font-size:14px;
font-weight:500;
transition:0.3s;
}

.nav-links a:hover{
color:#22c55e;
}

/* PAGE */

.container{
max-width:1400px;
margin:auto;
padding:40px 24px;
}

/* PRODUCT */

.product-wrapper{
background:#111827;
padding:32px;
border-radius:26px;
display:grid;
grid-template-columns:1fr 1fr;
gap:40px;
border:1px solid rgba(255,255,255,0.05);
}

/* IMAGE */

.image-section{
background:#1e293b;
border-radius:20px;
padding:20px;
display:flex;
justify-content:center;
align-items:center;
}

.product-image{
width:100%;
height:500px;
object-fit:contain;
}

/* DETAILS */

.category{
display:inline-block;
padding:8px 16px;
background:rgba(34,197,94,0.12);
color:#22c55e;
border-radius:30px;
font-size:12px;
font-weight:600;
margin-bottom:18px;
}

.product-name{
font-size:42px;
font-weight:700;
line-height:1.3;
margin-bottom:20px;
}

.product-description{
font-size:15px;
line-height:1.9;
color:#94a3b8;
margin-bottom:28px;
}

/* SPECS */

.spec-grid{
display:grid;
grid-template-columns:1fr 1fr;
gap:16px;
margin-bottom:30px;
}

.spec-box{
background:#1e293b;
padding:18px;
border-radius:16px;
}

.spec-title{
font-size:12px;
color:#94a3b8;
margin-bottom:8px;
text-transform:uppercase;
}

.spec-value{
font-size:16px;
font-weight:600;
}

/* PRICE */

.price{
font-size:48px;
font-weight:700;
color:#22c55e;
margin-bottom:24px;
}

/* BUTTON */

.btn{
padding:16px 28px;
background:#22c55e;
color:white;
border:none;
border-radius:16px;
font-size:15px;
font-weight:600;
cursor:pointer;
transition:0.3s;
}

.btn:hover{
background:#16a34a;
}

/* RESPONSIVE */

@media(max-width:950px){

.product-wrapper{
grid-template-columns:1fr;
}

.product-name{
font-size:34px;
}

.spec-grid{
grid-template-columns:1fr;
}

.product-image{
height:350px;
}

}

</style>

</head>

<body>

<!-- NAVBAR -->

<div class="navbar">

<div class="logo">

EcoBin

</div>

<div class="nav-links">

<a href="home.jsp">

Home

</a>

<a href="products.jsp">

Marketplace

</a>

<a href="buyer/wishlist.jsp">

Wishlist

</a>

</div>

</div>

<!-- PAGE -->

<div class="container">

<%

try{

con = DBConnection.getConnection();

ps = con.prepareStatement(
"SELECT * FROM products WHERE id=?"
);

ps.setString(1,id);

rs = ps.executeQuery();

if(rs.next()){

/* ADD TO WISHLIST */

String add =
request.getParameter("add");

if(add != null){

ArrayList<String> wishlist =
(ArrayList<String>)
session.getAttribute("wishlist");

if(wishlist == null){

wishlist = new ArrayList<String>();
}

/* ADD PRODUCT */

if(!wishlist.contains(id)){

wishlist.add(id);
}

/* SAVE SESSION */

session.setAttribute(
"wishlist",
wishlist
);

/* REDIRECT */

response.sendRedirect(
"buyer/wishlist.jsp"
);

return;

}

%>

<!-- PRODUCT -->

<div class="product-wrapper">

<!-- IMAGE -->

<div class="image-section">

<img src="<%=rs.getString("image")%>"
class="product-image">

</div>

<!-- DETAILS -->

<div>

<div class="category">

<%=rs.getString("category")%>

</div>

<div class="product-name">

<%=rs.getString("name")%>

</div>

<div class="product-description">

<%=rs.getString("description")%>

</div>

<!-- SPECS -->

<div class="spec-grid">

<div class="spec-box">

<div class="spec-title">

Processor

</div>

<div class="spec-value">

<%=rs.getString("processor")%>

</div>

</div>

<div class="spec-box">

<div class="spec-title">

RAM

</div>

<div class="spec-value">

<%=rs.getString("ram")%>

</div>

</div>

<div class="spec-box">

<div class="spec-title">

Storage

</div>

<div class="spec-value">

<%=rs.getString("storage")%>

</div>

</div>

<div class="spec-box">

<div class="spec-title">

Condition

</div>

<div class="spec-value">

<%=rs.getString("product_condition")%>

</div>

</div>

</div>

<!-- PRICE -->

<div class="price">

₹ <%=rs.getString("price")%>

</div>

<!-- ADD TO WISHLIST -->

<form method="get">

<input type="hidden"
name="id"
value="<%=id%>">

<input type="hidden"
name="add"
value="true">

<button type="submit"
class="btn">

Add To Wishlist

</button>

</form>

</div>

</div>

<%

}

}catch(Exception e){

out.println(e);

}

%>

</div>

</body>

</html>