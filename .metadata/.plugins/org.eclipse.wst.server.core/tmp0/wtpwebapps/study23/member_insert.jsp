<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>    
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>회원가입 입력처리</title>
	</head>
	<body>
		<%
			Connection conn=null;
			PreparedStatement pstmt=null;
			//Statement stmt=null;
			String url="jdbc:mariadb://127.0.0.1:3306/study";
			String db_id="root";
			String db_pw="iotiot";
			
			//리퀘스트 정보확인
			request.setCharacterEncoding("utf-8");
			String id=request.getParameter("id");
			String pwd=request.getParameter("pwd");
			String email=request.getParameter("email");
			String admin=request.getParameter("admin");
			
			String sql="insert into member (id,pwd,email,admin) values (?,?,?,?);";
			//String sql="insert into member (id, pwd, email, admin) values";
			
			
			try{
				//sql+="('"+id+"','"+pwd+"','"+email+"',"+admin+");";
				Class.forName("org.mariadb.jdbc.Driver");
				conn=DriverManager.getConnection(url,db_id,db_pw);
				pstmt=conn.prepareStatement(sql);	//pstmt는 stmt와 다르게 제작시에 sql을 중비해서 제작한다.
				//stmt=conn.createStatement();
				pstmt.setString(1,id);	//0번부터 시작되지 않음에 주의
				pstmt.setString(2,pwd);
				pstmt.setString(3,email);
				pstmt.setString(4,admin);
				pstmt.execute();	//만들 때 미리 sql을 넣어두었기 떄문에 db로 전송할때 별도로 sql을 주입하지 않는다.
				//stmt.execute(sql);
				
			}catch(Exception e){
				System.out.println("member_insert.jsp에서 접속중 오류발생 :" +e);
			}finally{
				try{
					if(pstmt!=null)pstmt.close();
					//if(stmt!=null)stmt.close();
					if(conn!=null)conn.close();
				}catch(Exception ex){
					System.out.println("member_insert.jsp에서 접속 해제중 오류발생 :" +ex);
				}
			}
			
			
		%>
	</body>
</html>