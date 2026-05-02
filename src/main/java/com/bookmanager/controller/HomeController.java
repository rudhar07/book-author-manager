package com.bookmanager.controller;

import com.bookmanager.service.BookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class HomeController {

    private final BookService bookService;

    @Autowired
    public HomeController(BookService bookService) {
        this.bookService = bookService;
    }

    @GetMapping("/")
    public String home() {
        return "home";
    }

    /**
     * Displays the inner join results — books with their associated authors.
     * Uses the custom JPQL query from BookRepository.
     */
    @GetMapping("/books-authors")
    public String booksWithAuthors(Model model) {
        model.addAttribute("booksWithAuthors", bookService.getBooksWithAuthors());
        return "books-authors";
    }
}
