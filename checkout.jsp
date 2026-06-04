<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.ecobin.utils.DBConnection" %>

<%

String[] selectedProducts =
request.getParameterValues(
"selectedProduct"
);

if(selectedProducts == null){

selectedProducts = new String[0];
}

int total = 0;

%>

<!DOCTYPE html>
<html>

<head>

<title>

Checkout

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

/* PAGE */

.container{
width:92%;
max-width:1500px;
margin:40px auto;
}

/* TITLE */

.page-title{
font-size:42px;
font-weight:700;
margin-bottom:30px;
}

/* LAYOUT */

.checkout-layout{
display:grid;
grid-template-columns:1fr 420px;
gap:28px;
}

/* LEFT SECTION */

.left-section{
display:flex;
flex-direction:column;
gap:24px;
}

/* PRODUCTS */

.products-box{
background:#111827;
padding:28px;
border-radius:24px;
border:1px solid rgba(255,255,255,0.05);
}

.section-title{
font-size:28px;
font-weight:700;
margin-bottom:24px;
}

/* PRODUCT CARD */

.product-card{
display:grid;
grid-template-columns:140px 1fr 140px;
gap:22px;
align-items:center;
padding:20px;
background:#1e293b;
border-radius:20px;
margin-bottom:18px;
}

.product-image{
width:120px;
height:120px;
object-fit:contain;
background:#0f172a;
padding:10px;
border-radius:14px;
}

.product-name{
font-size:22px;
font-weight:600;
margin-bottom:12px;
}

.product-info{
font-size:14px;
line-height:2;
color:#94a3b8;
}

.product-price{
font-size:30px;
font-weight:700;
color:#22c55e;
text-align:right;
}

/* FORM */

.form-box{
background:#111827;
padding:28px;
border-radius:24px;
border:1px solid rgba(255,255,255,0.05);
}

.form-grid{
display:grid;
grid-template-columns:1fr 1fr;
gap:20px;
}

.input-box{
display:flex;
flex-direction:column;
}

.input-box label{
font-size:14px;
margin-bottom:10px;
color:#d1d5db;
}

.input-box input,
.input-box textarea{
background:#1e293b;
border:none;
outline:none;
padding:16px;
border-radius:16px;
color:white;
font-size:14px;
}

.input-box textarea{
height:120px;
resize:none;
}

.full-width{
grid-column:1/3;
}

/* SUMMARY */

.summary-box{
background:#111827;
padding:28px;
border-radius:24px;
height:fit-content;
border:1px solid rgba(255,255,255,0.05);
position:sticky;
top:20px;
}

.summary-title{
font-size:28px;
font-weight:700;
margin-bottom:26px;
}

.summary-row{
display:flex;
justify-content:space-between;
margin-bottom:18px;
font-size:15px;
color:#d1d5db;
}

.total{
font-size:38px;
font-weight:700;
color:#22c55e;
margin-top:32px;
}

/* BUTTON */

.place-order-btn{
display:flex;
align-items:center;
justify-content:center;
width:100%;
padding:18px;
background:#22c55e;
border:none;
border-radius:18px;
color:white;
font-size:16px;
font-weight:600;
cursor:pointer;
margin-top:30px;
transition:0.3s;
text-decoration:none;
}

.place-order-btn:hover{
background:#16a34a;
}

/* RESPONSIVE */

@media(max-width:950px){

.checkout-layout{
grid-template-columns:1fr;
}

.form-grid{
grid-template-columns:1fr;
}

.full-width{
grid-column:auto;
}

.product-card{
grid-template-columns:1fr;
text-align:center;
}

.product-price{
text-align:center;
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

</div>

<!-- PAGE -->

<div class="container">

<div class="page-title">

Checkout

</div>

<form action="payment.jsp"
method="post">

<div class="checkout-layout">

<!-- LEFT -->

<div class="left-section">

<!-- PRODUCTS -->

<div class="products-box">

<div class="section-title">

Selected Products

</div>

<%

if(selectedProducts.length > 0){

Connection con =
DBConnection.getConnection();

for(String productId : selectedProducts){

PreparedStatement ps =
con.prepareStatement(
"SELECT * FROM products WHERE id=?"
);

ps.setString(1, productId);

ResultSet rs =
ps.executeQuery();

if(rs.next()){

int price =
Integer.parseInt(
rs.getString("price")
);

total += price;

%>

<!-- PRODUCT -->

<div class="product-card">

<img src="<%=rs.getString("image")%>"
class="product-image">

<div>

<div class="product-name">

<%=rs.getString("name")%>

</div>

<div class="product-info">

Processor :
<%=rs.getString("processor")%>

<br>

RAM :
<%=rs.getString("ram")%>

<br>

Storage :
<%=rs.getString("storage")%>

<br>

Condition :
<%=rs.getString("product_condition")%>

</div>

</div>

<div class="product-price">

₹ <%=rs.getString("price")%>

</div>

</div>

<!-- HIDDEN PRODUCT -->

<input type="hidden"
name="selectedProduct"
value="<%=productId%>">

<%

}

}

}else{

%>

<div class="product-info">

No Products Selected

</div>

<%

}

%>

</div>

<!-- SHIPPING -->

<div class="form-box">

<div class="section-title">

Shipping Information

</div>

<div class="form-grid">

<div class="input-box">

<label>

First Name

</label>

<input type="text"
name="firstname"
placeholder="Enter first name"
required>

</div>

<div class="input-box">

<label>

Last Name

</label>

<input type="text"
name="lastname"
placeholder="Enter last name"
required>

</div>

<div class="input-box full-width">

<label>

Address

</label>

<textarea
name="address"
placeholder="Enter complete address"
required></textarea>

</div>

<div class="input-box">

<label>

City

</label>

<input type="text"
name="city"
placeholder="Enter city"
required>

</div>

<div class="input-box">

<label>

Pincode

</label>

<input type="text"
name="pincode"
placeholder="Enter pincode"
required>

</div>

<div class="input-box">

<label>

Phone Number

</label>

<input type="text"
name="phone"
placeholder="Enter phone number"
required>

</div>

<div class="input-box">

<label>

Email Address

</label>

<input type="email"
name="email"
placeholder="Enter email"
required>

</div>

</div>

</div>

</div>

<!-- SUMMARY -->

<div class="summary-box">

<div class="summary-title">

Order Summary

</div>

<div class="summary-row">

<div>

Products

</div>

<div>

<%=selectedProducts.length%>

</div>

</div>

<div class="summary-row">

<div>

Shipping

</div>

<div>

FREE

</div>

</div>

<div class="summary-row">

<div>

EcoBin Protection

</div>

<div>

Included

</div>

</div>

<div class="total">

₹ <%=total%>

</div>

<input type="hidden"
name="total"
value="<%=total%>">

<button type="submit"
class="place-order-btn">

Continue To Payment

</button>

</div>

</div>

</form>

</div>

</body>

</html>