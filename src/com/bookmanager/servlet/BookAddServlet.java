package com.bookmanager.servlet;

import com.bookmanager.dao.BookDAO;
import com.bookmanager.entity.Book;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.text.SimpleDateFormat;

@WebServlet("/book-add")
public class BookAddServlet extends HttpServlet {
    private BookDAO bookDAO = new BookDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.getRequestDispatcher("/book-add.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            req.setCharacterEncoding("UTF-8");

            String bookName = req.getParameter("bookName");
            String author = req.getParameter("author");
            String publisher = req.getParameter("publisher");
            BigDecimal price = new BigDecimal(req.getParameter("price"));
            java.util.Date publishDate = new SimpleDateFormat("yyyy-MM-dd")
                    .parse(req.getParameter("publishDate"));
            String isbn = req.getParameter("isbn");

            Book book = new Book(bookName, author, publisher, price, publishDate, isbn);
            boolean success = bookDAO.add(book);

            if (success) {
                resp.sendRedirect(req.getContextPath() + "/book-list?msg=add_success");
            } else {
                resp.sendRedirect(req.getContextPath() + "/book-add?error=1");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/book-add?error=1");
        }
    }
}
