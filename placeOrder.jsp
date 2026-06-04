<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="com.ecobin.utils.DBConnection" %>

<%

try{

Connection con =
DBConnection.getConnection();

/* GET BUYER DATA */

String fullname =
request.getParameter("fullname");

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

String total =
request.getParameter("total");

String paymentMethod =
request.getParameter("payment_method");

/* GET PRODUCTS */

String[] selectedProducts =
request.getParameterValues(
"selectedProduct"
);

/* INSERT ORDERS */

if(selectedProducts != null){

for(String productId : selectedProducts){

/* GET PRODUCT DETAILS */

PreparedStatement productPs =
con.prepareStatement(

"SELECT * FROM products WHERE id=?"

);

productPs.setString(1, productId);

ResultSet productRs =
productPs.executeQuery();

int sellerId = 0;

if(productRs.next()){

sellerId =
productRs.getInt(
"seller_id"
);

}

/* INSERT ORDER */

PreparedStatement orderPs =
con.prepareStatement(

"INSERT INTO orders(" +
"product_id," +
"seller_id," +
"fullname," +
"email," +
"phone," +
"address," +
"city," +
"pincode," +
"payment_method," +
"payment_status," +
"order_status," +
"total_amount" +
") VALUES(?,?,?,?,?,?,?,?,?,?,?,?)"

);

orderPs.setString(
1,
productId
);

orderPs.setInt(
2,
sellerId
);

orderPs.setString(
3,
fullname
);

orderPs.setString(
4,
email
);

orderPs.setString(
5,
phone
);

orderPs.setString(
6,
address
);

orderPs.setString(
7,
city
);

orderPs.setString(
8,
pincode
);

orderPs.setString(
9,
paymentMethod
);

orderPs.setString(
10,
"Paid"
);

orderPs.setString(
11,
"Order Placed"
);

orderPs.setString(
12,
total
);

orderPs.executeUpdate();

}

/* CLEAR WISHLIST */

session.removeAttribute(
"wishlist"
);

/* REDIRECT */

response.sendRedirect(
"orderPlaced.jsp"
);

}else{

out.println(
"No Products Selected"
);

}

}catch(Exception e){

out.println(e);

}

%>