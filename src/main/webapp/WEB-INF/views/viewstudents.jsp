<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>View Students</title>
<style type="text/css">
	.viewtable{
		background-color: aqua;
		border: 5px;
	}
</style>
</head>
<body>

<a href="addstudent">Add Student</a><br>
    
    
    <table class="viewtable" border="2">
    	
        
        <tr class="table-primary"> 
        	<th>ID</th>
            <th>Name</th>
            <th>City</th>
            <th>Actions</th>
        </tr>
        
        <c:forEach var="s" items="${students}">
            <tr class="table-primary">
                <td class="table-primary">${s.id}</td>
                <td class="table-primary">${s.name}</td>
                <td class="table-primary">${s.city}</td>
                <td class="table-primary"><a href="edit/${s.id}">Edit</a>
                	    <a href="delete/${s.id}">Delete</a></td>
            </tr>
        </c:forEach>
        
    	
    </table>
<!-- <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css" rel="stylesheet" integrity="sha384-sRIl4kxILFvY47J16cr9ZwB07vP4J8+LH7qKQnuqkuIAvNWLzeN8tE5YBujZqJLB" crossorigin="anonymous">
 -->
<!-- <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/js/bootstrap.bundle.min.js" integrity="sha384-FKyoEForCGlyvwx9Hj09JcYn3nv7wiPVlz7YYwJrWVcXK/BmnVDxM+D2scQbITxI" crossorigin="anonymous"></script>
 --></body>
</html>