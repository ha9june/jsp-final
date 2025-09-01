<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>    
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>회원가입 처리</title>
	</head>
	<body>
		<%
			request.setCharacterEncoding("utf-8");
			String id=request.getParameter("id");
			String pw1=request.getParameter("pw1");
			String name=request.getParameter("name");
			String phone=request.getParameter("phone");
			String year=request.getParameter("year");
			String month=request.getParameter("month");
			String day=request.getParameter("day");
			String yyyymmdd=year+month+day;
			
			Connection conn=null;
			PreparedStatement pstmt=null;
			
			String url="jdbc:mariadb://127.0.0.1:3306/matchup";
			String db_id="root";
			String db_pw="iotiot";
			
			String sql="insert into member (insertdate, id, pw, name, phone, yyyymmdd) values (now(),?,?,?,?,?);";
			
			
			try{
				Class.forName("org.mariadb.jdbc.Driver");
				conn=DriverManager.getConnection(url,db_id,db_pw);
				pstmt=conn.prepareStatement(sql);
				pstmt.setString(1,id);
				pstmt.setString(2,pw1);
				pstmt.setString(3,name);
				pstmt.setString(4,phone);
				pstmt.setString(5,yyyymmdd);

				pstmt.execute();
			}catch(Exception e){
				System.out.println("memberinsert.jsp에서 db연결중에 오류 발생 : "+e);
			}finally{
				try{
					if(pstmt!=null)pstmt.close();
					if(conn!=null)conn.close();
				}catch(Exception ex){
					System.out.println("memberinsert.jsp에서 db해제중에 오류 발생 : "+ex);	
				}
			}
			response.sendRedirect("gayipok.jsp");
		%>
	</body>
</html>