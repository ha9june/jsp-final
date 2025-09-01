<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>로그인 페이지</title>
	</head>
	<body>
		<h1>여기는 로그인 페이지입니다.</h1>
		<form method="post" action="login" name="frm"> 
			<table>
				<tr>
					<td>아이디</td>
					<td><input type="text" name="id"></td>
				</tr>
				<tr>
					<td>비밀번호</td>
					<td><input type="password" name="pwd"></td>
				</tr>
				<tr>
					<td colsapn="2">
						<input type="submit" value="로그인" onclick="return check()">
						<input type="reset" value="취소">
						<input type="button" value="회원가입" onclick="reg()">
					</td>
				</tr>
			</table>
		</form>
		${msg }
		<script>
			function reg(){
				location.href="register.jsp";
			}
			function check(){
				if(document.frm.id.value.length==0){
					alert("아이디를 적으셔야 로그인이 가능합니다.");
					document.frm.id.focus();
					return false;
				}
				if(document.frm.pwd.value==""){
					alert("비밀번호를 적으셔야 합니다.");
					document.frm.pwd.focus();
					return false;
				}
				return true;
				
			}
		</script>
	</body>
</html>