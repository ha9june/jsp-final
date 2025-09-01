<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>    
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>게시글 세부보기</title>
		<style>
			table, td{
				border:1px solid black;
			}
			.cont{
				height:150px;
			}
		</style>
	</head>
	<body>
		<table>
			<tr>
				<td>제목</td>
				<td>${data.title }</td>
				<td>작성자</td>
				<td>${data.id }</td>
			</tr>
			<tr>
				<td>본문</td>
				<td colspan="3" class="cont">${data.content }</td>
			</tr>
			<tr>
				<td colspan="3"><a href="list">게시글 목록보기</a></td>
				<td>
					<c:if test="${data.id eq user.id }">
						<input type="button" value="수정하기">
						<input type="button" value="삭제하기">
					</c:if>
				</td>
			</tr>
		</table>
		<script>
			let update=document.getElementsByTagName("input")[0];
			update.addEventListener("click",function(){
				location.href="update?no=${data.num}";
			});
			let del=document.getElementsByTagName("input")[1];
			del.addEventListener("click",function(){
				location.href="delete?no=${data.num}";
			});
		</script>
	</body>
</html>