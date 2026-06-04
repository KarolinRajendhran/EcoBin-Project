<%@ page import="java.sql.*" %>

<%

try{

Class.forName(
"com.mysql.cj.jdbc.Driver"
);

Connection con =
DriverManager.getConnection(
"jdbc:mysql://localhost:3306/ecobin",
"root",
""
);

out.println(
"<h1>DATABASE CONNECTED SUCCESSFULLY</h1>"
);

}catch(Exception e){

e.printStackTrace();

out.println(
"<h2>"+e+"</h2>"
);

}

%>