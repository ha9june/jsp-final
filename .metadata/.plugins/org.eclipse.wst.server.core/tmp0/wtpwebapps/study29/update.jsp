<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>    
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>게시글 수정하기</title>
		<style>
			table, td{
				border:1px solid black;
			}
			.cont{
				height:150px;
			}
			textarea{
				width:300px;
				height:150px;
			}
		</style>
	</head>
	<body>
		<form method="post" action="update">
			<table>
				<tr>
					<td>제목</td>
					<td><input type="text" name="title" value="${data.title }"></td>
					<td>작성자</td>
					<td>${data.id }</td>
				</tr>
				<tr>
					<td>본문</td>
					<td colspan="3" class="cont">
						<textarea name="content">${data.content }</textarea>
					</td>
				</tr>
				<tr>
					<td colspan="3"><a href="list">게시글 목록보기</a></td>
					<td>
						<input type="hidden" value="${data.num }" name="num">
						<input type="submit" value="글 수정하기">
					</td>
				</tr>
			</table>
		</form>
	</body>
</html>