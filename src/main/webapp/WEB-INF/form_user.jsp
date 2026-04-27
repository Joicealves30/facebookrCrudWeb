<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link rel="stylesheet" type="text/css" href="css/bootrap.min.css">
<link rel="stylesheet" type="text/js" href="css/bootrap.min.js">
<title>Cadastro de Usuario</title>
</head>
<body>
 <div class= "contanier">
 <div class = "row">
 <div class = col-md-3></div>
 <div class = col-md-6></div>
 	<form action="/facebook/users/save" method="GET">
 	<h1>$</h1>
 		<h1>Cadastro de Usuario</h1>
 		
 		<div class= "mb-3">
 		<label for="user_name_id">Nome Usu·rio</label>
 		<input  type= "text" 
		 		id = "user_name_id" 
		 		name = "user_name" 
		 		class="form-control"
		 		placeholder ="Nome"
		 		value = "${usuario.getName()}">
 		
 		</div>
 		
 		<div class= "mb-3">
 		<label for="form-label">Genero</label>
 	
 			<input 
 			class ="form-check-input"
 			type ="radio"
			name="user_gender"
 			value= "M">
 			
 			<label for= "user_gender_m" class = "form-check-label">
 			Masculino</label>
 		</div>
 		
 		
 		<div class= "mb-3">
 		<label for="form-label">Genero</label>
 		<div>
 		<input 
 			class ="form-check-input"
 			type ="radio"
			name="user_gender"
 			value= "F"
 			${usuario.getGender().equals("M")? "checked":"">
 			
 			
 			<label for= "user_gender_f" class = "form-check-label">
 			Feminino</label>
 			
 		</div>
 		<div class= "mb-3">
 		<label for="user_email_id">Nome Usu√°rio</label>
 		<input  type= "email" 
		 		id = "user_email_id" 
		 		name = "user_email" 
		 		class="form-control"
		 		placeholder ="Email"
		 		value = "${usuario.getEmail()}">>
 		
 		</div>
 		
 		</div>
 	</form>
 </div>
 </div>
</body>
</html>