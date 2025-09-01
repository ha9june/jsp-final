<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>글쓰기 페이지</title>
		<style>
			table, td{
				border: 1px solid black;
			}
			textarea{
				width:300px;
				height:150px;
			}
		</style>
	</head>
	<body>
		<form method="post" action="write">
			<table>
				<tr>
					<td>제목</td>
					<td><input type="text" name="title"></td>
					<td>글쓴이</td>
					<td>${user.id }</td>
				</tr>
				<tr>
					<td>내용</td>
					<td colspan="3">
						<textarea name="content"></textarea>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<a href="list">게시글 목록보기</a>
					</td>
					<td>
						<input type="submit" value="글쓰기">
					</td>
				</tr>
			</table>
		</form>
	</body>
</html>