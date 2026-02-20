<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Update Student</title>

<style>
body{
    font-family:Arial;
    background:#f4f6f9;
    text-align:center;
    padding-top:40px;
}
form{
    background:white;
    padding:25px;
    display:inline-block;
    border-radius:10px;
    box-shadow:0px 0px 10px rgba(0,0,0,0.1);
}
input{
    padding:10px;
    width:250px;
}
button{
    padding:10px 20px;
    background:#2ecc71;
    color:white;
    border:none;
    cursor:pointer;
}
.success{color:green;font-weight:bold;}
.warning{color:orange;font-weight:bold;}
.error{color:red;font-weight:bold;}
a{
    display:inline-block;
    margin-top:15px;
    text-decoration:none;
    background:#3498db;
    color:white;
    padding:10px 15px;
    border-radius:5px;
}
</style>

</head>
<body>

<h2>Update Student</h2>

<form method="post">
<input type="number" name="id" placeholder="Enter Student ID" required>
<br><br>
<input type="text" name="name" placeholder="Enter New Student Name" required>
<br><br>
<button type="submit">Update Student</button>
</form>

<hr>

<%
if("POST".equalsIgnoreCase(request.getMethod())){

    String idStr=request.getParameter("id");
    String name=request.getParameter("name");

    if(idStr==null || idStr.isEmpty() || name==null || name.isEmpty()){
%>
        <p class="error">All fields are required ⚠️</p>
<%
    }else{

        int id=Integer.parseInt(idStr);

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
                "UPDATE student SET name=? WHERE id=?"
            );

            ps.setString(1,name);
            ps.setInt(2,id);

            int rows=ps.executeUpdate();

            if(rows>0){
%>
                <p class="success">Student updated successfully ✅</p>
                <a href="home.jsp">Go to Home Page</a>
<%
            }else{
%>
                <p class="warning">No student found with that ID ⚠️</p>
                <a href="home.jsp">Go to Home Page</a>
<%
            }

        }catch(Exception e){
%>
            <p class="error">Error: <%=e.getMessage()%></p>
<%
        }finally{
            try{if(ps!=null) ps.close();}catch(Exception e){}
            try{if(con!=null) con.close();}catch(Exception e){}
        }
    }
}
%>

</body>
</html>
