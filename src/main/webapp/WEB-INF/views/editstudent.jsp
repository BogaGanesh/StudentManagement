<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Edit Student</title>
</head>
<body>

<form action="/save" method="post">
		
		<h1>Edit Student</h1>
		
		<input type="hidden" name="id" value="${student.id}">
		
		Name: <input type="text" name="name" value="${student.name}"><br>
		City: <input type="text" name="city" value="${student.city}"><br>
		
		<input type="submit" value="update"><br>
		
	</form>

</body>
</html>