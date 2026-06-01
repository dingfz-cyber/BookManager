package com.bookmanager.servlet;

import com.bookmanager.dao.BookDAO;
import com.bookmanager.entity.Book;
import com.bookmanager.entity.User;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet("/recycle-bin")
public class RecycleBinServlet extends HttpServlet {
    private BookDAO bookDAO = new BookDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession();
        User user = (User) session.getAttribute("user");
        if (user == null) {
            resp.sendRedirect(req.getContextPath() + "/login.jsp");
            return;
        }

        List<Book> deletedBooks = bookDAO.findDeleted(user.getId(), user.getRole());
        req.setAttribute("deletedBooks", deletedBooks);
        req.setAttribute("isAdmin", user.isAdmin());
        req.getRequestDispatcher("/recycle-bin.jsp").forward(req, resp);
    }
}