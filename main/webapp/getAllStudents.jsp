<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students</title>

<style>

body{
font-family:Arial, sans-serif;
background:#f4f6f9;
padding:40px;
display:flex;
flex-direction:column;
align-items:center;
}

h2{
margin-bottom:20px;
}

.table-container{
background:white;
padding:25px;
border-radius:10px;
box-shadow:0 5px 20px rgba(0,0,0,0.1);
width:80%;
text-align:center;
}

table{
width:100%;
border-collapse:collapse;
margin-top:15px;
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

tr:hover{
background:#f1f1f1;
}

.error{
color:red;
font-weight:bold;
margin-top:15px;
}

.home-btn{
display:inline-block;
margin-top:20px;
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

<h2>📋 Student List</h2>

<div class="table-container">

<%
Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/studentmanagementsystem",
"root",
"ramya@1122"
);

ps=con.prepareStatement("SELECT * FROM student");
rs=ps.executeQuery();
%>

<table>

<tr>
<th>ID</th>
<th>Name</th>
<th>Email</th>
<th>Age</th>
</tr>

<%
boolean found=false;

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
<p class="error">⚠️ No students found</p>
<%
}

}catch(Exception e){
%>
<p class="error">Error: <%=e.getMessage()%></p>
<%
}finally{
if(rs!=null) try{rs.close();}catch(Exception e){}
if(ps!=null) try{ps.close();}catch(Exception e){}
if(con!=null) try{con.close();}catch(Exception e){}
}
%>

<!-- Home Page Redirect Anchor -->
<a href="home.jsp" class="home-btn">🏠 Go to Home Page</a>

</div>

</body>
</html>
