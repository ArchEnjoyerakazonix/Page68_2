<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="My_Package.Student" %>
<%@ page import="My_Package.StudentDAO" %>
<%@ page import="java.io.File" %>
<%
    if ("POST".equals(request.getMethod())) {

        Student student = new Student();
        student.setName(request.getParameter("name"));
        student.setSurName(request.getParameter("surName"));
        student.setPhoneNumber(request.getParameter("phoneNumber"));
        student.setAge(Integer.parseInt(request.getParameter("age")));
        student.setAddress(request.getParameter("address"));
        student.setJava(Integer.parseInt(request.getParameter("java")));
        student.setEnglish(Integer.parseInt(request.getParameter("english")));
        student.setPhp(Integer.parseInt(request.getParameter("php")));
        student.setImage(request.getParameter("image"));

        new StudentDAO().insert(student);
        response.sendRedirect("index.jsp?");
        return;
    }

    String[] images = new File(application.getRealPath("/image")).list();
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ավելացնել ՈՒսանող</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<header class="header">
    <div class="container">
        <a class="logo" href="index.jsp">ՈՒսանող</a>
    </div>
</header>

<main class="container">
    <h1>Ավելացնել ՈՒսանող</h1>

    <form class="card form" method="post" action="add.jsp">
        <label>Անուն<input name="name" required></label>
        <label>Ազգանուն<input name="surName" required></label>
        <label>Հեռախոսահամար<input name="phoneNumber"></label>
        <label>Տարիք<input name="age" type="number" min="1" max="120" required></label>
        <label class="wide">Адрес <input name="address"></label>
        <label>Java <input name="java" type="number" min="0" max="10" required></label>
        <label>English <input name="english" type="number" min="0" max="10" required></label>
        <label>PHP <input name="php" type="number" min="0" max="10" required></label>
        <label>Նկար
            <select name="image">
                <option value=""></option>
                <% if (images != null) for (String img : images) { %>
                    <option value="<%= img %>"><%= img %></option>
                <% } %>
            </select>
        </label>

        <div class="wide buttons">
            <button class="btn btn-primary" type="submit">Ավելացնել ուսանող</button>
            <a class="btn" href="index.jsp">Վերադառնալ գլխավոր էջ</a>
        </div>
    </form>
</main>

</body>
</html>
