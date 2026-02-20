<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Admin</title>

<style>
body{
font-family:Arial,sans-serif;
background:#f4f6f9;
display:flex;
justify-content:center;
align-items:center;
height:100vh;
}

.container{
background:white;
padding:30px;
width:350px;
border-radius:10px;
box-shadow:0 5px 20px rgba(0,0,0,0.1);
text-align:center;
}

input{
width:100%;
padding:10px;
margin:10px 0;
border:1px solid #ccc;
border-radius:5px;
}

button{
width:100%;
padding:10px;
background:#1976d2;
color:white;
border:none;
border-radius:5px;
cursor:pointer;
}

button:hover{
background:#0d47a1;
}

.error{
color:red;
font-weight:bold;
margin-top:10px;
}

.home-btn{
display:inline-block;
margin-top:15px;
padding:10px 18px;
background:#2ecc71;
color:white;
text-decoration:none;
border-radius:6px;
font-weight:bold;
}

.home-btn:hover{
background:#27ae60;
}
</style>

</head>

<body>

<div class="container">

<h2>👨‍💼 Create Admin</h2>

<form method="post">
<input type="text" name="name" placeholder="Admin Name" required>
<input type="email" name="email" placeholder="Admin Email" required>
<input type="password" name="password" placeholder="Password" required>
<button type="submit">Create Admin</button>
</form>

<%
if("POST".equalsIgnoreCase(request.getMethod())){

String name=request.getParameter("name");
String email=request.getParameter("email");
String password=request.getParameter("password");

Connection con=null;
PreparedStatement ps=null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/studentmanagementsystem",
"root",
"ramya@1122"
);

ps=con.prepareStatement(
"INSERT INTO admin(name,email,password) VALUES(?,?,?)"
);

ps.setString(1,name);
ps.setString(2,email);
ps.setString(3,password);

int rows=ps.executeUpdate();

if(rows>0){
response.sendRedirect("home.jsp?msg=created");
return;
}else{
%>
<p class="error">Admin creation failed ⚠️</p>
<%
}

}catch(Exception e){
%>
<p class="error">Error: <%=e.getMessage()%></p>
<%
}finally{
if(ps!=null) try{ps.close();}catch(Exception e){}
if(con!=null) try{con.close();}catch(Exception e){}
}

}
%>

<!-- Manual Home Redirect Button -->
<a href="home.jsp" class="home-btn">🏠 Go to Home Page</a>

</div>

</body>
</html>
