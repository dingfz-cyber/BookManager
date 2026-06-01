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

@WebServlet("/book-edit")
public class BookEditServlet extends HttpServlet {
    private BookDAO bookDAO = new BookDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        Book book = bookDAO.findById(id);
        req.setAttribute("book", book);
        req.getRequestDispatcher("/book-edit.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        try {
            req.setCharacterEncoding("UTF-8");

            int id = Integer.parseInt(req.getParameter("id"));
            String bookName = req.getParameter("bookName");
            String author = req.getParameter("author");
            String publisher = req.getParameter("publisher");
            BigDecimal price = new BigDecimal(req.getParameter("price"));
            java.util.Date publishDate = new SimpleDateFormat("yyyy-MM-dd")
                    .parse(req.getParameter("publishDate"));
            String isbn = req.getParameter("isbn");
            int status = Integer.parseInt(req.getParameter("status"));

            Book book = new Book();
            book.setId(id);
            book.setBookName(bookName);
            book.setAuthor(author);
            book.setPublisher(publisher);
            book.setPrice(price);
            book.setPublishDate(publishDate);
            book.setIsbn(isbn);
            book.setStatus(status);

            boolean success = bookDAO.update(book);

            if (success) {
                resp.sendRedirect(req.getContextPath() + "/book-list?msg=update_success");
            } else {
                resp.sendRedirect(req.getContextPath() + "/book-edit?id=" + id + "&error=1");
            }
        } catch (Exception e) {
            e.printStackTrace();
            resp.sendRedirect(req.getContextPath() + "/book-list?error=1");
        }
    }
}