package com.bookmanager.repository;

import com.bookmanager.entity.Author;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface AuthorRepository extends JpaRepository<Author, Long> {

    /**
     * Custom JPQL query to find all authors who have at least one book.
     * Performs an INNER JOIN between Author and Book entities.
     */
    @Query("SELECT DISTINCT a FROM Author a INNER JOIN a.books b")
    List<Author> findAuthorsWithBooks();

    /**
     * Find author by email address.
     */
    Author findByEmail(String email);
}
