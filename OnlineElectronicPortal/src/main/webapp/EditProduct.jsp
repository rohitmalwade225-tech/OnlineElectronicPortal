<%@page import="com.pack1.*"%>

<%
ProductBean pb=(ProductBean)request.getAttribute("p_bean");
%>

<!DOCTYPE html>
<html>
<head>
<title>Edit Product</title>

<!-- Google Font -->
<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">

<!-- Bootstrap -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #141e30, #243b55);
    height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
}

.card-box {
    background: rgba(255,255,255,0.1);
    padding: 40px;
    border-radius: 15px;
    width: 350px;
    backdrop-filter: blur(10px);
    box-shadow: 0 0 25px rgba(0,0,0,0.5);
    color: white;
}

h2 {
    text-align: center;
    margin-bottom: 25px;
    font-weight: 600;
}

.form-control {
    border-radius: 25px;
    padding: 10px 15px;
    border: none;
}

.form-control:focus {
    box-shadow: 0 0 8px #00c6ff;
}

.btn-update {
    width: 100%;
    border-radius: 25px;
    padding: 10px;
    background: linear-gradient(90deg, #00c6ff, #0072ff);
    border: none;
    color: white;
    font-weight: 500;
    transition: 0.3s;
}

.btn-update:hover {
    background: linear-gradient(90deg, #0072ff, #00c6ff);
}
</style>

</head>

<body>

<div class="card-box">

    <h2>Edit Product</h2>

    <form action="update" method="post">

        <div class="mb-3">
            <label>Price</label>
            <input type="text" name="pprice" class="form-control"
                   value="<%=pb.getPprice()%>" required>
        </div>

        <div class="mb-3">
            <label>Quantity</label>
            <input type="text" name="pqty" class="form-control"
                   value="<%=pb.getPqty()%>" required>
        </div>

        <input type="hidden" name="pcode" value="<%=pb.getPcode()%>">

        <button type="submit" class="btn btn-update">Update Product</button>

    </form>

</div>

</body>
</html>