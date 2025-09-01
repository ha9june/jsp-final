<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>모집글보기</title>
		<link rel="stylesheet" href="css/matchup_geulbogi.css">
		<link rel="icon" href="images/final_realistic_basketball_favicon_largest.ico" type="image/x-icon">
	</head>
	<body>
		<div id="wrapper">
			<div id="header">
                <div class="top">
                    <h1><a href="index.jsp"><img src="images/matcup_logo_8080.png"></a></h1>
                    <div class="menu">
                        <ul>
                            <li><a href="matchup_geulbogi.jsp">모집 글보기</a></li>
                            <li><a href="#">모집 글쓰기</a></li>
                            <li><a href="#">마이페이지</a></li>
                        </ul>
                    </div>
                    <div class="user">
                        <form method="get" action="search.html">
                        	<img src="images/header_search.png" alt="검색">
                            <input type="search" name="serach" class="search">
                            <input type="submit" class="hidden" value="검색">
                        </form>
                        <div class="login">
                            <a href="matchup_login.jsp" class="loginbtn">로그인</a>
                            <a href="gayip.jsp" class="gayip">회원가입</a>
                        </div>
                    </div>
                </div>
            </div>
			<div id="main">
				<div class="date">
                    <ul>
                        <li><button type="button" value="왼쪽"><</button></li>
                        <li>21일</li>
                        <li>22일</li>
                        <li>23일</li>
                        <li>24일</li>
                        <li>25일</li>
                        <li>26일</li>
                        <li>27일</li>
                        <li><button type="button" value="오른쪽">></button></li>
                    </ul>
                </div>
                <div class="jogun">
                	<ul>
                		<li class="jiyeok">
                			<select>
	                			<option>서울</option>
	                			<option>경기</option>
	                			<option>인천</option>
                			</select>
                		</li>
                		<li class="bangsik">
                			<select>
	                			<option>5대5</option>
	                			<option>3대3</option>
                			</select>
                		</li>
                	</ul>     	
                </div>
                <div class="gaesipan">
                    <ul>
                        <li>
                            <p class="time">09:00</p>
                            <a href="#">서울 5명 구해요</a>
                        </li>
                        <li>
                            <p class="time">09:00</p>
                            <a href="#">서울 5명 구해요</a>
                        </li>
                        <li>
                            <p class="time">09:00</p>
                            <a href="#">서울 5명 구해요</a>
                        </li>
                        <li>
                            <p class="time">09:00</p>
                            <a href="#">서울 5명 구해요</a>
                        </li>
                        <li>
                            <p class="time">09:00</p>
                            <a href="#">서울 5명 구해요</a>
                        </li>
                    </ul>
                </div>
            </div>
			</div>
		</div>
	</body>
</html>