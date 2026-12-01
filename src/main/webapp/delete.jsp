<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="My_Package.StudentDAO" %>
<%
    int id = Integer.parseInt(request.getParameter("id"));
    new StudentDAO().delete(id);
    response.sendRedirect("index.jsp?");
%>
