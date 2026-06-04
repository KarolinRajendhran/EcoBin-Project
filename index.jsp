<%

String email =
(String)session.getAttribute(
"email"
);

/* CHECK LOGIN */

if(email == null){

response.sendRedirect(
"login.jsp"
);

}else{

response.sendRedirect(
"products.jsp"
);

}

%>