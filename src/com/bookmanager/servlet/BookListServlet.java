package com.bookmanager.servlet;

import com.bookmanager.dao.BookDAO;
import com.bookmanager.entity.Book;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/book-list")
public class BookListServlet extends HttpServlet {
    private BookDAO bookDAO = new BookDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Book> bookList = bookDAO.findAll();
        request.setAttribute("bookList", bookList);
        request.getRequestDispatcher("/book-list.jsp").forward(request, response);
    }
}
