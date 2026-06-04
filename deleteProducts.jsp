<%

String id =
request.getParameter("id");

response.sendRedirect(
"../deleteProduct?id="+id
);

%>