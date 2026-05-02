package com.bookmanager.service;

import com.bookmanager.entity.Author;
import com.bookmanager.exception.ResourceNotFoundException;
import com.bookmanager.repository.AuthorRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class AuthorService {

    private final AuthorRepository authorRepository;

    @Autowired
    public AuthorService(AuthorRepository authorRepository) {
        this.authorRepository = authorRepository;
    }

    public List<Author> getAllAuthors() {
        return authorRepository.findAll();
    }

    public Author getAuthorById(Long id) {
        return authorRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Author", id));
    }

    public Author saveAuthor(Author author) throws DataIntegrityViolationException {
        return authorRepository.save(author);
    }

    public Author updateAuthor(Long id, Author updatedAuthor) throws DataIntegrityViolationException {
        Author existingAuthor = getAuthorById(id);
        existingAuthor.setFirstName(updatedAuthor.getFirstName());
        existingAuthor.setLastName(updatedAuthor.getLastName());
        existingAuthor.setEmail(updatedAuthor.getEmail());
        existingAuthor.setNationality(updatedAuthor.getNationality());
        existingAuthor.setBirthDate(updatedAuthor.getBirthDate());
        return authorRepository.save(existingAuthor);
    }

    public List<Author> getAuthorsWithBooks() {
        return authorRepository.findAuthorsWithBooks();
    }
}
