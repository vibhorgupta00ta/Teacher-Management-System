<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Vehicle Management</title>

<style>
/* ===== BACKGROUND ===== */
body {
    margin: 0;
    min-height: 100vh;
    background: linear-gradient(135deg, #141e30, #243b55);
    font-family: 'Segoe UI', Tahoma, sans-serif;
    display: flex;
    justify-content: center;
    align-items: center;
}

/* ===== CARD ===== */
.box {
    width: 560px;
    background: rgba(255,255,255,0.95);
    padding: 30px;
    border-radius: 18px;
    box-shadow: 0 30px 70px rgba(0,0,0,0.4);
    animation: fadeIn 0.9s ease;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(40px); }
    to { opacity: 1; transform: translateY(0); }
}

/* ===== HEADINGS ===== */
h2 {
    text-align: center;
    color: #243b55;
    margin-bottom: 25px;
    letter-spacing: 1px;
}

/* ===== FORM ===== */
label {
    font-weight: 600;
    color: #444;
}

input {
    width: 100%;
    padding: 12px;
    margin-top: 6px;
    margin-bottom: 16px;
    border-radius: 8px;
    border: 1px solid #ccc;
    transition: 0.3s;
}

input:focus {
    outline: none;
    border-color: #243b55;
    box-shadow: 0 0 8px rgba(36,59,85,0.4);
}

/* ===== BUTTON ===== */
button {
    width: 100%;
    padding: 13px;
    background: linear-gradient(135deg, #141e30, #243b55);
    color: white;
    font-size: 15px;
    font-weight: bold;
    border: none;
    border-radius: 10px;
    cursor: pointer;
    transition: 0.3s;
}

button:hover {
    transform: translateY(-2px);
    box-shadow: 0 12px 25px rgba(20,30,48,0.6);
}

/* ===== TABLE ===== */
table {
    width: 100%;
    margin-top: 25px;
    border-collapse: collapse;
}

th {
    background: #243b55;
    color: white;
    padding: 12px;
    font-size: 14px;
}

td {
    padding: 10px;
    text-align: center;
    font-size: 14px;
    border-bottom: 1px solid #eee;
    transition: 0.3s;
}

tr:hover td {
    background: #f1f5ff;
}

/* ===== LINKS ===== */
a {
    text-decoration: none;
    font-weight: bold;
    margin: 0 6px;
    transition: 0.2s;
}

.edit {
    color: #2c7be5;
}

.delete {
    color: #e74c3c;
}

a:hover {
    text-decoration: underline;
}
</style>
</head>

<body>

<div class="box">
<h2>🚗 Vehicle Management System</h2>

<!-- ADD / UPDATE FORM -->
<form action="${vehicle.id == 0 ? '/vehicles/add' : '/vehicles/update'}" method="post">
    <input type="hidden" name="id" value="${vehicle.id}">

    <label>Vehicle Number</label>
    <input type="text" name="number" value="${vehicle.number}" placeholder="UP32 AB 1234" required>

    <label>Owner Name</label>
    <input type="text" name="owner" value="${vehicle.owner}" placeholder="Rahul Sharma" required>

    <button type="submit">
        ${vehicle.id == 0 ? '➕ Add Vehicle' : '✏️ Update Vehicle'}
    </button>
</form>

<!-- VEHICLE LIST -->
<table>
<tr>
    <th>ID</th>
    <th>Number</th>
    <th>Owner</th>
    <th>Action</th>
</tr>

<%
    java.util.List<com.example.demo.model.Vehicle> list =
        (java.util.List<com.example.demo.model.Vehicle>) request.getAttribute("vehicles");

    if (list != null) {
        for (com.example.demo.model.Vehicle v : list) {
%>
<tr>
    <td><%=v.getId()%></td>
    <td><%=v.getNumber()%></td>
    <td><%=v.getOwner()%></td>
    <td>
        <a class="edit" href="/vehicles/edit/<%=v.getId()%>">Edit</a>
        |
        <a class="delete"
           href="/vehicles/delete/<%=v.getId()%>"
           onclick="return confirm('Delete this vehicle?');">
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
