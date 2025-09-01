<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>게시글 목록 보기</title>
		<style>
			table, td, th{
				border:1px solid black;
			}
		</style>
	</head>
	<body>
		<h1>String으로 전송한 방법</h1>
		${str }
		<h1>ArratList를 통짜로 보낸 방법</h1>
		<table>
			<tr>
				<th>글번호</th>
				<th>제목</th>
				<th>조회수</th>
				<th>글쓴이</th>
			</tr>
			<c:forEach var="b" items="${AL }">
				<tr>
					<td>${b.num }</td>
					<td><a href="read?no=${b.num }">${b.title }</a></td>
					<td>${b.marker }</td>
					<td>${b.id }</td>
				</tr>
			</c:forEach>
		</table>
		<a href="write">글쓰기</a>
	</body>
</html>