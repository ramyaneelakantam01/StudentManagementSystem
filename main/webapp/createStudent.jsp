<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Student</title>

<style>
body{
    font-family: Arial, sans-serif;
    background:#f4f6f9;
    display:flex;
    justify-content:center;
    align-items:center;
    height:100vh;
}

.container{
    background:white;
    padding:30px;
    border-radius:10px;
    box-shadow:0 0 15px rgba(0,0,0,0.1);
    width:350px;
    text-align:center;
}

h2{
    margin-bottom:20px;
}

input{
    width:100%;
    padding:10px;
    margin:8px 0;
    border-radius:5px;
    border:1px solid #ccc;
}

button{
    width:100%;
    padding:10px;
    background:#007bff;
    color:white;
    border:none;
    border-radius:5px;
    cursor:pointer;
    font-size:16px;
}

button:hover{
    background:#0056b3;
}

.success{
    color:green;
    margin-top:15px;
    font-weight:bold;
}

.error{
    color:red;
    margin-top:15px;
    font-weight:bold;
}

.home-btn{
    display:inline-block;
    margin-top:15px;
    padding:10px 15px;
    background:#28a745;
    color:white;
    text-decoration:none;
    border-radius:5px;
}

.home-btn:hover{
    background:#1e7e34;
}
</style>

</head>
<body>

<div class="container">

<h2>Create Student</h2>

<form method="post">
    <input type="number" name="id" placeholder="Enter Student ID" required>
    <input type="text" name="name" placeholder="Enter Student Name" required>
    <input type="email" name="email" placeholder="Enter Student Email" required>
    <input type="number" name="age" placeholder="Enter Age" required>
    <button type="submit">Create Student</button>
</form>

<hr>

<%
boolean success=false;

if ("POST".equalsIgnoreCase(request.getMethod())) {

    String idStr = request.getParameter("id");
    String ageStr = request.getParameter("age");
    String name = request.getParameter("name");
    String email = request.getParameter("email");

    if(idStr==null || ageStr==null || name==null || email==null ||
       idStr.isEmpty() || ageStr.isEmpty() || name.isEmpty() || email.isEmpty()){
%>
<p class="error">All fields are required ⚠️</p>
<%
    } else {

        int id = Integer.parseInt(idStr);
        int age = Integer.parseInt(ageStr);

        Connection con = null;
        PreparedStatement ps = null;

        try {

            Class.forName("com.mysql.cj.jdbc.Driver");

            con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/studentmanagementsystem",
                "root",
                "ramya@1122"
            );

            String sql = "INSERT INTO student(id,name,email,age) VALUES (?,?,?,?)";

            ps = con.prepareStatement(sql);

            ps.setInt(1,id);
            ps.setString(2,name);
            ps.setString(3,email);
            ps.setInt(4,age);

            int rows = ps.executeUpdate();

            if(rows>0){
                success=true;
%>
<p class="success">Student created successfully ✅</p>
<%
            } else {
%>
<p class="error">Student creation failed ❌</p>
<%
            }

        } catch(Exception e){
%>
<p class="error">Error: <%= e.getMessage() %></p>
<%
        } finally {
            if(ps!=null) try{ps.close();}catch(Exception e){}
            if(con!=null) try{con.close();}catch(Exception e){}
        }
    }
}

if(success){
%>
<a href="home.jsp" class="home-btn">Go To Home Page</a>
<%
}
%>

</div>

</body>
</html>
