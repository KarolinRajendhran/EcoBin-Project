<%@ page import="java.util.*" %>
<%@ page import="java.sql.*" %>
<%@ page import="com.ecobin.utils.DBConnection" %>

<%

ArrayList<String> wishlist =
(ArrayList<String>)
session.getAttribute("wishlist");

if(wishlist == null){

wishlist = new ArrayList<String>();
}

/* REMOVE PRODUCT */

String remove =
request.getParameter("remove");

if(remove != null){

wishlist.remove(remove);

session.setAttribute(
"wishlist",
wishlist
);

}

%>

<!DOCTYPE html>
<html>

<head>

<title>

Wishlist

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
}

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

.container{
width:92%;
max-width:1450px;
margin:40px auto;
}

.page-title{
font-size:42px;
font-weight:700;
margin-bottom:30px;
}

.wishlist-layout{
display:grid;
grid-template-columns:1fr 320px;
gap:24px;
}

.products-section{
display:flex;
flex-direction:column;
gap:22px;
}

.product-card{
background:#111827;
padding:24px;
border-radius:22px;
display:grid;
grid-template-columns:220px 1fr 180px;
gap:24px;
align-items:center;
border:1px solid rgba(255,255,255,0.05);
}

.product-image{
width:160px;
height:160px;
object-fit:contain;
background:#1e293b;
padding:14px;
border-radius:18px;
}

.product-name{
font-size:24px;
font-weight:600;
margin-bottom:14px;
}

.product-info{
font-size:14px;
line-height:2;
color:#94a3b8;
}

.price-section{
text-align:right;
}

.stock{
font-size:14px;
color:#4ade80;
margin-bottom:18px;
font-weight:600;
}

.remove-btn{
display:inline-block;
padding:11px 16px;
background:#ef4444;
color:white;
text-decoration:none;
border-radius:12px;
font-size:13px;
font-weight:600;
}

.summary-box{
background:#111827;
padding:24px;
border-radius:22px;
height:fit-content;
border:1px solid rgba(255,255,255,0.05);
position:sticky;
top:20px;
}

.summary-title{
font-size:26px;
font-weight:700;
margin-bottom:24px;
}

.summary-row{
display:flex;
justify-content:space-between;
margin-bottom:16px;
font-size:15px;
color:#d1d5db;
}

.total{
font-size:34px;
font-weight:700;
color:#22c55e;
margin-top:30px;
}

.checkout-btn{
display:block;
width:100%;
padding:16px;
background:#22c55e;
color:white;
border:none;
border-radius:16px;
font-size:15px;
font-weight:600;
margin-top:28px;
cursor:pointer;
}

.empty-box{
background:#111827;
padding:70px;
border-radius:22px;
text-align:center;
font-size:18px;
color:#94a3b8;
}

</style>

</head>

<body>

<div class="navbar">

<div class="logo">

EcoBin

</div>

</div>

<div class="container">

<div class="page-title">

My Wishlist

</div>

<form action="checkout.jsp"
method="post">

<div class="wishlist-layout">

<!-- PRODUCTS -->

<div class="products-section">

<%

int total = 0;

if(!wishlist.isEmpty()){

Connection con =
DBConnection.getConnection();

for(String productId : wishlist){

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

<div style="display:flex;align-items:center;gap:16px;">

<input type="checkbox"
name="selectedProduct"
value="<%=rs.getString("id")%>"
class="product-check"
data-price="<%=rs.getString("price")%>"
checked
style="
width:22px;
height:22px;
accent-color:#22c55e;
cursor:pointer;
">

<img src="<%=rs.getString("image")%>"
class="product-image">

</div>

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

<br><br>

<span style="
color:#22c55e;
font-size:22px;
font-weight:700;
">

₹ <%=rs.getString("price")%>

</span>

</div>

</div>

<div class="price-section">

<div class="stock">

✓ Ready For Checkout

</div>

<br>

<a href="wishlist.jsp?remove=<%=productId%>"
class="remove-btn">

Remove

</a>

</div>

</div>

<%

}

}

}else{

%>

<div class="empty-box">

No Products Added To Wishlist

</div>

<%

}

%>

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

<%=wishlist.size()%>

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

<div class="total"
id="totalPrice">

₹ <%=total%>

</div>

<button type="submit"
class="checkout-btn">

Proceed To Checkout

</button>

</div>

</div>

</form>

</div>

<script>

const checkboxes =
document.querySelectorAll('.product-check');

const totalPrice =
document.getElementById('totalPrice');

function updateTotal(){

let total = 0;

checkboxes.forEach((box)=>{

if(box.checked){

total += parseInt(
box.dataset.price
);

}

});

totalPrice.innerHTML =
'₹ ' + total;

}

checkboxes.forEach((box)=>{

box.addEventListener(
'change',
updateTotal
);

});

updateTotal();

</script>

</body>

</html>