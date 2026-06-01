<%--
  Created by IntelliJ IDEA.
  User: 丁福珍
  Date: 2026/3/18
  Time: 14:54
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>新增图书</title>
    <style>
        body { font-family: 'Microsoft YaHei', sans-serif; margin: 20px; background-color: #f5f5f5; }
        .container { max-width: 600px; margin: 0 auto; background: white; padding: 30px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { color: #333; border-bottom: 2px solid #4CAF50; padding-bottom: 10px; }
        .form-group { margin-bottom: 15px; }
        label { display: block; margin-bottom: 5px; color: #666; font-weight: bold; }
        input[type="text"], input[type="number"], input[type="date"] {
            width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 4px; box-sizing: border-box;
        }
        .btn-submit { background: #4CAF50; color: white; padding: 12px 20px; border: none; border-radius: 4px; cursor: pointer; width: 100%; font-size: 16px; }
        .btn-submit:hover { background: #45a049; }
        .btn-back { display: inline-block; background: #666; color: white; padding: 8px 15px; text-decoration: none; border-radius: 4px; margin-bottom: 20px; }
        .btn-back:hover { background: #555; }
        .error { background: #f8d7da; color: #721c24; padding: 10px; border-radius: 4px; margin-bottom: 20px; }
    </style>
</head>
<body>
<div class="container">
    <a href="${pageContext.request.contextPath}/book-list" class="btn-back">← 返回列表</a>
    <h1>📖 新增图书</h1>

    <%
        String error = request.getParameter("error");
        if ("1".equals(error)) {
            out.println("<div class='error'>❌ 添加失败，请检查输入后重试！</div>");
        }
    %>

    <form action="${pageContext.request.contextPath}/book-add" method="post">
        <div class="form-group">
            <label>书名 *</label>
            <input type="text" name="bookName" required placeholder="请输入书名">
        </div>
        <div class="form-group">
            <label>作者 *</label>
            <input type="text" name="author" required placeholder="请输入作者">
        </div>
        <div class="form-group">
            <label>出版社</label>
            <input type="text" name="publisher" placeholder="请输入出版社">
        </div>
        <div class="form-group">
            <label>价格 *</label>
            <input type="number" step="0.01" name="price" required placeholder="0.00">
        </div>
        <div class="form-group">
            <label>出版日期 *</label>
            <input type="date" name="publishDate" required>
        </div>
        <div class="form-group">
            <label>ISBN</label>
            <input type="text" name="isbn" placeholder="请输入ISBN编号">
        </div>
        <button type="submit" class="btn-submit">✅ 提交保存</button>
    </form>
</div>
</body>
</html>
