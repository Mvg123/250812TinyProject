<%@page import="dto.TinyDTO"%>
<%@page import="java.util.List"%>
<%@page import="dao.TinyDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, javax.sql.*" %>
<%
String content= request.getParameter("content");
String numstr = request.getParameter("num");
int num = Integer.parseInt(numstr);
TinyDAO dao = new TinyDAO();
dao.updOne(new TinyDTO(num, content));
response.sendRedirect("tiny.jsp");
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>

</body>
</html>