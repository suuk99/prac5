<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>header</title>
<style>
	body {
		margin: 0;
		padding: 0;
	}
	header {
		background: darkblue;
		padding: 10px;
		color: white;
		text-align: center;
	}
	nav {
		background: blue;
		padding: 0.1px;
	}
	ul li {
		display: inline-block;
		list-style: none;
	}
	ul li a {
		color: white;
		margin-right: 40px;
		text-decoration: none;
		font-size: 1.1rem;
		font-weight: bold;
	}
</style>
</head>
<body>
<header>
	<h1>주차관제 프로그램 ver 2023-01</h1>
</header>
<nav>
	<ul>
		<li><a href="in.jsp">차량입차</a></li>
		<li><a href="select.jsp">차량조회</a></li>
		<li><a href="out.jsp">차량출차</a></li>
		<li><a href="index.jsp">홈으로</a></li>
	</ul>
</nav>
</body>
</html>