package com.bookmanager.service;

import com.bookmanager.entity.Author;
import com.bookmanager.exception.ResourceNotFoundException;
import com.bookmanager.repository.AuthorRepository;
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
class AuthorServiceTest {

    @Mock
    private AuthorRepository authorRepository;

    @InjectMocks
    private AuthorService authorService;

    private Author createMockAuthor(Long id, String firstName, String lastName) {
        Author author = new Author();
        author.setId(id);
        author.setFirstName(firstName);
        author.setLastName(lastName);
        author.setEmail(firstName.toLowerCase() + "@test.com");
        author.setNationality("TestNation");
        author.setBirthDate(LocalDate.of(1990, 1, 1));
        return author;
    }

    @Test
    @DisplayName("Should return all authors")
    void testGetAllAuthors() {
        List<Author> mockAuthors = Arrays.asList(
                createMockAuthor(1L, "John", "Doe"),
                createMockAuthor(2L, "Jane", "Smith")
        );
        when(authorRepository.findAll()).thenReturn(mockAuthors);

        List<Author> result = authorService.getAllAuthors();

        assertEquals(2, result.size());
        assertEquals("John", result.get(0).getFirstName());
        verify(authorRepository, times(1)).findAll();
    }

    @Test
    @DisplayName("Should return author by ID when found")
    void testGetAuthorById_Found() {
        Author mockAuthor = createMockAuthor(1L, "John", "Doe");
        when(authorRepository.findById(1L)).thenReturn(Optional.of(mockAuthor));

        Author result = authorService.getAuthorById(1L);

        assertNotNull(result);
        assertEquals("John", result.getFirstName());
        assertEquals(1L, result.getId());
        verify(authorRepository, times(1)).findById(1L);
    }

    @Test
    @DisplayName("Should throw ResourceNotFoundException when author not found")
    void testGetAuthorById_NotFound() {
        when(authorRepository.findById(999L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class, () -> authorService.getAuthorById(999L));
        verify(authorRepository, times(1)).findById(999L);
    }

    @Test
    @DisplayName("Should save a new author")
    void testSaveAuthor() {
        Author newAuthor = createMockAuthor(null, "Alice", "Wonder");
        Author savedAuthor = createMockAuthor(1L, "Alice", "Wonder");
        when(authorRepository.save(any(Author.class))).thenReturn(savedAuthor);

        Author result = authorService.saveAuthor(newAuthor);

        assertNotNull(result.getId());
        assertEquals("Alice", result.getFirstName());
        verify(authorRepository, times(1)).save(newAuthor);
    }

    @Test
    @DisplayName("Should update an existing author")
    void testUpdateAuthor() {
        Author existingAuthor = createMockAuthor(1L, "John", "Doe");
        Author updatedData = createMockAuthor(null, "John", "Updated");
        updatedData.setEmail("john.updated@test.com");

        when(authorRepository.findById(1L)).thenReturn(Optional.of(existingAuthor));
        when(authorRepository.save(any(Author.class))).thenReturn(existingAuthor);

        Author result = authorService.updateAuthor(1L, updatedData);

        assertNotNull(result);
        verify(authorRepository, times(1)).findById(1L);
        verify(authorRepository, times(1)).save(existingAuthor);
    }

    @Test
    @DisplayName("Should throw exception when updating non-existent author")
    void testUpdateAuthor_NotFound() {
        Author updatedData = createMockAuthor(null, "Ghost", "Author");
        when(authorRepository.findById(999L)).thenReturn(Optional.empty());

        assertThrows(ResourceNotFoundException.class,
                () -> authorService.updateAuthor(999L, updatedData));
    }

    @Test
    @DisplayName("Should return authors with books using custom query")
    void testGetAuthorsWithBooks() {
        List<Author> mockAuthors = Arrays.asList(createMockAuthor(1L, "Author", "WithBooks"));
        when(authorRepository.findAuthorsWithBooks()).thenReturn(mockAuthors);

        List<Author> result = authorService.getAuthorsWithBooks();

        assertEquals(1, result.size());
        verify(authorRepository, times(1)).findAuthorsWithBooks();
    }
}
