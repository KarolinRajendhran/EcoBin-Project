<%@ page import="java.util.*" %>

<%

String total =
request.getParameter("total");

if(total == null){

total = "0";
}

String firstname =
request.getParameter("firstname");

String lastname =
request.getParameter("lastname");

String fullname =
firstname + " " + lastname;

String email =
request.getParameter("email");

String phone =
request.getParameter("phone");

String address =
request.getParameter("address");

String city =
request.getParameter("city");

String pincode =
request.getParameter("pincode");

String[] selectedProducts =
request.getParameterValues(
"selectedProduct"
);

%>

<!DOCTYPE html>
<html>

<head>

<title>

Payment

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
background:#eef2ff;
padding:40px;
}

.payment-container{
max-width:1200px;
margin:auto;
display:grid;
grid-template-columns:320px 1fr;
background:white;
border-radius:30px;
overflow:hidden;
box-shadow:0 10px 40px rgba(0,0,0,0.08);
}

/* SIDEBAR */

.sidebar{
background:#0f172a;
padding:34px;
color:white;
}

.logo{
font-size:34px;
font-weight:700;
margin-bottom:40px;
}

.sidebar-box{
padding:20px;
border-radius:18px;
background:rgba(255,255,255,0.05);
margin-bottom:18px;
cursor:pointer;
transition:0.3s;
border:1px solid transparent;
}

.sidebar-box:hover{
border-color:#22c55e;
background:rgba(255,255,255,0.08);
}

.sidebar-box.active{
background:#22c55e;
}

/* CONTENT */

.payment-content{
padding:42px;
}

.top{
display:flex;
justify-content:space-between;
align-items:center;
margin-bottom:40px;
}

.title{
font-size:38px;
font-weight:700;
color:#0f172a;
}

.amount{
font-size:42px;
font-weight:700;
color:#22c55e;
}

.payment-section{
display:none;
background:#f8fafc;
padding:28px;
border-radius:24px;
border:1px solid #e2e8f0;
}

.payment-section.active{
display:block;
}

.section-title{
font-size:24px;
font-weight:700;
margin-bottom:10px;
color:#0f172a;
}

.section-info{
font-size:14px;
line-height:1.8;
color:#64748b;
margin-bottom:24px;
}

/* INPUT */

.input-box{
margin-bottom:20px;
}

.input-box label{
display:block;
margin-bottom:10px;
font-size:14px;
font-weight:500;
color:#334155;
}

.input-box input{
width:100%;
padding:16px;
background:white;
border:1px solid #dbeafe;
border-radius:16px;
outline:none;
font-size:14px;
}

.grid{
display:grid;
grid-template-columns:1fr 1fr;
gap:18px;
}

/* OPTIONS */

.option-grid{
display:grid;
grid-template-columns:1fr 1fr;
gap:18px;
margin-top:20px;
}

.option-box{
background:white;
padding:22px;
border-radius:18px;
border:2px solid #dbeafe;
cursor:pointer;
transition:0.3s;
text-align:center;
}

.option-box:hover{
transform:translateY(-3px);
border-color:#22c55e;
}

.option-box.active{
border-color:#22c55e;
background:#dcfce7;
}

.option-title{
font-size:16px;
font-weight:600;
margin-bottom:8px;
color:#0f172a;
}

.option-desc{
font-size:13px;
color:#64748b;
}

/* BUTTON */

.pay-btn{
width:100%;
padding:20px;
background:#22c55e;
border:none;
border-radius:20px;
color:white;
font-size:17px;
font-weight:600;
cursor:pointer;
transition:0.3s;
margin-top:30px;
}

.pay-btn:hover{
background:#16a34a;
transform:translateY(-2px);
}

@media(max-width:950px){

.payment-container{
grid-template-columns:1fr;
}

.grid,
.option-grid{
grid-template-columns:1fr;
}

}

</style>

</head>

<body>

<div class="payment-container">

<!-- SIDEBAR -->

<div class="sidebar">

<div class="logo">

EcoBin Pay

</div>

<div class="sidebar-box active"
onclick="showSection('cards',this)">

Cards

</div>

<div class="sidebar-box"
onclick="showSection('upi',this)">

UPI

</div>

<div class="sidebar-box"
onclick="showSection('netbanking',this)">

Net Banking

</div>

<div class="sidebar-box"
onclick="showSection('cod',this)">

Cash On Delivery

</div>

</div>

<!-- CONTENT -->

<div class="payment-content">

<form action="placeOrder.jsp"
method="post">

<div class="top">

<div class="title">

Complete Payment

</div>

<div class="amount">

₹ <%=total%>

</div>

</div>

<!-- CARDS -->

