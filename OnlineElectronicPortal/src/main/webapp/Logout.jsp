<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Logout</title>

<style>
*{margin:0;padding:0;box-sizing:border-box;font-family:'Poppins';}

body{
    height:100vh;
    display:flex;
    justify-content:center;
    align-items:center;
    background:linear-gradient(135deg,#141e30,#243b55,#0f2027);
    color:white;
}

/* Card */
.card{
    width:400px;
    padding:40px;
    border-radius:25px;
    background:rgba(255,255,255,0.08);
    backdrop-filter:blur(20px);
    text-align:center;
    box-shadow:0 0 40px rgba(255,0,0,0.4);
}

.icon{
    font-size:60px;
    margin-bottom:15px;
}

.msg{
    margin:15px 0;
    color:#ff4d4d;
    font-size:18px;
}

.btn{
    display:inline-block;
    padding:12px 25px;
    border:2px solid cyan;
    border-radius:10px;
    text-decoration:none;
    color:cyan;
    transition:0.3s;
}

.btn:hover{
    background:cyan;
    color:black;
    box-shadow:0 0 15px cyan;
}
</style>

</head>

<body>

<div class="card">

<div class="icon">👋</div>

<h2>Logged Out Successfully</h2>

<div class="msg">
Your session has ended securely.
</div>

<a href="index.html" class="btn">🏠 Go Home</a>

</div>

<script>
// Auto redirect
setTimeout(()=>{
    window.location.href="index.html";
},3000);
</script>

</body>
</html>