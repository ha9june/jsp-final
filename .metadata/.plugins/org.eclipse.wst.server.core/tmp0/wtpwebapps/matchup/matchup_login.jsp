<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf-8">
        <title>로그인</title>
        <link rel="icon" href="images/final_realistic_basketball_favicon_largest.ico" type="image/x-icon">
		<link rel="stylesheet" href="css/login.css">
    </head> 
    <body>
        <div id="wrapper">
            <div id="header">
                <div class="top">
                    <h1><a href="index.jsp"><img src="images/matcup_logo_8080.png"></a></h1>
                    <h1 class="title">로그인</h1>
                </div>
            </div>
            <div class="logindiv">
                <!-- <h1>로그인</h1> -->
                <form action="login" method="post" name="lf">
                    <div class="idinput">
                        <label for="idtext" class="labelid">아이디</label>
                        <input type="text" name="id" placeholder="아이디를 입력해주세요.">
                    </div>
                    <div class="pwinput">
                        <label for="pwtext" class="labelpw">비밀번호</label>
                        <input type="password" name="pw" placeholder="비밀번호를 입력해주세요.">
                    </div>
                    <input type="submit" value="로그인" class="submit" onclick="return check()">
                </form>
            </div>
        </div>
        ${loginMsg }
		<script>
			function check(){
				if(document.lf.id.value.length==0){
					alert("아이디를 입력해주세요.");
					document.lf.id.focus();
					return false;
				}
				if(document.lf.pw.value==""){
					alert("비밀번호를 입력해주세요.");
					document.lf.pw.focus();
					return false;
				}
				return true;
			}
		</script>
    </body>
</html>