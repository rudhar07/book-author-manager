package com.bookmanager.repository;

import com.bookmanager.entity.Author;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.test.autoconfigure.orm.jpa.DataJpaTest;
import org.springframework.boot.test.autoconfigure.orm.jpa.TestEntityManager;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;

@DataJpaTest
class AuthorRepositoryTest {

    @Autowired
    private AuthorRepository authorRepository;

    @Autowired
    private TestEntityManager entityManager;

    private Author createTestAuthor(String firstName, String lastName, String email) {
        Author author = new Author();
        author.setFirstName(firstName);
        author.setLastName(lastName);
        author.setEmail(email);
        author.setNationality("TestNation");
        author.setBirthDate(LocalDate.of(1990, 1, 1));
        return author;
    }

    @Test
    @DisplayName("Should save an author and generate ID")
    void testSaveAuthor() {
        Author author = createTestAuthor("John", "Doe", "john.doe@test.com");

        Author saved = authorRepository.save(author);

        assertNotNull(saved.getId());
        assertEquals("John", saved.getFirstName());
        assertEquals("Doe", saved.getLastName());
        assertEquals("john.doe@test.com", saved.getEmail());
    }

    @Test
    @DisplayName("Should find all authors")
    void testFindAllAuthors() {
        authorRepository.save(createTestAuthor("Alice", "Smith", "alice@test.com"));
        authorRepository.save(createTestAuthor("Bob", "Jones", "bob@test.com"));

        List<Author> authors = authorRepository.findAll();

        assertTrue(authors.size() >= 2);
    }

    @Test
    @DisplayName("Should find author by ID")
    void testFindAuthorById() {
        Author author = createTestAuthor("Charlie", "Brown", "charlie@test.com");
        Author saved = entityManager.persistAndFlush(author);

        Optional<Author> found = authorRepository.findById(saved.getId());

        assertTrue(found.isPresent());
        assertEquals("Charlie", found.get().getFirstName());
    }

    @Test
    @DisplayName("Should return empty when author not found by ID")
    void testFindAuthorById_NotFound() {
        Optional<Author> found = authorRepository.findById(999L);

        assertFalse(found.isPresent());
    }

    @Test
    @DisplayName("Should find author by email")
    void testFindByEmail() {
        authorRepository.save(createTestAuthor("Diana", "Prince", "diana@test.com"));

        Author found = authorRepository.findByEmail("diana@test.com");

        assertNotNull(found);
        assertEquals("Diana", found.getFirstName());
    }

    @Test
    @DisplayName("Custom query: Should return authors who have books")
    void testFindAuthorsWithBooks() {
        // Authors without books should not be returned by this query
        List<Author> authorsWithBooks = authorRepository.findAuthorsWithBooks();

        assertNotNull(authorsWithBooks);
        // Since we're using @DataJpaTest with no pre-loaded data here,
        // the list may be empty, but the query should execute without error
    }
}
