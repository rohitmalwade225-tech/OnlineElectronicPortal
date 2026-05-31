<%@page import="com.pack1.AdminBean"%>
<%
AdminBean abean=(AdminBean)session.getAttribute("abean");
if(abean==null){response.sendRedirect("AdminLogin.html");return;}
%>

<!DOCTYPE html>
<html>
<head>
<style>
body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:#0f2027;
    color:white;
    font-family:'Poppins';
}

.card{
    padding:50px;
    border-radius:25px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(20px);
    text-align:center;
}

.btn{
    display:block;
    margin:15px;
    padding:12px;
    border-radius:10px;
    text-decoration:none;
    transition:0.3s;
}

.add{border:2px solid cyan;color:cyan;}
.view{border:2px solid magenta;color:magenta;}
.logout{border:2px solid red;color:red;}

.btn:hover{transform:scale(1.05);}
</style>
</head>

<body>

<div class="card">
<h2>Welcome <%=abean.getAfname()%> </h2>

<a href="AddProduct.html" class="btn add">➕ Add Product</a>
<a href="view1" class="btn view"> View Products</a>
<a href="Logout" class="btn logout"> Logout</a>
</div>

</body>
</html>