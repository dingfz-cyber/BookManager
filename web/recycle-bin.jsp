<%--
  Created by IntelliJ IDEA.
  User: 丁福珍
  Date: 2026/4/16
  Time: 15:30
  To change this template use File | Settings | File Templates.
--%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.List" %>
<%@ page import="com.bookmanager.entity.Book" %>
<%@ page import="com.bookmanager.entity.User" %>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
    boolean isAdmin = "admin".equals(user.getRole());
%>
<html>
<head>
    <title>回收站 - 图书管理系统</title>
    <style>
        body { font-family: 'Microsoft YaHei', sans-serif; margin: 20px; background-color: #f5f5f5; }
        .container { max-width: 1200px; margin: 0 auto; background: white; padding: 20px; border-radius: 8px; }
        h1 { color: #333; border-bottom: 2px solid #f44336; padding-bottom: 10px; }
        .btn-back { background: #666; color: white; padding: 8px 15px; text-decoration: none; border-radius: 4px; }
        table { width: 100%; border-collapse: collapse; margin-top: 20px; }
        th { background: #f44336; color: white; padding: 12px; text-align: left; }
        td { padding: 10px; border-bottom: 1px solid #ddd; }
        .btn-restore { background: #4CAF50; color: white; padding: 5px 10px; text-decoration: none; border-radius: 3px; }
        .btn-delete { background: #f44336; color: white; padding: 5px 10px; text-decoration: none; border-radius: 3px; margin-left: 5px; }
        .msg { padding: 10px; margin: 10px 0; border-radius: 4px; }
        .success { background: #d4edda; color: #155724; }
        .error { background: #f8d7da; color: #721c24; }
    </style>
</head>
<body>
<div class="container">
    <a href="${pageContext.request.contextPath}/book-list" class="btn-back">← 返回图书列表</a>
    <h1>🗑️ 回收站</h1>

    <%
        String msg = request.getParameter("msg");
        if ("restore_success".equals(msg)) out.println("<div class='msg success'>✅ 恢复成功！</div>");
        else if ("batch_restore_success".equals(msg)) out.println("<div class='msg success'>✅ 批量恢复成功！</div>");
        else if ("permanent_delete_success".equals(msg)) out.println("<div class='msg success'>✅ 彻底删除成功！</div>");
        else if ("batch_permanent_delete_success".equals(msg)) out.println("<div class='msg success'>✅ 批量彻底删除成功！</div>");
        else if (request.getParameter("error") != null) out.println("<div class='msg error'>❌ 操作失败，请重试！</div>");
    %>

    <form id="batchForm" method="post">
        <table>
            <thead>
            <tr>
                <th><input type="checkbox" id="selectAll"></th>
                <th>书名</th>
                <th>作者</th>
                <th>删除时间</th>
                <th>操作</th>
            </tr>
            </thead>
            <tbody>
            <%
                List<Book> deletedBooks = (List<Book>) request.getAttribute("deletedBooks");
                if (deletedBooks != null && !deletedBooks.isEmpty()) {
                    for (Book book : deletedBooks) {
            %>
            <tr>
                <td><input type="checkbox" name="bookIds" value="<%= book.getId() %>"></td>
                <td><%= book.getBookName() %></td>
                <td><%= book.getAuthor() %></td>
                <td><%= book.getDeletedTime() %></td>
                <td>
                    <a href="${pageContext.request.contextPath}/restore?id=<%= book.getId() %>" class="btn-restore" onclick="return confirm('恢复该书？')">恢复</a>
                    <a href="${pageContext.request.contextPath}/permanent-delete?id=<%= book.getId() %>" class="btn-delete" onclick="return confirm('彻底删除？不可恢复！')">彻底删除</a>
                </td>
            </tr>
            <%
                }
            } else {
            %>
            <tr><td colspan="5" style="text-align:center">回收站为空</td></tr>
            <%
                }
            %>
            </tbody>
        </table>
        <div style="margin-top: 20px;">
            <button type="button" id="batchRestoreBtn" class="btn-restore">批量恢复</button>
            <button type="button" id="batchPermanentDeleteBtn" class="btn-delete">批量彻底删除</button>
        </div>
    </form>
</div>

<script>
    document.getElementById('selectAll').onclick = function() {
        var checkboxes = document.getElementsByName('bookIds');
        for (var i = 0; i < checkboxes.length; i++) checkboxes[i].checked = this.checked;
    };
    document.getElementById('batchRestoreBtn').onclick = function() {
        var checkboxes = document.getElementsByName('bookIds');
        var selected = [];
        for (var i = 0; i < checkboxes.length; i++) if (checkboxes[i].checked) selected.push(checkboxes[i].value);
        if (selected.length === 0) { alert('请至少选择一项'); return; }
        if (confirm('确定要恢复选中的 ' + selected.length + ' 本书吗？')) {
            var form = document.createElement('form');
            form.method = 'POST';
            form.action = '${pageContext.request.contextPath}/batch-restore';
            for (var i = 0; i < selected.length; i++) {
                var input = document.createElement('input');
                input.type = 'hidden';
                input.name = 'bookIds';
                input.value = selected[i];
                form.appendChild(input);
            }
            document.body.appendChild(form);
            form.submit();
        }
    };
    document.getElementById('batchPermanentDeleteBtn').onclick = function() {
        var checkboxes = document.getElementsByName('bookIds');
        var selected = [];
        for (var i = 0; i < checkboxes.length; i++) if (checkboxes[i].checked) selected.push(checkboxes[i].value);
        if (selected.length === 0) { alert('请至少选择一项'); return; }
        if (confirm('彻底删除后无法恢复！确定要删除选中的 ' + selected.length + ' 本书吗？')) {
            var form = document.createElement('form');
            form.method = 'POST';
            form.action = '${pageContext.request.contextPath}/batch-permanent-delete';
            for (var i = 0; i < selected.length; i++) {
                var input = document.createElement('input');
                input.type = 'hidden';
                input.name = 'bookIds';
                input.value = selected[i];
                form.appendChild(input);
            }
            document.body.appendChild(form);
            form.submit();
        }
    };
</script>
</body>
</html>