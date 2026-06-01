package com.bookmanager.servlet;

import com.bookmanager.dao.BookDAO;
import com.bookmanager.entity.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/book-batch-delete")
public class BookBatchDeleteServlet extends HttpServlet {
    private BookDAO bookDAO = new BookDAO();

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        String[] ids = req.getParameterValues("bookIds");
        List<Integer> idList = new ArrayList<>();
        if (ids != null) {
            for (String id : ids) {
                idList.add(Integer.parseInt(id));
            }
        }

        boolean success = bookDAO.batchSoftDelete(idList, user.getId(), user.getRole());

        if (success) {
            resp.sendRedirect(req.getContextPath() + "/book-list?msg=batch_delete_success");
        } else {
            resp.sendRedirect(req.getContextPath() + "/book-list?error=1");
        }
    }
}