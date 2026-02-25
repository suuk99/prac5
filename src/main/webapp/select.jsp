<%@page import="java.sql.ResultSet"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.Connection"%>
<%@page import="prac.DB"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>차량조회</title>
<style>
	section {
		padding: 30px;
		height: 610px;
	}
	section h2 {
		text-align: center;	
	}
	table {
		margin-left: auto;
		margin-right: auto;
	}
	.btn {
		text-align: center;
		margin-top: 30px;
	}
</style>
<script>
	function search() {
		let car_number = document.form.car_number;
		
		if (car_number.value.length == 0) {
			alert("차량번호가 입력되지 않았습니다.");
			car_number.focus();
			return;
		}
		
		document.form.submit();
	}
</script>
</head>
<body>
<%@include file ="header.jsp" %>
<%
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	
	if (request.getMethod().equals("POST")) {
		try {
			conn = DB.getConnection();
			String sql = "SELECT p.car_number, c.car_name, c.owner_name, p.location, p.entrance_time, p.departure_time " + 
						"FROM tbl_parking_202301 AS p " + 
						"INNER JOIN tbl_car_202301 AS c " +
						"ON p.car_number = c.car_number " + 
						"WHERE p.car_number = ? ";
			pstmt = conn.prepareStatement(sql);
			pstmt.setString(1, request.getParameter("car_number"));
			rs = pstmt.executeQuery();
			
			if (rs.next()) {
%>
<section>
	<h2>차량조회</h2>
	<table border="1">
		<tr>
			<th>차량번호</th>
			<th>차량이름</th>
			<th>차량주인</th>
			<th>주차위치</th>
			<th>입차시간</th>
			<th>출차시간</th>
		</tr>
		<tr>
			<td><%= rs.getString("car_number") %></th>
			<td><%= rs.getString("car_name") %></th>
			<td><%= rs.getString("owner_name") %></th>
			<td><%= rs.getString("location") %></th>
			<td><%= rs.getString("entrance_time") %></th>
			<td><%= rs.getString("departure_time") %></th>
		</tr>
	</table>
	<div class="btn">
		<input type="button" value="돌아가기" onclick="history.back()">
	</div>
</section>
<% 
			} else {
%>
<section>
	<h2>차량정보가 존재하지 않습니다.</h2>
	<div class="btn">
		<input type="button" value="돌아가기" onclick="history.back()">
	</div>
</section>
<%	
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
	} else {
%>
<section>
	<h2>차량조회</h2>
	<form method="post" name="form" action="select.jsp">
	<table border="1">
		<tr>
			<th>차량번호를 입력하시오</th>
			<td><input type="text" name="car_number"></td>
		</tr>
		<tr>
			<th colspan="2">
				<input type="button" value="차량조회" onclick="search()">
				<input type="button" value="홈으로" onclick="location.href='index.jsp'">
			</th>
		</tr>
	</table>
	</form>
</section>
<%		
	}
%>
<%@include file ="footer.jsp" %>
</body>
</html>