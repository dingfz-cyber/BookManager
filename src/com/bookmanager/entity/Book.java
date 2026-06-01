package com.bookmanager.entity;

import java.math.BigDecimal;
import java.util.Date;

public class Book {
    private int id;
    private String bookName;
    private String author;
    private String publisher;
    private BigDecimal price;
    private Date publishDate;
    private String isbn;
    private int status;
    private Date createTime;

    public Book() {}

    public Book(String bookName, String author, String publisher,
                BigDecimal price, Date publishDate, String isbn) {
        this.bookName = bookName;
        this.author = author;
        this.publisher = publisher;
        this.price = price;
        this.publishDate = publishDate;
        this.isbn = isbn;
        this.status = 1;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getBookName() { return bookName; }
    public void setBookName(String bookName) { this.bookName = bookName; }

    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }

    public String getPublisher() { return publisher; }
    public void setPublisher(String publisher) { this.publisher = publisher; }

    public BigDecimal getPrice() { return price; }
    public void setPrice(BigDecimal price) { this.price = price; }

    public Date getPublishDate() { return publishDate; }
    public void setPublishDate(Date publishDate) { this.publishDate = publishDate; }

    public String getIsbn() { return isbn; }
    public void setIsbn(String isbn) { this.isbn = isbn; }

    public int getStatus() { return status; }
    public void setStatus(int status) { this.status = status; }

    public Date getCreateTime() { return createTime; }
    public void setCreateTime(Date createTime) { this.createTime = createTime; }
}