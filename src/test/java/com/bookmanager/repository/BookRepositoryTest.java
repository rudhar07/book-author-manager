package com.bookmanager.repository;

import com.bookmanager.entity.Author;
import com.bookmanager.entity.Book;
import org.junit.jupiter.api.BeforeEach;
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
class BookRepositoryTest {

    @Autowired
    private BookRepository bookRepository;

    @Autowired
    private TestEntityManager entityManager;

    private Author testAuthor;

    @BeforeEach
    void setUp() {
        testAuthor = new Author();
        testAuthor.setFirstName("Test");
        testAuthor.setLastName("Author");
        testAuthor.setEmail("test.author." + System.nanoTime() + "@test.com");
        testAuthor.setNationality("TestNation");
        testAuthor.setBirthDate(LocalDate.of(1985, 5, 15));
        testAuthor = entityManager.persistAndFlush(testAuthor);
    }

    private Book createTestBook(String title, String isbn) {
        Book book = new Book();
        book.setTitle(title);
        book.setIsbn(isbn);
        book.setGenre("Test Genre");
        book.setPrice(19.99);
        book.setPublishedDate(LocalDate.of(2023, 1, 1));
        book.setAuthor(testAuthor);
        return book;
    }

    @Test
    @DisplayName("Should save a book and generate ID")
    void testSaveBook() {
        Book book = createTestBook("Test Book", "978-0-000-00001-0");

        Book saved = bookRepository.save(book);

        assertNotNull(saved.getId());
        assertEquals("Test Book", saved.getTitle());
        assertEquals("978-0-000-00001-0", saved.getIsbn());
        assertEquals(testAuthor.getId(), saved.getAuthor().getId());
    }

    @Test
    @DisplayName("Should find all books")
    void testFindAllBooks() {
        bookRepository.save(createTestBook("Book A", "978-0-000-00002-0"));
        bookRepository.save(createTestBook("Book B", "978-0-000-00003-0"));

        List<Book> books = bookRepository.findAll();

        assertTrue(books.size() >= 2);
    }

    @Test
    @DisplayName("Should find book by ID")
    void testFindBookById() {
        Book book = createTestBook("Find Me", "978-0-000-00004-0");
        Book saved = entityManager.persistAndFlush(book);

        Optional<Book> found = bookRepository.findById(saved.getId());

        assertTrue(found.isPresent());
        assertEquals("Find Me", found.get().getTitle());
    }

    @Test
    @DisplayName("Should return empty when book not found by ID")
    void testFindBookById_NotFound() {
        Optional<Book> found = bookRepository.findById(999L);

        assertFalse(found.isPresent());
    }

    @Test
    @DisplayName("Should find books by author ID")
    void testFindByAuthorId() {
        bookRepository.save(createTestBook("Author Book 1", "978-0-000-00005-0"));
        bookRepository.save(createTestBook("Author Book 2", "978-0-000-00006-0"));

        List<Book> books = bookRepository.findByAuthorId(testAuthor.getId());

        assertEquals(2, books.size());
    }

    @Test
    @DisplayName("Custom query: Should return books with authors via INNER JOIN")
    void testFindBooksWithAuthors() {
        bookRepository.save(createTestBook("Join Book", "978-0-000-00007-0"));

        List<Book> booksWithAuthors = bookRepository.findBooksWithAuthors();

        assertNotNull(booksWithAuthors);
        assertFalse(booksWithAuthors.isEmpty());
        // Verify that each book has an associated author (inner join)
        for (Book book : booksWithAuthors) {
            assertNotNull(book.getAuthor());
        }
    }

    @Test
    @DisplayName("Should find book by ISBN")
    void testFindByIsbn() {
        bookRepository.save(createTestBook("ISBN Book", "978-0-000-00008-0"));

        Book found = bookRepository.findByIsbn("978-0-000-00008-0");

        assertNotNull(found);
        assertEquals("ISBN Book", found.getTitle());
    }
}
