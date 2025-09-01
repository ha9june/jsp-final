<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>로그인</title>
		<style>
			form{
				width:176px;
				border:5px solid black;
				margin:0 auto;
				padding:30px;
			}
			h3{
				background-color:black;
				color:white;
				text-align:center;
			}
			h3:hover{
				color:yellow;
			}
		</style>
	</head>
	<body>
		<form method="post" action="login" name="frm">
			<span>ID</span>
			<input type="text" name="id"><br>
			<span>pass</span>
			<input type="password" name="pwd"><br>
			
			<!-- <input type="submit" value="로그인"> -->
			<h3>눌러서 로그인</h3>
		</form>
		<script>
			let btn=document.getElementsByTagName("h3")[0];
			btn.addEventListener("click", function(){
				document.frm.submit();
			});
		</script>
		
	</body>
</html>