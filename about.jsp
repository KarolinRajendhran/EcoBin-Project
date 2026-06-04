<!DOCTYPE html>
<html>

<head>

<title>

About EcoBin

</title>

<meta charset="UTF-8">

<meta name="viewport"
content="width=device-width, initial-scale=1.0">

<link rel="stylesheet"
href="css/style.css">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Inter',sans-serif;
}

body{
background:#020617;
color:white;
overflow-x:hidden;
}

/* NAVBAR */

.navbar{
width:100%;
padding:24px 70px;
display:flex;
justify-content:space-between;
align-items:center;
background:rgba(2,6,23,0.9);
backdrop-filter:blur(14px);
position:fixed;
top:0;
z-index:999;
border-bottom:1px solid rgba(255,255,255,0.06);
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

.hero{
min-height:100vh;
display:flex;
align-items:center;
justify-content:center;
padding:120px 80px;
position:relative;
background:
linear-gradient(rgba(0,0,0,0.82),
rgba(0,0,0,0.88)),
url('https://images.unsplash.com/photo-1520607162513-77705c0f0d4a?q=80&w=1800&auto=format&fit=crop');

background-size:cover;
background-position:center;
}

.hero-content{
max-width:1200px;
text-align:center;
}

.hero-tag{
display:inline-block;
padding:12px 24px;
background:rgba(34,197,94,0.12);
border:1px solid rgba(34,197,94,0.25);
border-radius:40px;
color:#22c55e;
font-size:15px;
margin-bottom:35px;
letter-spacing:1px;
}

.hero-content h1{
font-size:90px;
line-height:1.1;
margin-bottom:35px;
}

.hero-content p{
max-width:950px;
margin:auto;
font-size:22px;
line-height:2;
color:#d1d5db;
}

/* SECTION */

.section{
width:92%;
max-width:1450px;
margin:120px auto;
}

/* SPLIT SECTION */

.split{
display:grid;
grid-template-columns:1fr 1fr;
gap:70px;
align-items:center;
}

.split img{
width:100%;
height:700px;
object-fit:cover;
border-radius:38px;
}

.split-content h2{
font-size:62px;
line-height:1.2;
margin-bottom:30px;
}

.split-content p{
font-size:18px;
line-height:2.2;
color:#cbd5e1;
margin-bottom:25px;
}

/* TITLE */

.section-title{
font-size:64px;
text-align:center;
margin-bottom:70px;
}

/* VISION BLOCK */

.vision-block{
background:
linear-gradient(145deg,
rgba(34,197,94,0.12),
rgba(15,23,42,0.98));

padding:80px;
border-radius:42px;
border:1px solid rgba(34,197,94,0.18);
text-align:center;
}

.vision-block h1{
font-size:72px;
margin-bottom:35px;
}

.vision-block p{
max-width:1000px;
margin:auto;
font-size:20px;
line-height:2.1;
color:#d1d5db;
}

/* PRINCIPLES */

.principles{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(320px,1fr));
gap:35px;
}

.principle-card{
background:#0f172a;
padding:45px;
border-radius:34px;
border:1px solid rgba(255,255,255,0.05);
transition:0.4s;
position:relative;
overflow:hidden;
}

.principle-card:hover{
transform:translateY(-10px);
}

.principle-number{
font-size:70px;
font-weight:700;
color:rgba(34,197,94,0.15);
margin-bottom:25px;
}

.principle-card h2{
font-size:32px;
margin-bottom:20px;
}

.principle-card p{
line-height:2;
color:#cbd5e1;
}

/* DIFFERENCE */

.difference{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(350px,1fr));
gap:40px;
}

.diff-card{
padding:50px;
border-radius:36px;
background:
linear-gradient(145deg,
rgba(15,23,42,0.96),
rgba(30,41,59,0.96));

border:1px solid rgba(255,255,255,0.05);
}

.diff-card h1{
font-size:56px;
color:#22c55e;
margin-bottom:20px;
}

.diff-card h2{
font-size:34px;
margin-bottom:20px;
}

.diff-card p{
line-height:2;
color:#d1d5db;
}

/* FUTURE SECTION */

.future{
display:grid;
grid-template-columns:1fr 1fr;
gap:70px;
align-items:center;
}

.future-content h1{
font-size:64px;
line-height:1.2;
margin-bottom:30px;
}

.future-content p{
font-size:18px;
line-height:2.2;
color:#d1d5db;
margin-bottom:25px;
}

.future img{
width:100%;
height:650px;
object-fit:cover;
border-radius:38px;
}

/* CTA */

.cta{
width:92%;
max-width:1450px;
margin:120px auto;
padding:100px;
text-align:center;
background:
linear-gradient(145deg,
rgba(34,197,94,0.12),
rgba(15,23,42,0.96));

border-radius:44px;
border:1px solid rgba(34,197,94,0.15);
}

.cta h1{
font-size:76px;
margin-bottom:30px;
}

.cta p{
max-width:1000px;
margin:auto;
font-size:21px;
line-height:2;
color:#d1d5db;
margin-bottom:45px;
}

.btn{
display:inline-block;
padding:20px 38px;
background:#22c55e;
color:white;
text-decoration:none;
font-size:18px;
font-weight:700;
border-radius:18px;
transition:0.3s;
}

.btn:hover{
background:#16a34a;
transform:translateY(-5px);
}

/* FOOTER */

.footer{
background:#010409;
padding:50px;
text-align:center;
color:#94a3b8;
margin-top:100px;
}

/* RESPONSIVE */

@media(max-width:992px){

.split,
.future{
grid-template-columns:1fr;
}

.hero-content h1{
font-size:56px;
}

.section-title{
font-size:44px;
}

.split-content h2,
.future-content h1{
font-size:44px;
}

.vision-block h1{
font-size:48px;
}

.cta h1{
font-size:48px;
}

}

