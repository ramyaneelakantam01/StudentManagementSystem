<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Delete Student</title>

<style>
body{
    font-family: Arial;
    background:#f5f7fa;
    text-align:center;
    padding-top:40px;
}
form{
    background:white;
    padding:20px;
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
    background:#e74c3c;
    color:white;
    border:none;
    cursor:pointer;
}
.success{color:green;font-weight:bold;}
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

<h2>Delete Student</h2>

<form method="post">
<input type="number" name="id" placeholder="Enter Student ID" required>
<br><br>
<button type="submit">Delete Student</button>
</form>

<hr>

<%
if("POST".equalsIgnoreCase(request.getMethod())){

    String idStr=request.getParameter("id");

    if(idStr==null || idStr.isEmpty()){
%>
        <p class="error">Please enter Student ID ⚠️</p>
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
            "ramya@1122");

            ps=con.prepareStatement("delete from student where id=?");
            ps.setInt(1,id);

            int rows=ps.executeUpdate();

            if(rows>0){
%>
                <p class="success">Student deleted successfully ✅</p>
                <a href="home.jsp">Go to Home Page</a>
<%
            }else{
%>
                <p class="error">Student ID not found ❌</p>
                <a href="home.jsp">Go to Home Page</a>
<%
            }

        }catch(Exception e){
%>
            <p class="error">Error: <%= e.getMessage() %></p>
<%
        }finally{
            try{ if(ps!=null) ps.close(); }catch(Exception e){}
            try{ if(con!=null) con.close(); }catch(Exception e){}
        }
    }
}
%>

</body>
</html>
