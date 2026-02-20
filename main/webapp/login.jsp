<%@ page import="java.sql.*" %>

<%
String email=request.getParameter("email");
String password=request.getParameter("password");

boolean valid=false;

Connection con=null;
PreparedStatement ps=null;
ResultSet rs=null;

try{

Class.forName("com.mysql.cj.jdbc.Driver");

con=DriverManager.getConnection(
"jdbc:mysql://localhost:3306/studentmanagementsystem",
"root",
"ramya@1122");

ps=con.prepareStatement(
"select * from admin where email=? and password=?");

ps.setString(1,email);
ps.setString(2,password);

rs=ps.executeQuery();

if(rs.next()){
valid=true;
session.setAttribute("admin",email);
}

}catch(Exception e){
out.println(e);
}

if(valid){
response.sendRedirect("home.jsp");
}else{
response.sendRedirect("index.jsp?error=1");
}
%>
