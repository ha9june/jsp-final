<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>

<html>
	<head>
	  <meta charset="UTF-8">
	  <title>회원가입</title>
	  <link rel="icon" href="images/final_realistic_basketball_favicon_largest.ico" type="image/x-icon">
	  <style>
	    body {
	      background-color: #f7f7f7;
	      font-family: 'Noto Sans KR', sans-serif;
	      color: #333;
	      margin: 0;
	      padding: 0;
	    }
	
		.gayipmain h1 {
		  text-align: center;
		  color: black;
		  margin-top: 2rem;
		}
		
		form {
		  background: #fff;
		  max-width: 500px;
		  margin: 2rem auto;
		  padding: 2rem;
		  border-radius: 10px;
		  box-shadow: 0 4px 8px rgba(0,0,0,0.05);
		}
		
		.form-group {
		  display: flex;
		  align-items: center;
		  margin-bottom: 1.2rem;
		}
		
		.form-group label {
		  width: 120px;
		  font-weight: bold;
		}
		
		.form-group input,
		.form-group select {
		  flex: 1;
		  padding: 0.5rem;
		  border: 1px solid #ccc;
		  border-radius: 5px;
		}
		
		.form-group .small-input {
		  width: 60px;
		  margin-right: 0.5rem;
		}
		
		.form-group button {
		  margin-left: 0.5rem;
		  padding: 0.5rem 1rem;
		  background-color: black;
		  color: white;
		  border: none;
		  border-radius: 5px;
		  cursor: pointer;
		}
		
		.form-group button:hover {
		  background-color: #e05e00;
		}
		
		.form-submit {
		  text-align: center;
		  margin-top: 2rem;
		}
		
		
		.form-submit input {
		  padding: 0.7rem 2rem;
		  background-color: #FF6B00;
		  border: none;
		  color: white;
		  border-radius: 5px;
		  font-size: 1rem;
		  cursor: pointer;
		}
		
		.form-submit input:hover {
		  background-color: #e05e00;
		}
		
		.form-submit input {
		padding: 0.7rem 2rem;
		background-color: black;   
		border: none;
		color: white;                
		border-radius: 5px;
		font-size: 1rem;
		cursor: pointer;
		transition: background-color 0.2s;
		}
	
	    .top{
	        width: 1000px; height:78px; margin: auto; border-bottom: 1px solid black;
	        border-top: 1px solid black; margin-top:8px;
	                
	    }
	
	    .top h1:first-child{
	        display: inline-block;
	        width:80px;
	        height: 80px;
	        margin-top:0px;
	    }
	
	    .top h1 a{
	        display: inline-block;
	        width:80px;
	        height: 80px;
	     }
	
	    .top .title{
	        display: inline-block;
	        text-align: center;
	        margin: auto;
	        position: absolute;
	        margin-top: 15px;
	        margin-left: 349px;
	        width: 150px;
	    }
	
	  </style>
	</head>
	<body>
	    <div id="header">
	        <div class="top">
	            <h1><a href="index.jsp"><img src="images/matcup_logo_8080.png"></a></h1>
	            <h1 class="title">회원가입</h1>
	        </div>
	    	<div class="gayipmain">
		        <form action="memberinsert.jsp" method="post" name="frm">
			        <div class="form-group">
			            <label for="id">아이디</label>
			            <input type="text" name="id" id="id" placeholder="아이디를 입력해주세요.">
			            <input type="hidden" name="reid">
			            <button type="button" onclick="idCheck()">중복확인</button>
			        </div>
	
			        <div class="form-group">
			            <label for="pw1">비밀번호</label>
			            <input type="password" name="pw1" id="pw1" placeholder="비밀번호를 입력해주세요.">
			        </div>
			
			        <div class="form-group">
			            <label for="pw2">비밀번호 확인</label>
			            <input type="password" name="pw2" id="pw2" placeholder="비밀번호를 다시 입력해주세요.">
			        </div>
			
			        <div class="form-group">
			            <label for="name">이름</label>
			            <input type="text" name="name" id="name" placeholder="이름을 입력해주세요.">
			        </div>
			
			        <div class="form-group">
			            <label for="phone">전화번호</label>
			            <input type="text" name="phone" id="phnoe" placeholder="전화번호를 입력해주세요. (- 없이 )">
			        </div>
			
			        <!-- 생년월일 영역 -->
			
			        <div class="form-group">
			                <label>생년월일</label>
			                <input type="text" name="year" id="year" class="small-input" placeholder="년도">
			
			            <select name="month" class="small-input">
			            <option value="1">1월</option>
			            <option value="2">2월</option>
			            <option value="3">3월</option>
			            <option value="4">4월</option>
			            <option value="5">5월</option>
			            <option value="6">6월</option>
			            <option value="7">7월</option>
			            <option value="8">8월</option>
			            <option value="9">9월</option>
			            <option value="10">10월</option>
			            <option value="11">11월</option>
			            <option value="12">12월</option>
			            </select>
			
			            <select name="day" class="small-input">
			            <!-- 1일부터 31일까지 자동 생성 -->
			            <!-- 아래는 전체 일자 옵션 -->
			            <!-- value와 표시 텍스트가 동일 -->
			            <!-- small-input 클래스는 유지 -->
			            <!-- 직접 반복문 없이 붙여드립니다 -->
			            <option value="1">1일</option>
			            <option value="2">2일</option>
			            <option value="3">3일</option>
			            <option value="4">4일</option>
			            <option value="5">5일</option>
			            <option value="6">6일</option>
			            <option value="7">7일</option>
			            <option value="8">8일</option>
			            <option value="9">9일</option>
			            <option value="10">10일</option>
			            <option value="11">11일</option>
			            <option value="12">12일</option>
			            <option value="13">13일</option>
			            <option value="14">14일</option>
			            <option value="15">15일</option>
			            <option value="16">16일</option>
			            <option value="17">17일</option>
			            <option value="18">18일</option>
			            <option value="19">19일</option>
			            <option value="20">20일</option>
			            <option value="21">21일</option>
			            <option value="22">22일</option>
			            <option value="23">23일</option>
			            <option value="24">24일</option>
			            <option value="25">25일</option>
			            <option value="26">26일</option>
			            <option value="27">27일</option>
			            <option value="28">28일</option>
			            <option value="29">29일</option>
			            <option value="30">30일</option>
			            <option value="31">31일</option>
			            </select>
		            </div>
		
		            <div class="form-submit">
		                <input type="submit" value="가입" onclick="return joinCheck()">
		            </div>
	        	</form>
	    	</div>
	    </div>
	    <script>
	    	function idCheck(){
	    		if(document.frm.id.value==""){
	    			alert("아이디 입력 후 중복확인을 해주세요.");
	    			document.frm.id.focus();
	    			return;
	    		}
	    		let url="idcheck?id="+document.frm.id.value;
	    		let popupX=(window.screen.width/2)-(400/2);
	    		let popupY=(window.screen.width/2)-(200/2);
				window.open(url,"_blank_1","width=400, hetght=200, top="+popupY+",left=",popupX);
	    	}
	    	
	    	function joinCheck(){
	    		if(document.frm.id.value==""){
		    		alert("아이디를 입력해주세요.");
		    		document.frm.id.focus();
		    		return false;
	    		}
	    		if(document.frm.reid.value==""){
	    			alert("아이디 중복학인을 해주세요.");
	    			document.frm.id.focus();
	    			return false;
	    		}
	    		if(document.frm.id.value!=document.frm.reid.value){
	    			alert("중복확인 되지않은 아이디입니다. 중복확인을 진행해주세요.");
	    			document.frm.id.focus();
	    			return false;
	    		}
	    		if(document.frm.pw1.value.length==0){
	    			alert("비밀번호를 입력해주세요.");
	    			document.frm.pw1.focus();
	    			return false;
	    		}
	    		if(document.frm.pw2.value.length==0){
	    			alert("비밀번호 확인을 진행해주세요.");
	    			document.frm.pw2.focus();
	    			return false;
	    		}
	    		if(document.frm.pw1.value!=document.frm.pw2.value){
	    			alert("비밀번호가 일치하지 않습니다.");
	    			document.frm.pw2.focus();
	    			return false;
	    		}
	    		if(document.frm.name.value==""){
	    			alert("이름을 입력해주세요.");
	    			document.frm.name.focus();
	    			return false;
	    		}
	    		if(document.frm.phone.value==""){
	    			alert("전화번호를 입력해주세요.");
	    			document.frm.phone.focus();
	    			return false;
	    		}
	    		var phone=document.frm.phone.value;

	    		for(var k=0; k<1; k++){
	    			for(var i=0; i<document.frm.phone.value.length; i++){
		    			console.log(phone[i]);
		    			if(phone[i]!=0 && phone[i]!=1 && phone[i]!=2 && phone[i]!=3 && phone[i]!=4 && phone[i]!=5 && phone[i]!=6 && phone[i]!=7 && phone[i]!=8 && phone[i]!=9){
		    				alert("전화번호에 숫자만 입력해주세요.");
		    				document.frm.phone.focus();
		    				return false;
		    			}
	    			
	    			}
	    		
	    		}
	    		var year=document.frm.year.value;
	    		console.log(year);
	    		for(var k=0; k<1; k++){
    				for(var i=0; i<document.frm.year.value.length; i++){
	    				if(year[i]!=0 && year[i]!=1 && year[i]!=2 && year[i]!=3 && year[i]!=4 && year[i]!=5 && year[i]!=6 && year[i]!=7 && year[i]!=8 && year[i]!=9){
	    					alert("년도에 숫자만 입력해주세요.");
	    					document.frm.year.focus();
	    					return false;
	    				}
    			
    				}
	    		}
	    		
	    		if(document.frm.id.value.length<5 || document.frm.id.value.length>20){
	    			alert("아이디는 5~20자리 사이로 입력해주세요.");
	    			document.frm.id.focus();
	    			return false;
	    		}
	    
	    		return true;
	    	}
	    	
	    </script>
	</body> 
</html>   

