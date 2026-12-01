<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="My_Package.ConnectionDB" %>
<%@ page import="My_Package.StudentDAO" %>
<%@ page import="My_Package.Student" %>
<%@ page import="java.util.List" %>
<%
    StudentDAO studentDAO = new StudentDAO();
    studentDAO.fillStudent();
    List<Student> students = studentDAO.getStudents();
    //out.println(studentDAO.printMarksAvg());
    //out.println(studentDAO.printLessThan8());
    //studentDAO.averageBubbleSort();
    //out.println(studentDAO.GreatestStudent());

    // сообщение после добавления / изменения / удаления
    String msg = request.getParameter("msg");
%>
<html>
<head>
    <meta charset="UTF-8">
    <title>Студенты</title>
    <link rel="stylesheet" href="css/style.css">
</head>
<body>

<header class="header">
    <div class="container">
        <span class="logo">ՈՒսանողներ</span>
        <a class="btn btn-primary" href="add.jsp">Insert</a>
    </div>
</header>

<main class="container">

    <p class="count">ՈՒսանողների քանակ: <b><%= students.size() %></b></p>

    <div class="card">
        <table>
            <tr>
                <th>Նկար</th>
                <th>Անուն և Ազգանուն</th>
                <th>Տարիք</th>
                <th>Հեռախոսահամար</th>
                <th>Հասցե</th>
                <th>Java</th>
                <th>English</th>
                <th>PHP</th>
                <th>Միջին գնահատական</th>
                <th></th>
            </tr>
            <% for (Student s : students) { %>
            <tr>
                <td>
                    <% if (s.getImage() != null && !s.getImage().isEmpty()) { %>
                        <img class="photo" src="image/<%= s.getImage() %>" alt="">
                    <% } else { %>
                        <div class="photo no-photo"><%= s.getName().charAt(0) %></div>
                    <% } %>
                </td>
                <td><b><%= s.getName() %> <%= s.getSurName() %></b></td>
                <td><%= s.getAge() %></td>
                <td><%= s.getPhoneNumber() %></td>
                <td><%= s.getAddress() %></td>
                <td><span class="mark <%= s.getJava() < 8 ? "low" : "" %>"><%= s.getJava() %></span></td>
                <td><span class="mark <%= s.getEnglish() < 8 ? "low" : "" %>"><%= s.getEnglish() %></span></td>
                <td><span class="mark <%= s.getPhp() < 8 ? "low" : "" %>"><%= s.getPhp() %></span></td>
                <td><b class="<%= s.average() > 9 ? "best" : "" %>"><%= String.format("%.1f", s.average()) %></b></td>
                <td class="actions">
                    <a class="btn-small" href="edit.jsp?id=<%= s.getId() %>">Update</a>
                    <a class="deleteBtn" href="delete.jsp?id=<%= s.getId() %>">Delete</a>
                </td>
            </tr>
            <% } %>
        </table>
    </div>
</main>

</body>
</html>
