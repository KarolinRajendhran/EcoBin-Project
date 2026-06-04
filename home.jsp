<%

String email =
(String)session.getAttribute(
"email"
);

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

EcoBin Marketplace

</title>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<link rel="stylesheet"
href="css/style.css">

<style>

body{
background:#050816;
color:white;
font-family:'Inter',sans-serif;
overflow-x:hidden;
margin:0;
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
align-items:center;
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

.hero{
min-height:92vh;
display:flex;
flex-direction:column;
justify-content:center;
align-items:center;
text-align:center;
padding:60px;
background:
linear-gradient(rgba(0,0,0,0.78),
rgba(0,0,0,0.82)),
url('https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=1800&auto=format&fit=crop&sat=-100');

background-size:cover;
background-position:center;
}

.hero h1{
font-size:72px;
max-width:1000px;
line-height:1.2;
margin-bottom:30px;
}

.hero p{
max-width:900px;
font-size:21px;
line-height:2;
color:#d1d5db;
margin-bottom:40px;
}

.btn{
padding:18px 34px;
background:#22c55e;
border-radius:14px;
text-decoration:none;
color:white;
font-weight:bold;
transition:0.3s;
display:inline-block;
}

.btn:hover{
transform:translateY(-4px);
background:#16a34a;
}

/* STATS */

.stats{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(250px,1fr));
gap:30px;
padding:80px;
}

.stat-card{
background:rgba(15,23,42,0.95);
padding:40px;
border-radius:24px;
text-align:center;
border:1px solid rgba(255,255,255,0.05);
transition:0.3s;
}

.stat-card:hover{
transform:translateY(-6px);
}

.stat-card h1{
font-size:48px;
color:#22c55e;
margin-bottom:15px;
}

/* SECTION TITLE */

.title{
font-size:52px;
text-align:center;
margin-top:50px;
margin-bottom:50px;
}

/* GRID */

.product-grid{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(320px,1fr));
gap:35px;
padding:0 70px 70px;
}

/* CARD */

.card{
background:rgba(15,23,42,0.96);
border-radius:28px;
overflow:hidden;
border:1px solid rgba(255,255,255,0.05);
transition:0.3s;
}

.card:hover{
transform:translateY(-8px);
}

.card img{
width:100%;
height:280px;
object-fit:cover;
}

.card-content{
padding:30px;
}

.card-content h2{
font-size:28px;
margin-bottom:18px;
}

.card-content p{
line-height:2;
color:#d1d5db;
}

/* FOOTER */

.footer{
background:#020617;
padding:40px;
text-align:center;
color:#94a3b8;
margin-top:80px;
}

/* RESPONSIVE */

@media(max-width:768px){

.hero h1{
font-size:42px;
}

.hero p{
font-size:17px;
}

.title{
font-size:38px;
}

.navbar{
padding:20px;
flex-direction:column;
gap:20px;
}

.product-grid{
padding:20px;
}

.stats{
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
<a href="logout.jsp">Logout</a>

</div>

</div>

<!-- HERO -->

<div class="hero">

<h1>

Sustainable Technology Marketplace For A Greener Future

</h1>

<p>

Buy, sell and recycle electronics responsibly through
EcoBin’s trusted e-waste marketplace ecosystem.

</p>

<a href="products.jsp"
class="btn">

Explore Marketplace

</a>

</div>

<!-- STATS -->

<div class="stats">

<div class="stat-card">

<h1>

12K+

</h1>

<p>

Products Recycled

</p>

</div>

<div class="stat-card">

<h1>

8 Tons

</h1>

<p>

E-Waste Reduced

</p>

</div>

<div class="stat-card">

<h1>

4K+

</h1>

<p>

Customers

</p>

</div>

<div class="stat-card">

<h1>

1200+

</h1>

<p>

Verified Sellers

</p>

</div>

</div>

<!-- FEATURES -->

<h1 class="title">

Why EcoBin?

</h1>

<div class="product-grid">

<div class="card">

<img src="https://i.pinimg.com/1200x/53/b2/71/53b271eda5482e1ff6e61a550b682d7c.jpg">

<div class="card-content">

<h2>

Reduce E-Waste

</h2>

<p>

Prevent electronic pollution through responsible
reuse and recycling systems.

</p>

</div>

</div>

<div class="card">

<img src="https://i.pinimg.com/736x/2b/7d/65/2b7d65a5b8db867f4846bd0304378a11.jpg">

<div class="card-content">

<h2>

Sustainable Reuse

</h2>

<p>

Extend the lifecycle of electronics and reduce
landfill accumulation.

</p>

</div>

</div>

<div class="card">

<img src="https://i.pinimg.com/webp/1200x/94/29/c9/9429c9bf49cf55ea298066dce5284b65.webp">

<div class="card-content">

<h2>

Trusted Marketplace

</h2>

<p>

Verified sellers and quality checked products ensure
safe transactions.

</p>

</div>

</div>

</div>

<!-- FOOTER -->

<div class="footer">

© 2026 EcoBin Marketplace | Sustainable Technology Exchange

</div>

<script src="js/script.js"></script>

</body>

</html>