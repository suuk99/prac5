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
<title>차량입차</title>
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
	.width350 {
		width: 350px;
	}
</style>
<script>
	function insert() {
		let car_number = document.form.car_number;
		let owner_name = document.form.owner_name;
		let location = document.form.location;
		let entrance_time = document.form.entrance_time;
		
		if (car_number.value.length == 0) {
			alert("차랑번호가 입력되지 않았습니다.");
			car_number.focus();
			return;
		}
		if (owner_name.value.length == 0) {
			alert("차량주인이 입력되지 않았습니다.");
			owner_name.focus();
			return;
		}
		if (location.value.length == 0) {
			alert("주차위치가 선택되지 않았습니다.");
			location.focus();
			return;
		}
		if (entrance_time.value.length == 0) {
			alert("입차시간이 입력되지 않았습니다.");
			entrance_time.focus();
			return;
		}
		
		alert("주차등록이 정상적으로 등록되었습니다!");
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
			
			String sql = "INSERT INTO tbl_parking_202301 (car_number, location, entrance_time) VALUES (?,?,?)";
			pstmt = conn.prepareStatement(sql);
			
			pstmt.setString(1, request.getParameter("car_number"));
			pstmt.setString(2, request.getParameter("location"));
			pstmt.setString(3, request.getParameter("entrance_time"));
			pstmt.executeUpdate();
			
			String sql2 = "INSERT INTO tbl_car_202301 (car_number, owner_name) VALUES (?,?)";
			pstmt = conn.prepareStatement(sql2);
			
			pstmt.setString(1, request.getParameter("car_number"));
			pstmt.setString(2, request.getParameter("owner_name"));
			pstmt.executeUpdate();
			
			response.sendRedirect("index.jsp");
			return;
		} catch (Exception e) {
			e.printStackTrace();
		}
	}
%>
<section>
	<h2>차량입차</h2>
	<form method="post" name="form" action="in.jsp">
	<table border="1">
		<tr>
			<th>차량번호</th>
			<td class="width350"><input type="text" name="car_number"> 예)22가1111</td>
		</tr>
		<tr>
			<th>차량주인</th>
			<td><input type="text" name="owner_name"> 예)백선수</td>
		</tr>
		<tr>
			<th>주차위치</th>
			<td>
				<input type="radio" name="location" value="1" checked>A001
				<input type="radio" name="location" value="2">A002
				<input type="radio" name="location" value="3">A003
				<input type="radio" name="location" value="4">A004
				<input type="radio" name="location" value="5">A005
			</td>
		</tr>
		<tr>
			<th>입차시간</th>
			<td><input type="text" name="entrance_time"> 예)22:22</td>
		</tr>
		<tr>
			<th colspan="2">
				<input type="button" value="입차등록" onclick="insert()">
				<input type="reset" value="다시쓰기">
			</th>
		</tr>
	</table>
	</form>
</section>
<%@include file ="footer.jsp" %>
</body>
</html>