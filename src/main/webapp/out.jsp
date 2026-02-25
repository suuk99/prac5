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
<title>차량출차</title>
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
		let departure_time = document.form.departure_time;
		
		if (car_number.value == 0) {
			alert("차량번호가 선택되지 않았습니다.");
			car_number.focus();
			return;
		}
		if (departure_time.value.length == 0) {
			alert("출차시간이 입력되지 않았습니다.");
			departure_time.focus();
			return;
		}
		
		alert("출차정보가 정상적으로 입력되었습니다.");
		document.form.submit();
	}
</script>
</head>
<body>
<%@include file ="header.jsp" %>
<section>
	<h2>차량출차</h2>
	<form method="post" name="form" action="out.jsp">
	<table border="1">
		<tr>
			<th>차량번호</th>
			<td class="width350">
				<select name="car_number" onchange="this.form.submit()">
					<option value="0">차량번호</option>
<%
	request.setCharacterEncoding("utf-8");
	Connection conn = null;
	PreparedStatement pstmt = null;
	ResultSet rs = null;
	String owner_name = "";
	
	try {
		conn = DB.getConnection();
		String sql = "SELECT car_number FROM tbl_car_202301";
		pstmt = conn.prepareStatement(sql);
		rs = pstmt.executeQuery();
		
		String car_number = request.getParameter("car_number");
		String departure = request.getParameter("departure_time");
		while (rs.next()) {
			String carNum = rs.getString("car_number");
%>
		<option value="<%= carNum %>"
            <%= carNum.equals(car_number) ? "selected" : "" %>>
            <%= carNum %>
        </option>
<% 
		}

		if (car_number != null && !car_number.equals("0")) {

		    String sql2 = "SELECT owner_name FROM tbl_car_202301 WHERE car_number = ?";
		    pstmt = conn.prepareStatement(sql2);
		    pstmt.setString(1, car_number);
		    rs = pstmt.executeQuery();

		    if (rs.next()) {
		    	owner_name = rs.getString("owner_name");
		    }
		}
		
	    if (departure != null && departure.length() > 0 && 
	    		car_number != null && !car_number.equals("0")) {

	            String sql3 = "UPDATE tbl_parking_202301 SET departure_time = ? WHERE car_number = ?";
	            pstmt = conn.prepareStatement(sql3);
	            pstmt.setString(1, departure);
	            pstmt.setString(2, car_number);
	            pstmt.executeUpdate();

	            response.sendRedirect("index.jsp");
	            return;
	    }

	} catch (Exception e) {
		e.printStackTrace();
	}
%>
				</select>
			</td>
		</tr>
		<tr>
			<th>차량주인</th>
			<td><input type="text" name="owner_name" value="<%= owner_name %>" readonly></td>
		</tr>
		<tr>
			<th>출차시간</th>
			<td><input type="text" name="departure_time"> 예)22:03</td>
		</tr>
		<tr>
			<th colspan="2">
				<input type="button" value="출차등록" onclick="insert()">
				<input type="reset" value="다시쓰기">
			</th>
		</tr>
	</table>
	</form>
</section>
<%@include file ="footer.jsp" %>
</body>
</html>