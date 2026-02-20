<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Login</title>

<style>
body{
font-family:Arial;
background:linear-gradient(120deg,#2980b9,#6dd5fa);
height:100vh;
display:flex;
justify-content:center;
align-items:center;
}

.login-box{
background:#fff;
padding:30px;
width:320px;
border-radius:8px;
box-shadow:0 10px 25px rgba(0,0,0,0.2);
}

.login-box input{
width:100%;
padding:10px;
margin:10px 0;
border:1px solid #ccc;
border-radius:5px;
}

.login-box button{
width:100%;
padding:10px;
background:#2980b9;
color:white;
border:none;
border-radius:5px;
}

.error{
color:red;
text-align:center;
}
</style>

</head>

<body>

<div class="login-box">

<h2>Admin Login</h2>

<form action="login.jsp" method="post">
<input type="email" name="email" placeholder="Admin Email" required>
<input type="password" name="password" placeholder="Password" required>
<button type="submit">Login</button>
</form>

<%
String error=request.getParameter("error");
if(error!=null){
%>
<div class="error">Invalid email or password</div>
<%
}
%>

</div>

</body>
</html>
