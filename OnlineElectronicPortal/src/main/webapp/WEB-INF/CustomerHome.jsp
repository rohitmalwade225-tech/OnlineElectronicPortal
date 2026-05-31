<%@page import="com.pack1.CustomerBean"%>

<%
CustomerBean cbean =
(CustomerBean)session.getAttribute("cbean");

if(cbean == null){
response.sendRedirect("CustomerLogin.html");
return;
}
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Customer Home</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

<style>

*{
margin:0;
padding:0;
box-sizing:border-box;
font-family:'Poppins',sans-serif;
}

body{
height:100vh;
display:flex;
justify-content:center;
align-items:center;
</html>