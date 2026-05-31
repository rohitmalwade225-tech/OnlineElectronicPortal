<%@page import="com.pack1.AdminBean"%>

<%
AdminBean abean = (AdminBean) session.getAttribute("abean");

if (abean == null) {
    response.sendRedirect("AdminLogin.html");
    return;
}

String msg = (String) request.getAttribute("msg");

boolean success =
        msg != null &&
        msg.toLowerCase().contains("success");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Status</title>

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
    background:linear-gradient(135deg,#0f2027,#203a43,#2c5364);
    overflow:hidden;
    color:white;
}

/* GLOW EFFECT */
body::before,
body::after{
    content:"";
    position:absolute;
    width:320px;
    height:320px;
    border-radius:50%;
    filter:blur(120px);
    animation:move 10s infinite alternate;
}

body::before{
    background:#00ffff;
    top:5%;
    left:5%;
}

body::after{
    background:#ff00ff;
    bottom:5%;
    right:5%;
}

@keyframes move{
    from{
        transform:translate(0,0);
    }
    to{
        transform:translate(80px,60px);
    }
}

/* CARD */
.card{
    width:450px;
    padding:40px;
    border-radius:30px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(25px);
    text-align:center;
    box-shadow:0 0 60px rgba(0,255,255,0.3);
    animation:fadeIn 1s ease;
    z-index:10;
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

/* ICON */
.icon{
    font-size:75px;
    animation:bounce 0.8s;
}

@keyframes bounce{
    0%{
        transform:scale(0);
    }
    60%{
        transform:scale(1.3);
    }
    100%{
        transform:scale(1);
    }
}

/* MESSAGE */
.msg{
    margin:20px 0;
    padding:18px;
    border-radius:15px;
    font-size:18px;
    background:rgba(255,255,255,0.1);
    color:<%= success ? "#00ffcc" : "#ff4d4d" %>;
}

/* BUTTONS */
.btn{
    display:block;
    margin:15px 0;
    padding:14px;
    border-radius:14px;
    text-decoration:none;
    font-weight:600;
    transition:0.4s;
    font-size:16px;
}

/* ADD */
.add{
    border:2px solid #00ffff;
    color:#00ffff;
}

/* VIEW */
.view{
    border:2px solid #00ff99;
    color:#00ff99;
}

/* HOME */
.home{
    border:2px solid #ff00ff;
    color:#ff00ff;
}

/* HOVER */
.btn:hover{
    transform:scale(1.06);
    box-shadow:0 0 20px white;
}

/* FOOTER */
.footer{
    margin-top:15px;
    font-size:12px;
    color:#ccc;
}

/* CONFETTI */
.confetti{
    position:absolute;
    width:10px;
    height:10px;
    background:red;
    top:0;
    animation:fall linear infinite;
}

@keyframes fall{
    to{
        transform:translateY(100vh) rotate(360deg);
        opacity:0;
    }
}

</style>

</head>

<body>

<div class="card">

    <div class="icon">
        <%= success ? "🎉" : "❌" %>
    </div>

    <h2>Hello <%= abean.getAfname() %> </h2>

    <div class="msg">
        <%= msg %>
    </div>

    <a href="AddProduct.html" class="btn add">
         Add More Product
    </a>

    <a href="view1" class="btn view">
         View Products
    </a>

    <a href="AdminHome.jsp" class="btn home">
         Home
    </a>

    <div class="footer">
        Product Management System
    </div>

</div>

<script>

/* CONFETTI EFFECT */
if(<%= success %>){

    for(let i=0;i<70;i++){

        let c=document.createElement("div");

        c.classList.add("confetti");

        c.style.left=Math.random()*100+"vw";

        c.style.background=
        `hsl(${Math.random()*360},100%,50%)`;

        c.style.animationDuration=
        (3+Math.random()*3)+"s";

        document.body.appendChild(c);
    }

    /* SUCCESS SOUND */
    let audio =
    new Audio(
    "https://www.soundjay.com/buttons/sounds/button-3.mp3"
    );

    audio.play();
}

</script>

</body>
</html>