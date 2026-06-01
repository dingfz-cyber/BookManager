<%--
  Created by IntelliJ IDEA.
  User: 丁福珍
  Date: 2026/3/18
  Time: 14:53
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.bookmanager.entity.Book" %>
<html>
<head>
    <title>图书管理系统 - 列表展示</title>
    <style>
        body { font-family: 'Microsoft YaHei', sans-serif; margin: 20px; background-color: #f5f5f5; }
        .container { max-width: 1200px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; box-shadow: 0 2px 10px rgba(0,0,0,0.1); }
        h1 { color: #333; border-bottom: 2px solid #4CAF50; padding-bottom: 10px; }
        .btn-add { display: inline-block; background: #4CAF50; color: white; padding: 10px 20px; text-decoration: none; border-radius: 4px; margin: 20px 0; }
        .btn-add:hover { background: #45a049; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th { background: #4CAF50; color: white; padding: 12px; text-align: left; }
        td { padding: 10px; border-bottom: 1px solid #ddd; }
        tr:hover { background-color: #f9f9f9; }
        .btn-edit { background: #2196F3; color: white; padding: 5px 10px; text-decoration: none; border-radius: 3px; }
        .btn-delete { background: #f44336; color: white; padding: 5px 10px; text-decoration: none; border-radius: 3px; margin-left: 5px; }
        .btn-edit:hover { background: #0b7dda; }
        .btn-delete:hover { background: #da190b; }
        .msg { padding: 10px; margin: 10px 0; border-radius: 4px; }
        .success { background: #d4edda; color: #155724; border: 1px solid #c3e6cb; }
        .error { background: #f8d7da; color: #721c24; border: 1px solid #f5c6cb; }
        .status-badge { padding: 3px 8px; border-radius: 12px; font-size: 12px; }
        .status-available { background: #d4edda; color: #155724; }
        .status-borrowed { background: #f8d7da; color: #721c24; }
    </style>
</head>
<body>
<div class="container">
    <h1>📚 图书管理系统</h1>

    <%
        String msg = request.getParameter("msg");
        if ("add_success".equals(msg)) {
            out.println("<div class='msg success'>✅ 图书添加成功！</div>");
        } else if ("update_success".equals(msg)) {
            out.println("<div class='msg success'>✅ 图书修改成功！</div>");
        } else if ("delete_success".equals(msg)) {
            out.println("<div class='msg success'>✅ 图书删除成功！</div>");
        } else if (request.getParameter("error") != null) {
            out.println("<div class='msg error'>❌ 操作失败，请重试！</div>");
        }
    %>

    <a href="${pageContext.request.contextPath}/book-add" class="btn-add">➕ 新增图书</a>

    <table>
        <thead>
        <tr>
            <th>ID</th>
            <th>书名</th>
            <th>作者</th>
            <th>出版社</th>
            <th>价格</th>
            <th>出版日期</th>
            <th>ISBN</th>
            <th>状态</th>
            <th>操作</th>
        </tr>
        </thead>
        <tbody>
        <%
            List<Book> bookList = (List<Book>) request.getAttribute("bookList");
            if (bookList != null && !bookList.isEmpty()) {
                for (Book book : bookList) {
        %>
        <tr>
            <td><%= book.getId() %></td>
            <td><%= book.getBookName() %></td>
            <td><%= book.getAuthor() %></td>
            <td><%= book.getPublisher() %></td>
            <td>￥<%= book.getPrice() %></td>
            <td><%= book.getPublishDate() %></td>
            <td><%= book.getIsbn() %></td>
            <td>
                        <span class="status-badge <%= book.getStatus() == 1 ? "status-available" : "status-borrowed" %>">
                            <%= book.getStatus() == 1 ? "可借" : "已借出" %>
                        </span>
            </td>
            <td>
                <a href="${pageContext.request.contextPath}/book-edit?id=<%= book.getId() %>"
                   class="btn-edit" onclick="return confirm('确定要修改这条记录吗？')">✏️ 修改</a>
                <a href="${pageContext.request.contextPath}/book-delete?id=<%= book.getId() %>"
                   class="btn-delete" onclick="return confirm('⚠️ 确定要删除《<%= book.getBookName() %>》吗？此操作不可恢复！')">🗑️ 删除</a>
            </td>
        </tr>
        <%
            }
        } else {
        %>
        <tr>
            <td colspan="9" style="text-align: center; padding: 30px; color: #999;">
                📭 暂无图书数据，请点击"新增图书"添加
            </td>
        </tr>
        <%
            }
        %>
        </tbody>
    </table>
</div>
</body>
</html>
