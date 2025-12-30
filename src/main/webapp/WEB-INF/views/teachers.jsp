<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Teacher Management</title>

<style>
/* ===== GLOBAL RESET ===== */
*{
    box-sizing: border-box;
}

/* ===== BODY ===== */
body{
    margin:0;
    min-height:100vh;
    background: linear-gradient(135deg,#141e30,#243b55);
    font-family: 'Segoe UI', Tahoma, sans-serif;
    display:flex;
    justify-content:center;
    align-items:center;
}

/* ===== GLASS CARD ===== */
.container{
    width:600px;
    background: rgba(255,255,255,0.95);
    backdrop-filter: blur(10px);
    padding:35px;
    border-radius:20px;
    box-shadow:0 40px 80px rgba(0,0,0,0.45);
    animation: slideUp 0.8s ease;
}

@keyframes slideUp{
    from{ opacity:0; transform:translateY(50px); }
    to{ opacity:1; transform:translateY(0); }
}

/* ===== HEADING ===== */
h2{
    text-align:center;
    margin-bottom:25px;
    color:#243b55;
    letter-spacing:1px;
}

/* ===== FORM ===== */
label{
    font-weight:600;
    color:#444;
}

input{
    width:100%;
    padding:13px;
    margin:8px 0 18px;
    border-radius:10px;
    border:1px solid #ccc;
    font-size:14px;
    transition:0.3s;
}

input:focus{
    outline:none;
    border-color:#243b55;
    box-shadow:0 0 12px rgba(36,59,85,0.4);
}

/* ===== BUTTON ===== */
button{
    width:100%;
    padding:14px;
    border:none;
    border-radius:12px;
    font-size:15px;
    font-weight:bold;
    color:white;
    background: linear-gradient(135deg,#141e30,#243b55);
    cursor:pointer;
    transition:0.3s;
}

button:hover{
    transform: translateY(-3px);
    box-shadow:0 15px 35px rgba(20,30,48,0.6);
}

/* ===== TABLE ===== */
table{
    width:100%;
    margin-top:30px;
    border-collapse:collapse;
}

th{
    background:#243b55;
    color:white;
    padding:12px;
    font-size:14px;
}

td{
    padding:12px;
    text-align:center;
    font-size:14px;
    border-bottom:1px solid #eee;
    transition:0.3s;
}

tr:hover td{
    background:#f2f6fa;
}

/* ===== ACTION LINKS ===== */
a{
    text-decoration:none;
    font-weight:600;
    margin:0 6px;
    transition:0.2s;
}

.edit{
    color:#3498db;
}
.edit:hover{
    color:#1d6fa5;
}

.delete{
    color:#e74c3c;
}
.delete:hover{
    color:#c0392b;
}
</style>
</head>

<body>

<div class="container">

<h2>👨‍🏫 Teacher Management System</h2>

<!-- ADD / UPDATE FORM -->
<form action="${teacher.id == 0 ? '/teachers/add' : '/teachers/update'}" method="post">
    <input type="hidden" name="id" value="${teacher.id}">

    <label>Teacher Name</label>
    <input type="text" name="name" value="${teacher.name}" placeholder="Enter teacher name" required>

    <label>Subject</label>
    <input type="text" name="subject" value="${teacher.subject}" placeholder="Enter subject" required>

    <button type="submit">
        ${teacher.id == 0 ? '➕ Add Teacher' : '✏️ Update Teacher'}
    </button>
</form>

<!-- TABLE -->
<table>
<tr>
    <th>ID</th>
    <th>Name</th>
    <th>Subject</th>
    <th>Action</th>
</tr>

<%
    java.util.List<com.example.demo.model.Teacher> list =
        (java.util.List<com.example.demo.model.Teacher>) request.getAttribute("teachers");

    if(list != null){
        for(com.example.demo.model.Teacher t : list){
%>
<tr>
    <td><%=t.getId()%></td>
    <td><%=t.getName()%></td>
    <td><%=t.getSubject()%></td>
    <td>
        <a class="edit" href="/teachers/edit/<%=t.getId()%>">Edit</a> |
        <a class="delete"
           href="/teachers/delete/<%=t.getId()%>"
           onclick="return confirm('Delete this teacher?');">
           Delete
        </a>
    </td>
</tr>
<%
        }
    }
%>

</table>

</div>

</body>
</html>
