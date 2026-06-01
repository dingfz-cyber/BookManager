<%--
  Created by IntelliJ IDEA.
  User: 丁福珍
  Date: 2026/3/18
  Time: 14:54
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.text.SimpleDateFormat" %>
<%@ page import="com.bookmanager.entity.Book" %>
<html>
<head>
    <title>修改图书</title>
    <style>
        body { font-family: 'Microsoft YaHei', sans-serif; margin: 20px; background-color: #f5f5f5; }
        .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { color: #333; border-bottom: 2px solid #2196F3; padding-bottom: 10px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; color: #666; font-weight: bold; }
        input[type="text"], input[type="number"], input[type="date"], select {
            width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box;
        }
        .btn-submit { background: #2196F3; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; width: 100%; font-size: 16px; }
        .btn-submit:hover { background: #0b7dda; }
        .btn-back { display: inline-block; background: #666; color: white; padding: 8px 15px; text-decoration: none; border-radius: 4px; margin-bottom: 20px; }
        .btn-back:hover { background: #555; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 4px; margin-bottom: 20px; }
    </style>
</head>
<body>
<div class="container">
    <a href="${pageContext.request.contextPath}/book-list" class="btn-back">← 返回列表</a>
    <h1>✏️ 修改图书</h1>

    <%
        String error = request.getParameter("error");
        if ("1".equals(error)) {
            out.println("<div class='error'>❌ 修改失败，请重试！</div>");
        }

        Book book = (Book) request.getAttribute("book");
        if (book == null) {
            out.println("<div class='error'>❌ 图书不存在！</div>");
            return;
        }

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String publishDate = book.getPublishDate() != null ?
                sdf.format(book.getPublishDate()) : "";
    %>

    <form action="${pageContext.request.contextPath}/book-edit" method="post">
        <input type="hidden" name="id" value="<%= book.getId() %>">

        <div class="form-group">
            <label>书名 *</label>
            <input type="text" name="bookName" value="<%= book.getBookName() %>" required>
        </div>

        <div class="form-group">
            <label>作者 *</label>
            <input type="text" name="author" value="<%= book.getAuthor() %>" required>
        </div>

        <div class="form-group">
            <label>出版社</label>
            <input type="text" name="publisher" value="<%= book.getPublisher() != null ? book.getPublisher() : "" %>">
        </div>

        <div class="form-group">
            <label>价格 *</label>
            <input type="number" step="0.01" name="price" value="<%= book.getPrice() %>" required>
        </div>

        <div class="form-group">
            <label>出版日期 *</label>
            <input type="date" name="publishDate" value="<%= publishDate %>" required>
        </div>

        <div class="form-group">
            <label>ISBN</label>
            <input type="text" name="isbn" value="<%= book.getIsbn() != null ? book.getIsbn() : "" %>">
        </div>

        <div class="form-group">
            <label>状态</label>
            <select name="status">
                <option value="1" <%= book.getStatus() == 1 ? "selected" : "" %>>可借</option>
                <option value="0" <%= book.getStatus() == 0 ? "selected" : "" %>>已借出</option>
            </select>
        </div>

        <button type="submit" class="btn-submit">✅ 保存修改</button>
    </form>
</div>
</body>
</html>
