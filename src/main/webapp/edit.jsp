<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="My_Package.Student" %>
<%@ page import="My_Package.StudentDAO" %>
<%@ page import="java.io.File" %>
<%
    StudentDAO studentDAO = new StudentDAO();
    int id = Integer.parseInt(request.getParameter("id"));

    if ("POST".equals(request.getMethod())) {
        Student student = new Student();
        student.setId(id);
        student.setName(request.getParameter("name"));
        student.setSurName(request.getParameter("surName"));
        student.setPhoneNumber(request.getParameter("phoneNumber"));
        student.setAge(Integer.parseInt(request.getParameter("age")));
        student.setAddress(request.getParameter("address"));
        student.setJava(Integer.parseInt(request.getParameter("java")));
        student.setEnglish(Integer.parseInt(request.getParameter("english")));
        student.setPhp(Integer.parseInt(request.getParameter("php")));
        student.setImage(request.getParameter("image"));

        studentDAO.update(student);
        response.sendRedirect("index.jsp?");
        return;
    }


    Student s = studentDAO.findById(id);
    if (s == null) {
        response.sendRedirect("index.jsp");
        return;
    }
    String[] images = new File(application.getRealPath("/image")).list();
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Student</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<header class="header">
    <div class="container">
        <a class="logo" href="index.jsp">ՈՒսանող</a>
    </div>
</header>

<main class="container">
    <h1>Update: <%= s.getName() %> <%= s.getSurName() %></h1>

    <form class="card form" method="post" action="edit.jsp?id=<%= s.getId() %>">
        <label>Անուն<input name="name" value="<%= s.getName() %>" required></label>
        <label>Ազգանուն<input name="surName" value="<%= s.getSurName() %>" required></label>
        <label>Հեռաղոսահամար<input name="phoneNumber" value="<%= s.getPhoneNumber() %>"></label>
        <label>Տարիք<input name="age" type="number" min="1" max="120" value="<%= s.getAge() %>" required></label>
        <label class="wide">Адрес <input name="address" value="<%= s.getAddress() %>"></label>
        <label>Java<input name="java" type="number" min="0" max="10" value="<%= s.getJava() %>" required></label>
        <label>English<input name="english" type="number" min="0" max="10" value="<%= s.getEnglish() %>" required></label>
        <label>PHP<input name="php" type="number" min="0" max="10" value="<%= s.getPhp() %>" required></label>
        <label>Նկար
            <select name="image">
                <option value=""></option>
                <% if (images != null) for (String img : images) { %>
                    <option value="<%= img %>" <%= img.equals(s.getImage()) ? "selected" : "" %>><%= img %></option>
                <% } %>
            </select>
        </label>

        <div class="wide buttons">
            <button class="btn btn-primary" type="submit">Պահպանել փոփոխությունները</button>
            <a class="btn" href="index.jsp">Վերադառնալ գլխավոր էջ</a>
        </div>
    </form>
</main>

</body>
</html>