@media(max-width:768px){

.navbar{
padding:20px;
flex-direction:column;
gap:20px;
}

.hero{
padding:120px 25px 80px;
}

.hero-content h1{
font-size:42px;
}

.hero-content p{
font-size:17px;
}

.section-title{
font-size:38px;
}

.cta{
padding:60px 25px;
}

.cta h1{
font-size:40px;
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

<div class="hero">

<div class="hero-content">

<div class="hero-tag">

ABOUT ECOBIN

</div>

<h1>

Technology Shouldn't
Destroy The Planet

</h1>

<p>

EcoBin exists to challenge the culture of disposable electronics.
We are building a digital ecosystem where technology retains value,
devices stay in circulation longer and sustainability becomes
part of everyday commerce.

</p>

</div>

</div>

<!-- SECTION 1 -->

<div class="section">

<div class="split">

<img src="https://images.unsplash.com/photo-1516321318423-f06f85e504b3?q=80&w=1800&auto=format&fit=crop">

<div class="split-content">

<h2>

A Marketplace Built Around Responsibility

</h2>

<p>

Modern technology evolves rapidly, but the systems for managing
outdated electronics have failed to keep pace.
Millions of usable devices are discarded every year despite
still holding functional and economic value.

</p>

<p>

EcoBin transforms that problem into opportunity by creating
a marketplace where electronics can be responsibly reused,
resold and redistributed instead of wasted.

</p>

<p>

Our platform focuses on long-term sustainability rather than
short-term consumption, helping users make smarter purchasing
and disposal decisions.

</p>

</div>

</div>

</div>

<!-- VISION -->

<div class="section">

<div class="vision-block">

<h1>

Our Vision

</h1>

<p>

We envision a future where sustainable technology ecosystems
become the global standard.
EcoBin aims to create a digital infrastructure where electronic
products move through multiple lifecycles instead of ending
their journey in landfills.

</p>

</div>

</div>

<!-- PRINCIPLES -->

<div class="section">

<h1 class="section-title">

Principles That Define EcoBin

</h1>

<div class="principles">

<div class="principle-card">

<div class="principle-number">

01

</div>

<h2>

Responsible Consumption

</h2>

<p>

Encouraging users to extend the value of electronics
through reuse instead of unnecessary replacement.

</p>

</div>

<div class="principle-card">

<div class="principle-number">

02

</div>

<h2>

Digital Sustainability

</h2>

<p>

Building technology systems that prioritize long-term
environmental impact alongside business growth.

</p>

</div>

<div class="principle-card">

<div class="principle-number">

03

</div>

<h2>

Accessible Circular Economy

</h2>

<p>

Making sustainable commerce practical, affordable
and scalable for modern consumers.

</p>

</div>

<div class="principle-card">

<div class="principle-number">

04

</div>

<h2>

Trust-Based Marketplace

</h2>

<p>

Creating secure buyer-seller interactions through
verified listings and transparent product information.

</p>

</div>

<div class="principle-card">

<div class="principle-number">

05

</div>

<h2>

Environmental Awareness

</h2>

<p>

Helping users understand the environmental cost of
electronic waste and unsustainable consumption habits.

</p>

</div>

<div class="principle-card">

<div class="principle-number">

06

</div>

<h2>

Innovation With Purpose

</h2>

<p>

Using digital innovation not just for convenience,
but for measurable environmental progress.

</p>

</div>

</div>

</div>

<!-- DIFFERENCE -->

<div class="section">

<h1 class="section-title">

What Makes EcoBin Different

</h1>

<div class="difference">

<div class="diff-card">

<h1>

01

</h1>

<h2>

More Than Resale

</h2>

<p>

EcoBin is not simply another electronics marketplace.
Our platform is designed around sustainability-first commerce,
where every transaction contributes toward reducing waste.

</p>

</div>

<div class="diff-card">

<h1>

02

</h1>

<h2>

Long-Term Device Lifecycle

</h2>

<p>

Instead of promoting constant replacement,
EcoBin supports refurbishment, reuse and responsible circulation
of technology products.

</p>

</div>

<div class="diff-card">

<h1>

03

</h1>

<h2>

Future-Oriented Ecosystem

</h2>

<p>

EcoBin combines digital infrastructure, environmental awareness
and trusted commerce into a unified sustainability platform.

</p>

</div>

</div>

</div>

<!-- FUTURE -->

<div class="section">

<div class="future">

<div class="future-content">

<h1>

Building The Future Of Circular Technology

</h1>

<p>

The future of technology cannot depend on endless consumption.
EcoBin believes the next generation of digital platforms must
balance innovation with environmental accountability.

</p>

<p>

As the platform grows, EcoBin aims to expand sustainable
electronics access, encourage responsible consumption
and help shape the global transition toward circular commerce.

</p>

<p>

Our mission is not just to reduce waste —
but to redefine how society interacts with technology itself.

</p>

</div>

<img src="https://images.unsplash.com/photo-1520607162513-77705c0f0d4a?q=80&w=1800&auto=format&fit=crop">

</div>

</div>

<!-- CTA -->

<div class="cta">

<h1>

Join The Shift Toward Sustainable Technology

</h1>

<p>

Every reused device reduces environmental strain,
extends product value and contributes to a smarter future.
EcoBin invites individuals, sellers and organizations
to participate in building responsible digital commerce.

</p>

<a href="products.jsp"
class="btn">

Explore Marketplace

</a>

</div>

<!-- FOOTER -->

<div class="footer">

© 2026 EcoBin Marketplace |
Sustainable Technology Exchange

</div>

<script src="js/script.js"></script>

</body>

</html>