package com.bookmanager.servlet;

import com.bookmanager.dao.BookDAO;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/book-delete")
public class BookDeleteServlet extends HttpServlet {
    private BookDAO bookDAO = new BookDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        boolean success = bookDAO.delete(id);

        if (success) {
            resp.sendRedirect(req.getContextPath() + "/book-list?msg=delete_success");
        } else {
            resp.sendRedirect(req.getContextPath() + "/book-list?error=1");
        }
    }
}