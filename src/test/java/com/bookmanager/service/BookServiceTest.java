package com.bookmanager.service;

import com.bookmanager.entity.Author;
import com.bookmanager.entity.Book;
import com.bookmanager.exception.ResourceNotFoundException;
import com.bookmanager.repository.BookRepository;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.Mock;
import org.mockito.junit.jupiter.MockitoExtension;

import java.time.LocalDate;
import java.util.Arrays;
import java.util.List;
import java.util.Optional;

import static org.junit.jupiter.api.Assertions.*;
import static org.mockito.ArgumentMatchers.any;
import static org.mockito.Mockito.*;

@ExtendWith(MockitoExtension.class)
class BookServiceTest {

    @Mock
    private BookRepository bookRepository;

    @InjectMocks
    private BookService bookService;

    private Author createMockAuthor() {
        Author author = new Author();
        author.setId(1L);
        author.setFirstName("Test");
        author.setLastName("Author");
        author.setEmail("test@author.com");
        author.setNationality("TestNation");
        author.setBirthDate(LocalDate.of(1985, 5, 15));
        return author;
    }

    private Book createMockBook(Long id, String title, String isbn) {
        Book book = new Book();
        book.setId(id);
        book.setTitle(title);
        book.setIsbn(isbn);
        book.setGenre("Fiction");
        book.setPrice(19.99);
        book.setPublishedDate(LocalDate.of(2023, 1, 1));
        book.setAuthor(createMockAuthor());
        return book;
    }

    @Test
    @DisplayName("Should return all books")
    void testGetAllBooks() {
        List<Book> mockBooks = Arrays.asList(
                createMockBook(1L, "Book A", "978-0-000-00001-0"),
                createMockBook(2L, "Book B", "978-0-000-00002-0")
        );
        when(bookRepository.findAll()).thenReturn(mockBooks);

        List<Book> result = bookService.getAllBooks();

        assertEquals(2, result.size());
        assertEquals("Book A", result.get(0).getTitle());
        verify(bookRepository, times(1)).findAll();
    }

    @Test
    @DisplayName("Should return book by ID when found")
    void testGetBookById_Found() {
        Book mockBook = createMockBook(1L, "Test Book", "978-0-000-00001-0");
        when(bookRepository.findById(1L)).thenReturn(Optional.of(mockBook));

        Book result = bookService.getBookById(1L);

        assertNotNull(result);
        assertEquals("Test Book", result.getTitle());
        assertEquals(1L, result.getId());
        verify(bookRepository, times(1)).findById(1L);
    }

    @Test
    @DisplayName("Should throw ResourceNotFoundException when book not found")
    void testGetBookById_NotFound() {
        when(bookRepository.findById(999L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class, () -> bookService.getBookById(999L));
        verify(bookRepository, times(1)).findById(999L);
    }

    @Test
    @DisplayName("Should save a new book")
    void testSaveBook() {
        Book newBook = createMockBook(null, "New Book", "978-0-000-00003-0");
        Book savedBook = createMockBook(1L, "New Book", "978-0-000-00003-0");
        when(bookRepository.save(any(Book.class))).thenReturn(savedBook);

        Book result = bookService.saveBook(newBook);

        assertNotNull(result.getId());
        assertEquals("New Book", result.getTitle());
        verify(bookRepository, times(1)).save(newBook);
    }

    @Test
    @DisplayName("Should update an existing book")
    void testUpdateBook() {
        Book existingBook = createMockBook(1L, "Old Title", "978-0-000-00001-0");
        Book updatedData = createMockBook(null, "New Title", "978-0-000-00001-0");

        when(bookRepository.findById(1L)).thenReturn(Optional.of(existingBook));
        when(bookRepository.save(any(Book.class))).thenReturn(existingBook);

        Book result = bookService.updateBook(1L, updatedData);

        assertNotNull(result);
        verify(bookRepository, times(1)).findById(1L);
        verify(bookRepository, times(1)).save(existingBook);
    }

    @Test
    @DisplayName("Should throw exception when updating non-existent book")
    void testUpdateBook_NotFound() {
        Book updatedData = createMockBook(null, "Ghost Book", "978-0-000-00099-0");
        when(bookRepository.findById(999L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class,
                () -> bookService.updateBook(999L, updatedData));
    }

    @Test
    @DisplayName("Should return books with authors using custom inner join query")
    void testGetBooksWithAuthors() {
        List<Book> mockBooks = Arrays.asList(
                createMockBook(1L, "Book With Author", "978-0-000-00001-0")
        );
        when(bookRepository.findBooksWithAuthors()).thenReturn(mockBooks);

        List<Book> result = bookService.getBooksWithAuthors();

        assertEquals(1, result.size());
        assertNotNull(result.get(0).getAuthor());
        verify(bookRepository, times(1)).findBooksWithAuthors();
    }

    @Test
    @DisplayName("Should return books by author ID")
    void testGetBooksByAuthorId() {
        List<Book> mockBooks = Arrays.asList(
                createMockBook(1L, "Book 1", "978-0-000-00001-0"),
                createMockBook(2L, "Book 2", "978-0-000-00002-0")
        );
        when(bookRepository.findByAuthorId(1L)).thenReturn(mockBooks);

        List<Book> result = bookService.getBooksByAuthorId(1L);

        assertEquals(2, result.size());
        verify(bookRepository, times(1)).findByAuthorId(1L);
    }
}
