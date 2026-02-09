<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add Student</title>
<style type="text/css">
	.add{
		background-color: red;
		display: inline;
	}
</style>
</head>
<body>

<a href="/">Back to View</a>

<div class="add">
	<form action="save" method="post">
		
		<h1>Add Student</h1>
		
		Name: <input type="text" name="name"><br><br>
		City: <input type="text" name="city"><br><br>
		<input type="submit" value="save"><br>
		
	</form>
</div>

</body>
</html>