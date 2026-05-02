package com.bookmanager.repository;

import com.bookmanager.entity.Book;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface BookRepository extends JpaRepository<Book, Long> {

    /**
     * Custom JPQL query that performs an INNER JOIN between Book and Author.
     * Returns all books along with their associated author information.
     * This is the key custom query required by the project specification.
     */
    @Query("SELECT b FROM Book b INNER JOIN b.author a")
    List<Book> findBooksWithAuthors();

    /**
     * Find all books by a specific author.
     */
    List<Book> findByAuthorId(Long authorId);

    /**
     * Find a book by its ISBN.
     */
    Book findByIsbn(String isbn);
}
