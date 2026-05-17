<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head><title>Бюро знахідок</title></head>
<body>
<h2>Пошук знахідок</h2>
<form action="items" method="get">
    <input type="text" name="query" placeholder="Ключове слово...">
    <button type="submit">Шукати</button>
</form>

<h2>Додати нову знахідку</h2>
<form action="items" method="post">
    Назва: <input type="text" name="title" required><br>
    Опис: <textarea name="description"></textarea><br>
    Ключові слова: <input type="text" name="keywords"><br>
    Контакти: <input type="text" name="contactInfo"><br>
    <button type="submit">Зберегти</button>
</form>

<h2>Список знахідок</h2>
<table border="1">
    <tr>
        <th>Назва</th>
        <th>Опис</th>
        <th>Контакти</th>
        <th>Дія</th>
    </tr>
    <c:forEach var="item" items="${items}">
        <tr>
            <td>${item.title}</td>
            <td>${item.description}</td>
            <td>${item.contactInfo}</td>
            <td><a href="items?action=delete&id=${item.id}">Видалити</a></td>
        </tr>
    </c:forEach>
</table>
</body>
</html>