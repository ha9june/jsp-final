<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*" %>    
<!DOCTYPE html>
<html>
	<head>
		<meta charset="UTF-8">
		<title>전체 회원 조회</title>
	</head>
	<body>
		<%
			String url="jdbc:mariadb://127.0.0.1:3306/study";
			String db_id="root";
			String db_pw="iotiot";
			Connection conn=null;
			Statement stmt=null;
			ResultSet rs=null;
			String sql="select * from member";
			try{
				Class.forName("org.mariadb.jdbc.Driver");
				conn=DriverManager.getConnection(url,db_id,db_pw);
				stmt=conn.createStatement();
				rs=stmt.executeQuery(sql);
				
		%>
				<table>
					<tr>
						<th>num</th>
						<th>id</th>
						<th>pwd</th>
						<th>email</th>
						<th>admin</th>
					</tr>
				
		<%	
				while(rs.next()){
					String num=rs.getString("num");
					String id=rs.getString("id");
					String pwd=rs.getString("pwd");
					String email=rs.getString("email");
					String admin=rs.getString("admin");
		%>
					<tr>
						<td><%=num %></td>
						<td><%=id %></td>
						<td><%=pwd %></td>
						<td><%=email %></td>
						<td><%=admin %></td>
					</tr>
				
		<%		
				}
		%>
				</table>
		<%
				out.print("<h1>접속 이상 없음!</h1>");
			}catch(Exception e){
				out.print("<h1>접속 중 오류 발생 : "+e+"</h1>");
			}finally{
				try{
					if(rs!=null)rs.close();
					if(stmt!=null)stmt.close();
					if(conn!=null)conn.close();
				}catch(Exception ex){
					out.print("<h1>접속 해제중 오류 발생 : "+ex+"</h1>");
				}
			}
			
		%>
	</body>
</html>