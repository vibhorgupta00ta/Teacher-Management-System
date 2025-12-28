<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Vehicle</title>
</head>
<body>

<h2>✏️ Edit Vehicle</h2>

<form action="/vehicles/update" method="post">
    <input type="hidden" name="id" value="${vehicle.id}">

    Vehicle Number:
    <input type="text" name="number" value="${vehicle.number}" required><br><br>

    Owner Name:
    <input type="text" name="owner" value="${vehicle.owner}" required><br><br>

    <button type="submit">Update</button>
</form>

<br>
<a href="/vehicles">⬅ Back</a>

</body>
</html>
