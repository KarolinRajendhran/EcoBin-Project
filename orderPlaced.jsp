<!DOCTYPE html>
<html>

<head>

<title>

Order Placed

</title>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<link rel="preconnect"
href="https://fonts.googleapis.com">

<link rel="preconnect"
href="https://fonts.gstatic.com"
crossorigin>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap"
rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Poppins',sans-serif;
}

body{
min-height:100vh;
display:flex;
justify-content:center;
align-items:center;
overflow-x:hidden;
overflow-y:auto;
padding:40px 20px;
background:
linear-gradient(
135deg,
#0f172a,
#1e3a8a,
#22c55e
);
position:relative;
}

/* ANIMATED BLOBS */

.blob{
position:absolute;
border-radius:50%;
filter:blur(80px);
opacity:0.45;
animation:float 10s infinite ease-in-out;
}

.blob1{
width:300px;
height:300px;
background:#22c55e;
top:-50px;
left:-50px;
}

.blob2{
width:350px;
height:350px;
background:#3b82f6;
bottom:-100px;
right:-80px;
animation-delay:2s;
}

.blob3{
width:250px;
height:250px;
background:#a855f7;
top:40%;
left:60%;
animation-delay:4s;
}

@keyframes float{

0%{
transform:translateY(0px) translateX(0px);
}

50%{
transform:translateY(-30px) translateX(20px);
}

100%{
transform:translateY(0px) translateX(0px);
}

}

/* MAIN CARD */

.success-container{
position:relative;
z-index:2;
width:90%;
max-width:760px;
background:rgba(255,255,255,0.12);
backdrop-filter:blur(18px);
border:1px solid rgba(255,255,255,0.15);
border-radius:36px;
padding:60px;
text-align:center;
box-shadow:0 20px 60px rgba(0,0,0,0.35);
animation:fadeUp 1s ease;
}

@keyframes fadeUp{

from{
opacity:0;
transform:translateY(50px);
}

to{
opacity:1;
transform:translateY(0px);
}

}

/* CHECKMARK */

.check-wrapper{
width:150px;
height:150px;
background:
linear-gradient(
135deg,
#22c55e,
#16a34a
);
border-radius:50%;
display:flex;
justify-content:center;
align-items:center;
margin:auto;
margin-bottom:34px;
box-shadow:0 15px 40px rgba(34,197,94,0.45);
animation:pop 0.8s ease;
}

@keyframes pop{

0%{
transform:scale(0);
}

70%{
transform:scale(1.15);
}

100%{
transform:scale(1);
}

}

.check{
font-size:72px;
color:white;
font-weight:700;
}

/* TEXT */

.success-title{
font-size:52px;
font-weight:800;
color:white;
margin-bottom:18px;
}

.success-subtitle{
font-size:18px;
line-height:1.9;
color:#e2e8f0;
margin-bottom:36px;
}

/* ORDER INFO */

.order-box{
background:rgba(255,255,255,0.08);
border-radius:24px;
padding:28px;
margin-bottom:34px;
display:grid;
grid-template-columns:1fr 1fr 1fr;
gap:18px;
}

.info-card{
background:rgba(255,255,255,0.08);
padding:20px;
border-radius:20px;
}

.info-title{
font-size:13px;
color:#cbd5e1;
margin-bottom:10px;
text-transform:uppercase;
letter-spacing:1px;
}

.info-value{
font-size:18px;
font-weight:700;
color:white;
}

/* DELIVERY */

.delivery-box{
background:rgba(255,255,255,0.08);
border-radius:24px;
padding:30px;
margin-bottom:34px;
text-align:left;
}

.delivery-title{
font-size:24px;
font-weight:700;
margin-bottom:20px;
color:white;
}

.timeline{
display:flex;
flex-direction:column;
gap:20px;
}

.timeline-item{
display:flex;
align-items:center;
gap:18px;
}

.timeline-circle{
width:18px;
height:18px;
border-radius:50%;
background:#22c55e;
box-shadow:0 0 15px rgba(34,197,94,0.6);
}

