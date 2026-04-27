<jsp:directive.page contentType="text/html; charset=UTF-8" />
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8"> 
<link rel="stylesheet" type="text/css" href=${pageContext
Path}/css/bootrap.min.css>
<link rel="stylesheet" type="text/js" href=${pageContextPath}/css/bootrap.min.css>
<title>Usuários</title>
</head>
<body>

<div> class="contanier"

<div class= "row">
<div class = col-md-1></div>
<div class = col-md-10></div>
<div class = col-md-8></div>

</div>
</div>
		<table class="table">
  <thead>
  
    <tr>
   	  <th scope= "col"> #</th>
      <th scope="col">Nome</th>
      <th scope="col">Sexo</th> 
      <th scope="col">Email</th>
      <th scope="col">Ações</th>
    </tr>
  </thead>
  <tbody>
  		<c:forEach var="usuario" items= "${usario}">
   		 <tr>
		   	  <td>${usuario.getId()}</td>
			  <td>${usuario.getName()}</td>
			  <td>${usuario.getGender()}</td>
			  <td>${usuario.getEamil()}</td>
			  
		    </tr>
   
   
  </tbody>
</table>

</body>
</html>