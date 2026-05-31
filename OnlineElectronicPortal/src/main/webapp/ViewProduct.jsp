<%@page import="java.util.*,com.pack1.*"%>

<%

AdminBean abean =
(AdminBean)session.getAttribute("abean");

CustomerBean cbean =
(CustomerBean)session.getAttribute("cbean");

if(abean == null && cbean == null){

    response.sendRedirect("index.html");
    return;
}

ArrayList<ProductBean> list =
(ArrayList<ProductBean>)
session.getAttribute("productList");

%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Product Management</title>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<style>

*{
    margin:0;
    padding:0;
    box-sizing:border-box;
    font-family:'Poppins',sans-serif;
}

body{

    min-height:100vh;

    background:
    radial-gradient(circle at top left,#00ffff22,#0000 30%),
    radial-gradient(circle at bottom right,#ff00ff22,#0000 30%),
    linear-gradient(135deg,#0f2027,#203a43,#2c5364);

    overflow-x:hidden;
    color:white;
}

/* CONTAINER */

.container{

    width:92%;
    margin:40px auto;

    padding:35px;

    border-radius:30px;

    background:rgba(255,255,255,0.08);

    backdrop-filter:blur(20px);

    box-shadow:0 0 40px rgba(0,255,255,0.2);
}

/* TITLE */

.title{
    text-align:center;
    margin-bottom:40px;
}

.main-title{

    font-size:58px;
    font-weight:700;
    letter-spacing:3px;

    background:linear-gradient(
    90deg,
    #00f5ff,
    #00ff99,
    #ff00ff,
    #ffcc00,
    #00f5ff
    );

    background-size:400% 400%;

    -webkit-background-clip:text;
    -webkit-text-fill-color:transparent;

    animation:glowText 6s ease infinite;
}

.sub-title{

    margin-top:10px;
    color:#cccccc;
    font-size:18px;
}

/* ANIMATION */

@keyframes glowText{

    0%{
        background-position:0% 50%;
    }

    50%{
        background-position:100% 50%;
    }

    100%{
        background-position:0% 50%;
    }
}

/* TABLE */

table{

    width:100%;
    border-collapse:collapse;
    overflow:hidden;
    border-radius:20px;
}

/* HEADER */

thead{

    background:rgba(0,0,0,0.8);
}

th{

    padding:18px;

    color:#00ffff;

    text-transform:uppercase;

    font-size:14px;

    letter-spacing:1px;
}

/* ROWS */

tbody tr{

    background:rgba(255,255,255,0.05);

    transition:0.4s;
}

tbody tr:hover{

    background:rgba(0,255,255,0.1);

    transform:scale(1.01);
}

/* CELLS */

td{

    padding:16px;

    text-align:center;

    font-size:15px;
}

/* BUTTONS */

.btn{

    padding:8px 16px;

    border:none;

    border-radius:20px;

    text-decoration:none;

    font-size:13px;

    font-weight:600;

    transition:0.4s;
}

/* EDIT */

.edit-btn{

    background:linear-gradient(
    90deg,
    #00ffcc,
    #00ccff
    );

    color:black;
}

.edit-btn:hover{

    box-shadow:0 0 15px cyan;
}

/* DELETE */

.delete-btn{

    background:linear-gradient(
    90deg,
    #ff416c,
    #ff4b2b
    );

    color:white;
}

.delete-btn:hover{

    box-shadow:0 0 15px red;
}

/* EMPTY */

.empty{

    padding:25px;

    color:#cccccc;

    font-size:18px;
}

/* HOME BUTTON */

.home-btn{

    display:inline-block;

    margin-top:30px;

    padding:14px 30px;

    border-radius:15px;

    text-decoration:none;

    background:linear-gradient(
    90deg,
    #00ffff,
    #ff00ff
    );

    color:black;

    font-weight:600;

    transition:0.4s;
}

.home-btn:hover{

    transform:scale(1.05);

    box-shadow:0 0 20px white;
}

.center{
    text-align:center;
}

</style>
</head>

<body>

<div class="container">

    <div class="title">

        <h1 class="main-title">
            ⚡ PRODUCT MANAGEMENT ⚡
        </h1>

        <p class="sub-title">
            Smart Inventory Control System
        </p>

    </div>

    <table>

        <thead>

            <tr>

                <th>Code</th>
                <th>Name</th>
                <th>Company</th>
                <th>Price</th>
                <th>Quantity</th>

                <%
                if(abean != null){
                %>

                <th>Action</th>

                <%
                }
                %>

            </tr>

        </thead>

        <tbody>

        <%

        if(list != null && !list.isEmpty()){

            for(ProductBean pb : list){

        %>

            <tr>

                <td><%=pb.getPcode()%></td>

                <td><%=pb.getPname()%></td>

                <td><%=pb.getPcompany()%></td>

                <td><%=pb.getPprice()%></td>

                <td><%=pb.getPqty()%></td>

                <%

                if(abean != null){

                %>

                <td>

                    <a href="edit?pcode=<%=pb.getPcode()%>"
                       class="btn edit-btn">

                       Edit

                    </a>

                    <a href="delete?pcode=<%=pb.getPcode()%>"
                       class="btn delete-btn"
                       onclick="return confirm('Delete this product?');">

                       Delete

                    </a>

                </td>

                <%
                }
                %>

            </tr>

        <%
            }
        }
        else{
        %>

            <tr>

                <td colspan="6" class="empty">

                    🚫 No Products Available

                </td>

            </tr>

        <%
        }
        %>

        </tbody>

    </table>

    <div class="center">

    <%

    if(abean != null){

    %>

        <a href="AdminHome.jsp" class="home-btn">
            🏠 Admin Home
        </a>

    <%
    }
    else{
    %>

        <a href="CustomerHome.jsp" class="home-btn">
            🏠 Customer Home
        </a>

    <%
    }
    %>

    </div>

</div>

</body>
</html>