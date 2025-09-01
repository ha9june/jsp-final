<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>회원가입</title>
	</head>
	<body>
		<h1>여기는 회원가입 페이지입니다.</h1>
		<p>*표시는 필수입력 항목입니다.</p>
		<form method="post" action="join" name="frm">
			<table>
				<tr>
					<td>아이디</td>
					<td>
						<input type="text" name="id">*
						<input type="hidden" name="reid">
					</td>
					<td><input type="button" value="중복확인" onclick="idCheck()"></td>
				</tr>
				<tr>
					<td>비밀번호</td>
					<td><input type="password" name="pwd">*</td>
				</tr>
				<tr>
					<td>비밀번호 확인</td>
					<td><input type="password" name="pwd_check">*</td>
				</tr>
				<tr>
					<td>이메일</td>
					<td><input type="text" name="email"></td>
				</tr>
				<tr>
					<td>등급</td>
					<td>
						<input type="radio" name="admin" value="1">관리자<br>
						<input type="radio" name="admin" value="0" checked>일반회원<br>
					</td>
				</tr>
				<tr>
					<td>입력</td>
					<td>
						<input type="submit" value="회원가입" onclick="return joinCheck()">
						<input type="reset" value="초기화">
					</td>
				</tr>
			</table>
		</form>
		<script>
			function idCheck(){
				if(document.frm.id.value==""){
					alert("아이디를 적고 중복확인을 해주세요.");
					document.frm.id.focus();
					return;
				}
				let url="idcheck?id="+document.frm.id.value;	//form태그에 적힌 id를 get방식으로 가공해서 변수 저장
				let popupX=(window.screen.width/2)-(400/2);		//팝업 너비 변경시 400을 수정하시며 ㅓ
				let popupY=(window.screen.height/2)-(200/2);
				window.open(url,"_blank_1","width=400, height=200, top="+popupY+", left="+popupX);
			}
			
			//회원가입 체크 항목들
			function joinCheck(){
				if(document.frm.id.value==""){
					alert("아이디는 필수 항목입니댜.");
					document.frm.id.focus();
					return false;
				}
				if(document.frm.reid.value==""){
					alert("아이디 중복 확인을 하셔야합니다.");
					document.frm.id.focus();
					return false;
				}
				if(document.frm.id.value!=document.frm.reid.value){
					alert("중복확인 되지 않은 아이디입니다. 중복 확인해 주세요.");
					document.frm.id.focus();
					return false;
				}
				if(document.frm.pwd.value.length==0){
					alert("비밀번호는 필수 입력사항입니다.");
					document.frm.pwd.focus();
					return false;
				}
				if(document.frm.pwd_check.value.length==0){
					alert("비밀번호확인을 진행해 주셔야 합니다.");
					document.frm.pwd_check.focus();
					return false;
				}
				if(document.frm.pwd.value!=document.frm.pwd_check.value){
					alert("비밀번호가 일치하지 않습니다.");
					document.frm.pwd_check.focus();
					return false;
				}
				
				/*if(document.frm.id.value.lenght<4){
					alert("아이디는 5문자 이상이어야 합니다.");
					document.frm.id.focus();
					return false;
				}*/
				return true;
			}
		</script>
	</body>
</html>