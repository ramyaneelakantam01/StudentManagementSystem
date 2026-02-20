<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Student Management System</title>

<style>
body{
font-family:Arial,sans-serif;
background:#f4f6f8;
padding:20px;
}

h1{
text-align:center;
}

.container{
display:grid;
grid-template-columns:repeat(auto-fit,minmax(300px,1fr));
gap:20px;
}

.card{
background:white;
padding:20px;
border-radius:8px;
box-shadow:0 5px 15px rgba(0,0,0,0.1);
text-align:center;
}

.card a{
text-decoration:none;
}

.card button{
width:100%;
padding:10px;
background:#1976d2;
color:white;
border:none;
cursor:pointer;
border-radius:5px;
}

.card button:hover{
background:#0d47a1;
}
</style>

</head>

<body>

<h1>🏫 Student Management System</h1>

<div class="container">

<!-- Create Admin -->
<div class="card">
<a href="createAdmin.jsp">
<button>Create Admin</button>
</a>
</div>

<!-- Create Student -->
<div class="card">
<a href="createStudent.jsp">
<button>Create Student</button>
</a>
</div>

 <!-- 3. Display All Students -->
    <div class="card">
       
        <form action="getAllStudents.jsp" method="get">
            <button>View Students</button>
        </form>
    </div>

<!-- Search Student -->
<div class="card">
<a href="getStudentById.jsp">
<button>Search Student</button>
</a>
</div>

<!-- Delete Student -->
<div class="card">
<a href="deleteStudent.jsp">
<button>Delete Student</button>
</a>
</div>

<!-- Update Student -->
<div class="card">
<a href="editStudent.jsp">
<button>Update Student</button>
</a>
</div>
</div>
</body>
</html>
   

   