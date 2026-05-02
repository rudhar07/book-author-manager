package com.bookmanager.controller;

import com.bookmanager.entity.Author;
import com.bookmanager.service.AuthorService;
import jakarta.validation.Valid;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

@Controller
@RequestMapping("/authors")
public class AuthorController {

    private final AuthorService authorService;

    @Autowired
    public AuthorController(AuthorService authorService) {
        this.authorService = authorService;
    }

    /**
     * READ: Display list of all authors.
     */
    @GetMapping
    public String listAuthors(Model model) {
        model.addAttribute("authors", authorService.getAllAuthors());
        return "author-list";
    }

    /**
     * CREATE: Show form to add a new author.
     */
    @GetMapping("/new")
    public String showCreateForm(Model model) {
        model.addAttribute("author", new Author());
        model.addAttribute("pageTitle", "Add New Author");
        return "author-form";
    }

    /**
     * CREATE: Handle form submission to save a new author.
     * Handles DataIntegrityViolationException for duplicate email.
     */
    @PostMapping("/save")
    public String saveAuthor(@Valid @ModelAttribute("author") Author author,
                             BindingResult bindingResult,
                             Model model,
                             RedirectAttributes redirectAttributes) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("pageTitle", "Add New Author");
            return "author-form";
        }
        try {
            authorService.saveAuthor(author);
            redirectAttributes.addFlashAttribute("successMessage", "Author created successfully!");
            return "redirect:/authors";
        } catch (DataIntegrityViolationException e) {
            model.addAttribute("pageTitle", "Add New Author");
            model.addAttribute("errorMessage",
                    "An author with this email already exists. Please use a different email.");
            return "author-form";
        }
    }

    /**
     * UPDATE: Show form pre-populated with existing author data.
     */
    @GetMapping("/edit/{id}")
    public String showEditForm(@PathVariable Long id, Model model) {
        Author author = authorService.getAuthorById(id);
        model.addAttribute("author", author);
        model.addAttribute("pageTitle", "Edit Author");
        return "author-form";
    }

    /**
     * UPDATE: Handle form submission to update an existing author.
     * Handles DataIntegrityViolationException for duplicate email.
     */
    @PostMapping("/update/{id}")
    public String updateAuthor(@PathVariable Long id,
                               @Valid @ModelAttribute("author") Author author,
                               BindingResult bindingResult,
                               Model model,
                               RedirectAttributes redirectAttributes) {
        if (bindingResult.hasErrors()) {
            model.addAttribute("pageTitle", "Edit Author");
            return "author-form";
        }
        try {
            authorService.updateAuthor(id, author);
            redirectAttributes.addFlashAttribute("successMessage", "Author updated successfully!");
            return "redirect:/authors";
        } catch (DataIntegrityViolationException e) {
            model.addAttribute("pageTitle", "Edit Author");
            model.addAttribute("errorMessage",
                    "An author with this email already exists. Please use a different email.");
            return "author-form";
        }
    }
}
