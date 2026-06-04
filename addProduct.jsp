<!DOCTYPE html>
<html>

<head>

<title>

Add Product

</title>

<style>

body{
background:#0f172a;
font-family:Arial;
color:white;
}

.container{
width:90%;
max-width:800px;
margin:40px auto;
background:#111827;
padding:40px;
border-radius:20px;
}

input,
textarea,
select{
width:100%;
padding:16px;
margin-bottom:20px;
border:none;
border-radius:12px;
background:#1f2937;
color:white;
}

button{
width:100%;
padding:16px;
background:#22c55e;
border:none;
border-radius:12px;
color:white;
font-size:18px;
font-weight:bold;
cursor:pointer;
}

</style>

</head>

<body>

<div class="container">

<h1>

Add Product

</h1>

<br>

<form action="../addProduct"
method="post">

<input type="text"
name="name"
placeholder="Product Name"
required>

<select name="category">

<option>Laptop</option>
<option>Mobile</option>
<option>Accessories</option>

</select>

<input type="text"
name="price"
placeholder="Price">

<input type="text"
name="processor"
placeholder="Processor">

<input type="text"
name="ram"
placeholder="RAM">

<input type="text"
name="storage"
placeholder="Storage">

<select name="condition">

<option>Excellent</option>
<option>Very Good</option>
<option>Good</option>

</select>

<textarea
name="description"
placeholder="Description"></textarea>

<input type="text"
name="image"
placeholder="Image URL">

<button type="submit">

Add Product

</button>

</form>

</div>

</body>

</html>