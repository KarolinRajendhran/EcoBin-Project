<%@ page import="java.sql.*" %>
<%@ page import="com.ecobin.utils.DBConnection" %>

<%

String email =
(String)session.getAttribute(
"email"
);

/* CHECK LOGIN */

if(email == null){

response.sendRedirect(
"login.jsp"
);

return;

}

%>

<!DOCTYPE html>
<html>

<head>

<title>

Marketplace Products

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
width:100%;
background:#111827;
padding:16px 40px;
display:flex;
justify-content:space-between;
align-items:center;
position:sticky;
top:0;
z-index:1000;
border-bottom:1px solid rgba(255,255,255,0.05);
}

.logo{
font-size:28px;
font-weight:700;
color:#22c55e;
}

.nav-links{
display:flex;
align-items:center;
gap:28px;
}

.nav-links a{
color:#d1d5db;
text-decoration:none;
font-size:14px;
font-weight:500;
transition:0.3s;
}

.nav-links a:hover{
color:#22c55e;
}

/* PAGE */

.page-container{
padding:28px 22px;
}

/* HEADER */

.marketplace-header{
margin-bottom:30px;
}

.marketplace-header h1{
font-size:34px;
font-weight:700;
margin-bottom:8px;
}

.marketplace-header p{
color:#94a3b8;
font-size:14px;
}

/* GRID */

.products-grid{
display:flex;
flex-direction:column;
gap:18px;
}

/* LINK */

.product-link{
text-decoration:none;
color:white;
display:block;
}

.product-link:hover{
color:white;
}

/* CARD */

.product-card{
background:#111827;
border-radius:18px;
padding:20px;
display:grid;
grid-template-columns:220px 1fr 180px;
gap:24px;
align-items:flex-start;
border:1px solid rgba(255,255,255,0.05);
transition:0.3s;
cursor:pointer;
}

.product-card:hover{
transform:translateY(-3px);
box-shadow:0 10px 24px rgba(0,0,0,0.35);
}

/* IMAGE */

.image-box{
text-align:center;
}

.product-image{
width:180px;
height:180px;
object-fit:contain;
background:#1e293b;
border-radius:12px;
padding:10px;
}

.category-badge{
display:inline-block;
margin-top:12px;
padding:6px 12px;
background:rgba(34,197,94,0.15);
color:#22c55e;
border-radius:30px;
font-size:12px;
font-weight:600;
}

/* DETAILS */

.details-section h3{
font-size:24px;
font-weight:600;
margin-bottom:14px;
line-height:1.4;
}

.spec-list{
list-style:none;
display:flex;
flex-direction:column;
gap:10px;
}

.spec-list li{
font-size:14px;
color:#d1d5db;
position:relative;
padding-left:18px;
line-height:1.6;
}

.spec-list li::before{
content:'•';
position:absolute;
left:0;
color:#22c55e;
}

/* PRICE */

.price-section{
text-align:right;
}

.price{
font-size:32px;
font-weight:700;
color:#22c55e;
margin-bottom:10px;
}

.condition{
font-size:14px;
color:#94a3b8;
margin-bottom:18px;
}

/* EMPTY */

.empty-box{
background:#111827;
padding:50px;
border-radius:18px;
text-align:center;
font-size:16px;
color:#94a3b8;
}

/* RESPONSIVE */

@media(max-width:950px){

.navbar{
flex-direction:column;
gap:15px;
padding:20px;
}

.product-card{
grid-template-columns:1fr;
text-align:center;
}

.price-section{
text-align:center;
}

.spec-list li{
text-align:left;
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

<a href="about.jsp">

About

</a>

<a href="contact.jsp">

Contact

</a>

<a href="profile.jsp">

Profile

</a>

</div>

</div>

<!-- PAGE -->

<div class="page-container">

<!-- HEADER -->

<div class="marketplace-header">

<h1>

EcoBin Marketplace

</h1>

<p>

Premium refurbished electronics uploaded by verified EcoBin sellers.

</p>

</div>

<!-- PRODUCTS -->

<div class="products-grid">

<%

try{

Connection con = DBConnection.getConnection();

PreparedStatement ps =
con.prepareStatement(
"SELECT * FROM products ORDER BY id DESC"
);

ResultSet rs = ps.executeQuery();

boolean found = false;

while(rs.next()){

found = true;

%>

<!-- PRODUCT LINK -->

<a href="productDetails.jsp?id=<%= rs.getInt("id") %>"
class="product-link">

<!-- PRODUCT CARD -->

<div class="product-card">

<!-- IMAGE -->

<div class="image-box">

<img src="<%= rs.getString("image") %>"
class="product-image">

<div class="category-badge">

<%= rs.getString("category") %>

</div>

</div>

<!-- DETAILS -->

<div class="details-section">

<h3>

<%= rs.getString("name") %>

</h3>

<ul class="spec-list">

<li>

Processor : <%= rs.getString("processor") %>

</li>

<li>

RAM : <%= rs.getString("ram") %>

</li>

<li>

Storage : <%= rs.getString("storage") %>

</li>

<li>

Condition : <%= rs.getString("product_condition") %>

</li>

<li>

<%= rs.getString("description") %>

</li>

</ul>

</div>

<!-- PRICE -->

<div class="price-section">

<div class="price">

₹ <%= rs.getString("price") %>

</div>

<div class="condition">

Eco Verified Product

</div>

</div>

</div>

</a>

<%

}

if(!found){

%>

<div class="empty-box">

No Products Available In Marketplace

</div>

<%

}

con.close();

}catch(Exception e){

%>

<div class="empty-box">

<%= e.getMessage() %>

</div>

<%

}

%>

</div>

</div>

</body>

</html>