<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>    
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>회원정보 수정</title>
	</head>
	<body>
		<form method="post" action="update" name="frm">
			<table>
				<tr>
					<td>아이디</td>
					<td><input type="text" name="id" value="${mem.id }" readonly></td>
				</tr>
				<tr>
					<td>비밀번호</td>
					<td><input type="password" name="pwd" ></td>
				</tr>
				<tr>
					<td>비밀번호 확인</td>
					<td><input type="password" name="pwd_check" ></td>
				</tr>
				<tr>
					<td>이메일</td>
					<td><input type="text" name="email" value="${mem.email }"></td>
				</tr>
				<tr>
					<td>등급</td>
					<td>
						<c:choose>
						<c:when test="${mem.admin==0 }">
							<input type="radio" name="admin" value="1">관리자<br>
							<input type="radio" name="admin" value="0" checked>일반회원<br>
						</c:when>
						<c:otherwise>
							<input type="radio" name="admin" value="1"  checked>관리자<br>
							<input type="radio" name="admin" value="0">일반회원<br>
						</c:otherwise>
							
						</c:choose>
						
					</td>
				</tr>
				<tr>
					<td><input type="submit" value="수정" onclick="return updateCheck()"></td>
					<td><input type="reset" value="초기화"></td>
				</tr>
			</table>
		</form>
		<script>
			function updateCheck(){
				if(document.frm.pwd.value==""){
					alert("비밀번호를 적으셔야 수정 가능합니다.");
					document.frm.pwd.focus();
					return false;
				}
				if(document.frm.pwd.value!=document.frm.pwd_check.value){
					alert("비밀번호 확인이 잘못되었습니다. 다시 작성해주세요.");
					document.frm.pwd_check.focus();
					return false;
				}
				if(document.frm.email.value==""){
					alert("이메일은 공란으로 수정하실 수 없습니다.");
					document.frm.email.focus();
					return false;
				}
				return true;
			}
		</script>
	</body>
</html>