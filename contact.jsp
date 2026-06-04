<!DOCTYPE html>
<html>

<head>

<title>

Contact EcoBin

</title>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<link rel="stylesheet"
href="css/style.css">

<style>

body{
margin:0;
font-family:'Inter',sans-serif;
background:#050816;
color:white;
overflow-x:hidden;
}

/* NAVBAR */

.navbar{
width:100%;
padding:22px 60px;
display:flex;
justify-content:space-between;
align-items:center;
background:rgba(5,8,22,0.92);
backdrop-filter:blur(12px);
position:sticky;
top:0;
z-index:999;
border-bottom:1px solid rgba(255,255,255,0.08);
box-sizing:border-box;
}

.logo{
font-size:34px;
font-weight:700;
color:#22c55e;
}

.nav-links{
display:flex;
gap:35px;
}

.nav-links a{
text-decoration:none;
color:white;
font-weight:500;
transition:0.3s;
}

.nav-links a:hover{
color:#22c55e;
}

/* HERO */

.contact-hero{
padding:120px 60px 90px;
text-align:center;
background:
linear-gradient(rgba(0,0,0,0.78),
rgba(0,0,0,0.84)),
url('https://images.unsplash.com/photo-1520607162513-77705c0f0d4a?q=80&w=1800&auto=format&fit=crop');

background-size:cover;
background-position:center;
}

.contact-hero h1{
font-size:72px;
margin-bottom:25px;
}

.contact-hero p{
max-width:900px;
margin:auto;
line-height:2;
font-size:20px;
color:#d1d5db;
}

/* CONTACT SECTION */

.contact-container{
width:92%;
max-width:1450px;
margin:80px auto;
display:grid;
grid-template-columns:1.1fr 1fr;
gap:50px;
align-items:start;
}

/* LEFT SIDE */

.contact-info{
background:rgba(15,23,42,0.96);
padding:50px;
border-radius:32px;
border:1px solid rgba(255,255,255,0.06);
}

.contact-info h2{
font-size:42px;
margin-bottom:25px;
}

.contact-info p{
line-height:2;
color:#cbd5e1;
font-size:17px;
margin-bottom:35px;
}

/* INFO BOX */

.info-box{
display:flex;
gap:20px;
align-items:flex-start;
background:rgba(255,255,255,0.03);
padding:28px;
border-radius:24px;
margin-bottom:25px;
transition:0.3s;
}

.info-box:hover{
transform:translateY(-5px);
background:rgba(255,255,255,0.05);
}

.info-icon{
font-size:34px;
color:#22c55e;
min-width:50px;
}

.info-content h3{
margin:0 0 10px;
font-size:24px;
}

.info-content p{
margin:0;
line-height:1.8;
color:#cbd5e1;
}

/* FORM */

.contact-form{
background:rgba(15,23,42,0.96);
padding:50px;
border-radius:32px;
border:1px solid rgba(255,255,255,0.06);
}

.contact-form h2{
font-size:42px;
margin-bottom:30px;
}

.input-group{
margin-bottom:25px;
}

.input-group label{
display:block;
margin-bottom:12px;
font-size:16px;
color:#d1d5db;
}

.input-group input,
.input-group textarea{
width:100%;
padding:18px 20px;
border:none;
border-radius:18px;
background:#0f172a;
color:white;
font-size:16px;
outline:none;
box-sizing:border-box;
border:1px solid rgba(255,255,255,0.05);
transition:0.3s;
}

.input-group input:focus,
.input-group textarea:focus{
border:1px solid #22c55e;
box-shadow:0 0 15px rgba(34,197,94,0.3);
}

.input-group textarea{
height:180px;
resize:none;
line-height:1.8;
}

/* BUTTON */

.submit-btn{
width:100%;
padding:20px;
border:none;
border-radius:18px;
background:#22c55e;
color:white;
font-size:18px;
font-weight:700;
cursor:pointer;
transition:0.3s;
}