.timeline-text{
font-size:15px;
color:#e2e8f0;
}

/* BUTTONS */

.button-group{
display:flex;
justify-content:center;
gap:18px;
flex-wrap:wrap;
}

.btn{
padding:18px 30px;
border-radius:18px;
font-size:15px;
font-weight:600;
text-decoration:none;
transition:0.3s;
display:inline-flex;
align-items:center;
justify-content:center;
min-width:220px;
}

.primary-btn{
background:white;
color:#0f172a;
}

.primary-btn:hover{
transform:translateY(-3px);
background:#f8fafc;
}

.secondary-btn{
background:rgba(255,255,255,0.08);
border:1px solid rgba(255,255,255,0.18);
color:white;
}

.secondary-btn:hover{
background:rgba(255,255,255,0.15);
transform:translateY(-3px);
}

/* CONFETTI */

.confetti{
position:absolute;
width:12px;
height:12px;
background:white;
top:-20px;
animation:fall linear infinite;
opacity:0.8;
}

@keyframes fall{

0%{
transform:translateY(-100px) rotate(0deg);
opacity:1;
}

100%{
transform:translateY(110vh) rotate(720deg);
opacity:0;
}

}

/* RESPONSIVE */

@media(max-width:850px){

.success-container{
padding:40px 24px;
}

.success-title{
font-size:38px;
}

.order-box{
grid-template-columns:1fr;
}

.check-wrapper{
width:120px;
height:120px;
}

.check{
font-size:56px;
}

}

</style>

</head>

<body>

<!-- BLOBS -->

<div class="blob blob1"></div>

<div class="blob blob2"></div>

<div class="blob blob3"></div>

<!-- CONFETTI -->

<div class="confetti"
style="left:10%;animation-duration:6s;background:#22c55e;"></div>

<div class="confetti"
style="left:25%;animation-duration:8s;background:#3b82f6;"></div>

<div class="confetti"
style="left:40%;animation-duration:7s;background:#facc15;"></div>

<div class="confetti"
style="left:55%;animation-duration:5s;background:#ec4899;"></div>

<div class="confetti"
style="left:70%;animation-duration:9s;background:#22c55e;"></div>

<div class="confetti"
style="left:85%;animation-duration:6s;background:#a855f7;"></div>

<!-- SUCCESS CARD -->

<div class="success-container">

<div class="check-wrapper">

<div class="check">

✓

</div>

</div>

<div class="success-title">

Order Placed Successfully

</div>

<div class="success-subtitle">

Your EcoBin order has been confirmed and payment was completed successfully.  
You will receive delivery updates and tracking information shortly.

</div>

<!-- ORDER INFO -->

<div class="order-box">

<div class="info-card">

<div class="info-title">

Order ID

</div>

<div class="info-value">

#ECO78452

</div>

</div>

<div class="info-card">

<div class="info-title">

Estimated Delivery

</div>

<div class="info-value">

3 - 5 Days

</div>

</div>

<div class="info-card">

<div class="info-title">

Payment Status

</div>

<div class="info-value">

Successful

</div>

</div>

</div>

<!-- DELIVERY -->

<div class="delivery-box">

<div class="delivery-title">

Delivery Timeline

</div>

<div class="timeline">

<div class="timeline-item">

<div class="timeline-circle"></div>

<div class="timeline-text">

Order Confirmed Successfully

</div>

</div>

<div class="timeline-item">

<div class="timeline-circle"></div>

<div class="timeline-text">

Seller Preparing Shipment

</div>

</div>

<div class="timeline-item">

<div class="timeline-circle"></div>

<div class="timeline-text">

Out For Delivery Soon

</div>

</div>

</div>

</div>

<!-- BUTTONS -->

<div class="button-group">

<a href="../products.jsp"
class="btn primary-btn">

Continue Shopping

</a>

<a href="wishlist.jsp"
class="btn secondary-btn">

View Wishlist

</a>

</div>

</div>

</body>

</html>