<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<html>
<head>
    <title>Бюро знахідок</title>
    <style>
        body { font-family: sans-serif; margin: 20px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th, td { border: 1px solid #ddd; padding: 8px; text-align: left; }
        th { background-color: #f4f4f4; }
        .form-section { background: #f9f9f9; padding: 15px; border-radius: 5px; }
    </style>
</head>
<body>
<h1>Бюро знахідок</h1>

<div class="form-section">
    <h3>Додати нову знахідку</h3>
    <form action="items" method="post">
        <input type="text" name="title" placeholder="Що знайшли?" required>
        <input type="text" name="keywords" placeholder="Ключові слова">
        <input type="text" name="contactInfo" placeholder="Ваші контакти">
        <br><br>
        <textarea name="description" placeholder="Опис знахідки" rows="3" style="width: 100%"></textarea>
        <br><br>
        <button type="submit">Опублікувати</button>
    </form>
</div>

<hr>

<h3>Пошук</h3>
<form action="items" method="get">
    <input type="text" name="query" placeholder="Шукати за назвою...">
    <button type="submit">Знайти</button>
    <a href="items">Скинути</a>
</form>

<table>
    <tr>
        <th>Назва</th>
        <th>Опис</th>
        <th>Ключові слова</th>
        <th>Контакти</th>
        <th>Дія</th>
    </tr>
    <c:forEach var="item" items="${items}">
        <tr>
            <td>${item.title}</td>
            <td>${item.description}</td>
            <td>${item.keywords}</td>
            <td>${item.contactInfo}</td>
            <td>
                <a href="items?action=delete&id=${item.id}" onclick="return confirm('Видалити?')">Видалити</a>
            </td>
        </tr>
    </c:forEach>
</table>
</body>
</html>