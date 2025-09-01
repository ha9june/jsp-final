<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="UTF-8">
        <title>Match Up!</title>
        <link rel="stylesheet" href="css/matchup_main.css">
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
                            <a href="login" class="loginbtn">로그인</a>
                            <a href="register" class="gayip">회원가입</a>
                        </div>
                    </div>
                </div>
            </div>
            <div id="main">
                <div><!--이미지파일 같이 농구할 사람?-->
                    <img src="images/portfolio_main_banner.png" alt="같이 농구 할 사람, 지금 바로 찾아보세요!">
                </div>
                <!-- <div class="quick">
                    <a href="#" class="mogipbogi">경기 모집글 보기</a>
                    <a href="#" class="mogiphagi">같이 할 사람 모집하기</a>
                </div> -->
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
            <div id="footer"></div>
        </div>
    </body>
</html>