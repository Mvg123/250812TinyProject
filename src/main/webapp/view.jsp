<%@page import="dto.TinyDTO"%>
<%@page import="java.util.List"%>
<%@page import="dao.TinyDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*, javax.sql.*" %>
<%
String numstr = request.getParameter("num");
int num = Integer.parseInt(numstr);
TinyDAO dao = new TinyDAO();
List<TinyDTO> list = dao.selectList();
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
for (TinyDTO dto : list){
	if (dto.getNum() == num){
%>
<form action="upd.jsp">
<input type="hidden" name ="num" value="<%=num %>"/>
<input type="text" name = "content" value="<%=dto.getContent() %>" />
<input type="submit" value="수정"/>
</form>
<button type="button" onclick="location.href='delete.jsp?num=<%=num%>'">삭제</button>
<%
	}
}
%>
</body>
</html>