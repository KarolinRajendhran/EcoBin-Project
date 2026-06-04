<%@ page import="java.sql.*" %>
<%@ page import="com.ecobin.utils.DBConnection" %>

<%

String sellerEmail =
(String)session.getAttribute(
"email"
);

%>

<!DOCTYPE html>
<html>

<head>

<title>

Seller Orders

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

.title{
font-size:42px;
font-weight:700;
margin-bottom:30px;
}

.orders-container{
display:flex;
flex-direction:column;
gap:24px;
}

.order-card{
background:#111827;
border-radius:24px;
padding:24px;
display:grid;
grid-template-columns:140px 1fr 220px;
gap:24px;
align-items:center;
border:1px solid rgba(255,255,255,0.05);
}

.product-image{
width:120px;
height:120px;
object-fit:contain;
background:#1e293b;
padding:10px;
border-radius:18px;
}

.product-name{
font-size:24px;
font-weight:600;
margin-bottom:12px;
}

.order-info{
line-height:2;
font-size:14px;
color:#cbd5e1;
}

.status-box{
text-align:right;
}

.price{
font-size:32px;
font-weight:700;
color:#22c55e;
margin-bottom:16px;
}

.status{
display:inline-block;
padding:10px 18px;
border-radius:14px;
font-size:13px;
font-weight:600;
margin-bottom:12px;
}

.paid{
background:#22c55e;
color:white;
}

.placed{
background:#3b82f6;
color:white;
}

.empty{
background:#111827;
padding:40px;
border-radius:24px;
text-align:center;
font-size:18px;
color:#94a3b8;
}

@media(max-width:950px){

.order-card{
grid-template-columns:1fr;
text-align:center;
}

.status-box{
text-align:center;
}

}

</style>

</head>

<body>

<div class="title">

Seller Orders

</div>

<div class="orders-container">

<%

try{

Connection con =
DBConnection.getConnection();

/* FETCH ORDERS */

PreparedStatement ps =
con.prepareStatement(

"SELECT orders.*, products.* " +
"FROM orders " +
"INNER JOIN products " +
"ON orders.product_id = products.id"

);

ResultSet rs =
ps.executeQuery();

boolean hasOrders = false;

while(rs.next()){

hasOrders = true;

%>

<div class="order-card">

<img src="<%=rs.getString("image")%>"
class="product-image">

<div>

<div class="product-name">

<%=rs.getString("name")%>

</div>

<div class="order-info">

Buyer :
<%=rs.getString("fullname")%>

<br>

Email :
<%=rs.getString("email")%>

<br>

Phone :
<%=rs.getString("phone")%>

<br>

Address :
<%=rs.getString("address")%>

<br>

City :
<%=rs.getString("city")%>

<br>

Pincode :
<%=rs.getString("pincode")%>

<br>

Payment :
<%=rs.getString("payment_method")%>

</div>

</div>

<div class="status-box">

<div class="price">

₹ <%=rs.getString("total_amount")%>

</div>

<div class="status paid">

<%=rs.getString("payment_status")%>

</div>

<br>

<div class="status placed">

<%=rs.getString("order_status")%>

</div>

</div>

</div>

<%

}

if(!hasOrders){

%>

<div class="empty">

No Orders Yet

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