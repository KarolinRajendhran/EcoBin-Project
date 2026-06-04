<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<div class="sidebar">

<h2>

EcoBin

</h2>

<a href="dashboard.jsp">

Dashboard

</a>

<a href="addProduct.jsp">

Add Product

</a>

<a href="manageProducts.jsp">

Manage Products

</a>

<a href="orders.jsp">

Orders

</a>

<a href="analytics.jsp">

Analytics

</a>

<a href="../logout">

Logout

</a>

</div>

<style>

.sidebar{
width:250px;
height:100vh;
background:#111827;
position:fixed;
top:0;
left:0;
padding-top:30px;
}

.sidebar h2{
text-align:center;
color:#22c55e;
margin-bottom:40px;
}

.sidebar a{
display:block;
padding:16px 25px;
color:white;
text-decoration:none;
font-weight:bold;
transition:0.3s;
}

.sidebar a:hover{
background:#1f2937;
color:#22c55e;
}

</style>