.submit-btn:hover{
background:#16a34a;
transform:translateY(-4px);
}

/* MAP */

.map-section{
width:92%;
max-width:1450px;
margin:0 auto 100px;
}

.map-box{
overflow:hidden;
border-radius:32px;
border:1px solid rgba(255,255,255,0.06);
}

.map-box iframe{
width:100%;
height:500px;
border:none;
}

/* FOOTER */

.footer{
background:#020617;
padding:45px;
text-align:center;
color:#94a3b8;
margin-top:80px;
}

/* RESPONSIVE */

@media(max-width:992px){

.contact-container{
grid-template-columns:1fr;
}

.contact-hero h1{
font-size:48px;
}

}

@media(max-width:768px){

.navbar{
padding:20px;
flex-direction:column;
gap:20px;
}

.contact-hero{
padding:100px 20px 70px;
}

.contact-hero h1{
font-size:38px;
}

.contact-info,
.contact-form{
padding:30px;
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

<a href="home.jsp">Home</a>
<a href="products.jsp">Marketplace</a>
<a href="about.jsp">About</a>
<a href="contact.jsp">Contact</a>
<a href="login.jsp">Login</a>

</div>

</div>

<!-- HERO -->

<div class="contact-hero">

<h1>

Let's Build A Greener Future Together

</h1>

<p>

Have questions about EcoBin, sustainable electronics,
seller partnerships or marketplace support?
Our team is here to help you responsibly navigate
the future of e-waste management and technology reuse.

</p>

</div>

<!-- CONTACT SECTION -->

<div class="contact-container">

<!-- LEFT -->

<div class="contact-info">

<h2>

Get In Touch

</h2>

<p>

EcoBin is committed to creating a sustainable
digital ecosystem through responsible electronics
reuse and recycling solutions. Reach out to our
team for support, collaborations or business inquiries.

</p>

<div class="info-box">

<div class="info-icon">

📍

</div>

<div class="info-content">

<h3>

Head Office

</h3>

<p>

EcoBin Sustainability Hub,
Bengaluru Tech Park,
Karnataka, India

</p>

</div>

</div>

<div class="info-box">

<div class="info-icon">

📞

</div>

<div class="info-content">

<h3>

Phone Support

</h3>

<p>

+91 98765 43210

<br>

Mon - Sat | 9 AM - 7 PM

</p>

</div>

</div>

<div class="info-box">

<div class="info-icon">

✉️

</div>

<div class="info-content">

<h3>

Email Address

</h3>

<p>

support@ecobin.com

<br>

partners@ecobin.com

</p>

</div>

</div>

<div class="info-box">

<div class="info-icon">

🌍

</div>

<div class="info-content">

<h3>

Global Sustainability Mission

</h3>

<p>

Helping communities reduce e-waste and
extend the lifecycle of modern electronics.

</p>

</div>

</div>

</div>

<!-- RIGHT -->

<div class="contact-form">

<h2>

Send Us A Message

</h2>

<form>

<div class="input-group">

<label>

Full Name

</label>

<input type="text"
placeholder="Enter your full name">

</div>

<div class="input-group">

<label>

Email Address

</label>

<input type="email"
placeholder="Enter your email address">

</div>

<div class="input-group">

<label>

Subject

</label>

<input type="text"
placeholder="Enter subject">

</div>

<div class="input-group">

<label>

Message

</label>

<textarea
placeholder="Write your message here..."></textarea>

</div>

<button class="submit-btn">

Send Message

</button>

</form>

</div>

</div>

<!-- MAP -->

<div class="map-section">

<div class="map-box">

<iframe
src="https://maps.google.com/maps?q=Bangalore&t=&z=13&ie=UTF8&iwloc=&output=embed">
</iframe>

</div>

</div>

<!-- FOOTER -->

<div class="footer">

© 2026 EcoBin Marketplace |
Sustainable Technology Exchange

</div>

<script src="js/script.js"></script>

</body>

</html>