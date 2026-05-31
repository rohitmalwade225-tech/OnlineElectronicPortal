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
    background:
    radial-gradient(circle at top left,#00ffff22,#0000 30%),
    radial-gradient(circle at bottom right,#00ff9922,#0000 30%),
    linear-gradient(135deg,#0f2027,#203a43,#2c5364);

    overflow:hidden;
    color:white;
}

/* CARD */

.card{

    width:500px;
    padding:50px;
    border-radius:30px;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(20px);

    text-align:center;

    box-shadow:0 0 50px rgba(0,255,255,0.3);

    animation:fadeIn 1s ease;
}

@keyframes fadeIn{

    from{
        opacity:0;
        transform:translateY(40px);
    }

    to{
        opacity:1;
        transform:translateY(0);
    }
}

/* TITLE */

.title{

    font-size:42px;
    margin-bottom:15px;

    background:linear-gradient(
    90deg,
    #00ffff,
    #00ff99,
    #ff00ff
    );

    -webkit-background-clip:text;
    -webkit-text-fill-color:transparent;
}

/* SUB */

.sub{

    color:#cccccc;
    margin-bottom:35px;
    font-size:16px;
}

/* BUTTONS */

.btn{

    display:block;

    margin:18px 0;

    padding:15px;

    border-radius:15px;

    text-decoration:none;

    font-size:18px;

    font-weight:600;

    transition:0.4s;

    color:white;
}

/* VIEW */

.view{

    background:linear-gradient(
    90deg,
    #00c6ff,
    #0072ff
    );
}

/* LOGOUT */

.logout{

    background:linear-gradient(
    90deg,
    #ff416c,
    #ff4b2b
    );
}

/* HOVER */

.btn:hover{

    transform:scale(1.05);

    box-shadow:0 0 20px white;
}

</style>
</head>

<body>

<div class="card">

    <h1 class="title">
        👤 CUSTOMER PANEL
    </h1>

    <p class="sub">
        Welcome
        <%=cbean.getCfname()%>
    </p>

    <a href="view1" class="btn view">
        📦 View Products
    </a>

    <a href="Logout" class="btn logout">
        🚪 Logout
    </a>

</div>

</body>
</html>