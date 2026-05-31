<%
String msg=(String)request.getAttribute("msg");
%>

<!DOCTYPE html>
<html>
<body style="background:black;color:white;text-align:center;">

<h2><%=msg%></h2>

<a href="view1">View</a> |
<a href="AdminHome.jsp">Home</a>

</body>
</html>