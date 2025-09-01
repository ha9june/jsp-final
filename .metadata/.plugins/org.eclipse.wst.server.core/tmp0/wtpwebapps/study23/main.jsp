<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>   

<c:if test="${empty loginUser }">
	<jsp:forward page="login"></jsp:forward>
</c:if>
 
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>메인페이지</title>
	</head>
	<body>
		<h1>안녕하세요 ${loginUser.id }님</h1>
		<h2>이메일 : ${loginUser.email }</h2>
		<a href="logout">로그아웃</a>
		<a href="update?id=${loginUser.id }">회원정보 수정</a>
	</body>
</html>