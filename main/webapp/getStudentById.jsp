<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Search Student</title>

<style>

body{
font-family:Arial, sans-serif;
background:#f4f6f9;
display:flex;
flex-direction:column;
align-items:center;
padding:40px;
}

.container{
background:white;
padding:30px;
border-radius:10px;
box-shadow:0 5px 20px rgba(0,0,0,0.1);
width:400px;
text-align:center;
}

h2{
margin-bottom:20px;
}

input[type="number"]{
width:100%;
padding:10px;
margin:10px 0;
border:1px solid #ccc;
border-radius:5px;
}

input[type="submit"]{
width:100%;
padding:10px;
background:#1976d2;
color:white;
border:none;
border-radius:5px;
cursor:pointer;
}

input[type="submit"]:hover{
background:#0d47a1;
}

table{
margin-top:20px;
border-collapse:collapse;
width:80%;
background:white;
box-shadow:0 4px 15px rgba(0,0,0,0.1);
}

th,td{
padding:12px;
text-align:center;
border-bottom:1px solid #ddd;
}

th{
background:#1976d2;
color:white;
}

.error{
color:red;
margin-top:15px;
font-weight:bold;
}

.home-btn{
display:inline-block;
margin-top:25px;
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
<h2>🔍 Search Student</h2>

<form method="post">
<input type="number" name="id" placeholder="Enter Student ID" required>
<input type="submit" value="Search Student">
</form>
</div>

<%
if("POST".equalsIgnoreCase(request.getMethod())){

try{

int id=Integer.parseInt(request.getParameter("id"));

Class.forName("com.mysql.cj.jdbc.Driver");

Connection con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/studentmanagementsystem",
"root",
"ramya@1122"
);

PreparedStatement ps=con.prepareStatement(
"SELECT * FROM student WHERE id=?"
);

ps.setInt(1,id);

ResultSet rs=ps.executeQuery();

boolean found=false;
%>

<table>
<tr>
<th>Id</th>
<th>Name</th>
<th>Email</th>
<th>Age</th>
</tr>

<%
while(rs.next()){
found=true;
%>

<tr>
<td><%=rs.getInt(1)%></td>
<td><%=rs.getString(2)%></td>
<td><%=rs.getString(3)%></td>
<td><%=rs.getInt(4)%></td>
</tr>

<%
}
%>

</table>

<%
if(!found){
%>
<p class="error">⚠️ No student found</p>
<%
}

rs.close();
ps.close();
con.close();

}catch(Exception e){
%>
<p class="error">Error: <%=e.getMessage()%></p>
<%
}
}
%>

<!-- Home Redirect Anchor -->
<a href="home.jsp" class="home-btn">🏠 Go to Home Page</a>

</body>
</html>