<div class="payment-section active"
id="cards">

<div class="section-title">

Card Payment

</div>

<div class="section-info">

Pay securely using your debit or credit card.

</div>

<div class="option-grid">

<div class="option-box selectable">

<div class="option-title">

Visa

</div>

<div class="option-desc">

International Card

</div>

</div>

<div class="option-box selectable">

<div class="option-title">

Mastercard

</div>

<div class="option-desc">

Secure Payments

</div>

</div>

</div>

<div class="input-box">

<label>

Card Holder Name

</label>

<input type="text"
placeholder="Enter card holder name">

</div>

<div class="input-box">

<label>

Card Number

</label>

<input type="text"
placeholder="XXXX XXXX XXXX XXXX">

</div>

<div class="grid">

<div class="input-box">

<label>

Expiry Date

</label>

<input type="text"
placeholder="MM/YY">

</div>

<div class="input-box">

<label>

CVV

</label>

<input type="password"
placeholder="***">

</div>

</div>

<button type="submit"
class="pay-btn">

Make Payment

</button>

</div>

<!-- UPI -->

<div class="payment-section"
id="upi">

<div class="section-title">

UPI Payment

</div>

<div class="section-info">

Choose your preferred UPI application.

</div>

<div class="option-grid">

<div class="option-box selectable">

<div class="option-title">

Google Pay

</div>

<div class="option-desc">

Fast UPI Payment

</div>

</div>

<div class="option-box selectable">

<div class="option-title">

PhonePe

</div>

<div class="option-desc">

Trusted by Millions

</div>

</div>

<div class="option-box selectable">

<div class="option-title">

Paytm

</div>

<div class="option-desc">

Instant Transfer

</div>

</div>

</div>

<button type="submit"
class="pay-btn">

Make Payment

</button>

</div>

<!-- NETBANKING -->

<div class="payment-section"
id="netbanking">

<div class="section-title">

Net Banking

</div>

<div class="section-info">

Choose your preferred bank.

</div>

<div class="option-grid">

<div class="option-box selectable">

<div class="option-title">

HDFC Bank

</div>

<div class="option-desc">

Fast Banking

</div>

</div>

<div class="option-box selectable">

<div class="option-title">

ICICI Bank

</div>

<div class="option-desc">

Secure Banking

</div>

</div>

<div class="option-box selectable">

<div class="option-title">

SBI

</div>

<div class="option-desc">

India's Largest Bank

</div>

</div>

<div class="option-box selectable">

<div class="option-title">

Axis Bank

</div>

<div class="option-desc">

Instant Login

</div>

</div>

</div>

<button type="submit"
class="pay-btn">

Make Payment

</button>

</div>

<!-- COD -->

<div class="payment-section"
id="cod">

<div class="section-title">

Cash On Delivery

</div>

<div class="section-info">

Pay after delivery at your doorstep.

</div>

<div class="option-grid">

<div class="option-box selectable active">

<div class="option-title">

Cash Payment

</div>

<div class="option-desc">

Pay When Delivered

</div>

</div>

</div>

<button type="submit"
class="pay-btn">

Confirm Order

</button>

</div>

<!-- HIDDEN DATA -->

<input type="hidden"
name="fullname"
value="<%=fullname%>">

<input type="hidden"
name="email"
value="<%=email%>">

<input type="hidden"
name="phone"
value="<%=phone%>">

<input type="hidden"
name="address"
value="<%=address%>">

<input type="hidden"
name="city"
value="<%=city%>">

<input type="hidden"
name="pincode"
value="<%=pincode%>">

<input type="hidden"
name="total"
value="<%=total%>">

<input type="hidden"
name="payment_method"
id="paymentMethod"
value="cards">

<%

if(selectedProducts != null){

for(String productId : selectedProducts){

%>

<input type="hidden"
name="selectedProduct"
value="<%=productId%>">

<%

}

}

%>

</form>

</div>

</div>

<script>

function showSection(id,element){

document
.querySelectorAll('.payment-section')
.forEach(section => {

section.classList.remove('active');

});

document
.querySelectorAll('.sidebar-box')
.forEach(box => {

box.classList.remove('active');

});

document
.getElementById(id)
.classList.add('active');

element.classList.add('active');

/* PAYMENT METHOD */

document
.getElementById('paymentMethod')
.value = id;

}

/* SELECT OPTIONS */

document
.querySelectorAll('.selectable')
.forEach(option => {

option.addEventListener(
'click',
function(){

const parent =
this.parentElement;

parent
.querySelectorAll('.selectable')
.forEach(el => {

el.classList.remove('active');

});

this.classList.add('active');

});

});

</script>

</body>

</html>