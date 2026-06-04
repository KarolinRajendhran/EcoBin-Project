<!DOCTYPE html>
<html>

<head>

<title>

Register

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
min-height:100vh;
display:flex;
justify-content:center;
align-items:center;
background:
linear-gradient(
135deg,
#0f172a,
#1e293b,
#22c55e
);
overflow-x:hidden;
overflow-y:auto;
position:relative;
padding:40px 0;
}

/* BACKGROUND BLOBS */

.blob{
position:absolute;
border-radius:50%;
filter:blur(90px);
opacity:0.4;
animation:float 10s infinite ease-in-out;
}

.blob1{
width:300px;
height:300px;
background:#22c55e;
top:-80px;
left:-60px;
}

.blob2{
width:350px;
height:350px;
background:#3b82f6;
bottom:-100px;
right:-80px;
animation-delay:2s;
}

@keyframes float{

0%{
transform:translateY(0px);
}

50%{
transform:translateY(-30px);
}

100%{
transform:translateY(0px);
}

}

/* REGISTER CARD */

.register-container{
position:relative;
z-index:2;
width:450px;
background:rgba(255,255,255,0.08);
backdrop-filter:blur(16px);
padding:40px;
border-radius:30px;
border:1px solid rgba(255,255,255,0.1);
box-shadow:0 20px 60px rgba(0,0,0,0.35);
margin:20px;
}

.logo{
font-size:40px;
font-weight:800;
text-align:center;
margin-bottom:10px;
color:white;
}

.subtitle{
text-align:center;
font-size:14px;
color:#d1d5db;
margin-bottom:35px;
}

/* INPUT */

.input-box{
margin-bottom:22px;
}

.input-box label{
display:block;
margin-bottom:10px;
font-size:14px;
font-weight:500;
color:#e2e8f0;
}

.input-box input,
.input-box select{
width:100%;
padding:16px;
border:none;
outline:none;
border-radius:16px;
background:rgba(255,255,255,0.08);
color:white;
font-size:14px;
}

.input-box input::placeholder{
color:#cbd5e1;
}

.input-box select{
color:white;
}

.input-box option{
color:black;
}

/* BUTTON */

.register-btn{
width:100%;
padding:18px;
border:none;
border-radius:18px;
background:#22c55e;
color:white;
font-size:16px;
font-weight:600;
cursor:pointer;
transition:0.3s;
margin-top:10px;
}

.register-btn:hover{
background:#16a34a;
transform:translateY(-2px);
}

/* LOGIN */

.login-text{
text-align:center;
margin-top:24px;
font-size:14px;
color:#d1d5db;
}

.login-text a{
color:#22c55e;
text-decoration:none;
font-weight:600;
}

.login-text a:hover{
text-decoration:underline;
}

@media(max-width:500px){

.register-container{
width:92%;
padding:30px;
}

}

</style>

</head>

<body>

<!-- BLOBS -->

<div class="blob blob1"></div>

<div class="blob blob2"></div>

<!-- REGISTER -->

<div class="register-container">

<div class="logo">

EcoBin

</div>

<div class="subtitle">

Create your EcoBin account

</div>

<form action="register"
method="post">

<!-- NAME -->

<div class="input-box">

<label>

Full Name

</label>

<input type="text"
name="name"
placeholder="Enter your full name"
required>

</div>

<!-- EMAIL -->

<div class="input-box">

<label>

Email Address

</label>

<input type="email"
name="email"
placeholder="Enter your email"
required>

</div>

<!-- PASSWORD -->

<div class="input-box">

<label>

Password

</label>

<input type="password"
name="password"
placeholder="Create password"
required>

</div>

<!-- ROLE -->

<div class="input-box">

<label>

Select Role

</label>

<select name="role"
required>

<option value="buyer">

Buyer

</option>

<option value="seller">

Seller

</option>

<option value="admin">

Admin

</option>

</select>

</div>

<!-- BUTTON -->

<button type="submit"
class="register-btn">

Create Account

</button>

</form>

<div class="login-text">

Already have an account?

<a href="login.jsp">

Login

</a>

</div>

</div>

</body>

</html>