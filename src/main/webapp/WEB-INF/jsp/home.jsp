<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Book Author Manager — Dashboard</title>
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>

<!-- Navigation -->
<nav class="navbar">
    <div class="nav-container">
        <a href="${pageContext.request.contextPath}/" class="nav-brand">
            <span class="brand-icon">&#128218;</span> BookManager
        </a>
        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/" class="active">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/authors">Authors</a></li>
            <li><a href="${pageContext.request.contextPath}/books">Books</a></li>
            <li><a href="${pageContext.request.contextPath}/books-authors">Books &amp; Authors</a></li>
        </ul>
    </div>
</nav>

<div class="container">
    <!-- Hero Section -->
    <div class="dashboard-hero">
        <h1>&#128218; Book Author Manager</h1>
        <p>A Spring Boot CRUD application for managing books and their authors. Navigate using the cards below.</p>
    </div>

    <!-- Card Grid -->
    <div class="card-grid">
        <!-- Authors Card -->
        <a href="${pageContext.request.contextPath}/authors" class="card">
            <div class="card-icon">&#9997;&#65039;</div>
            <h3>Manage Authors</h3>
            <p>View, create, and update author records. Each author can be associated with multiple books.</p>
            <span class="card-arrow">&#8594;</span>
        </a>

        <!-- Books Card -->
        <a href="${pageContext.request.contextPath}/books" class="card">
            <div class="card-icon">&#128214;</div>
            <h3>Manage Books</h3>
            <p>View, create, and update book records. Assign each book to its author with full details.</p>
            <span class="card-arrow">&#8594;</span>
        </a>

        <!-- Inner Join Card -->
        <a href="${pageContext.request.contextPath}/books-authors" class="card">
            <div class="card-icon">&#128279;</div>
            <h3>Books &amp; Authors (Join)</h3>
            <p>View the inner join results between books and authors using a custom JPQL query.</p>
            <span class="card-arrow">&#8594;</span>
        </a>

        <!-- Add New Author Card -->
        <a href="${pageContext.request.contextPath}/authors/new" class="card">
            <div class="card-icon">&#10133;</div>
            <h3>Add New Author</h3>
            <p>Create a new author profile with name, email, nationality, and date of birth.</p>
            <span class="card-arrow">&#8594;</span>
        </a>

        <!-- Add New Book Card -->
        <a href="${pageContext.request.contextPath}/books/new" class="card">
            <div class="card-icon">&#10133;</div>
            <h3>Add New Book</h3>
            <p>Add a new book with title, ISBN, genre, price, and assign it to an existing author.</p>
            <span class="card-arrow">&#8594;</span>
        </a>

        <!-- H2 Console Card -->
        <a href="${pageContext.request.contextPath}/h2-console" class="card" target="_blank">
            <div class="card-icon">&#128450;</div>
            <h3>H2 Database Console</h3>
            <p>Access the H2 in-memory database console to inspect tables and run SQL queries directly.</p>
            <span class="card-arrow">&#8594;</span>
        </a>
    </div>
</div>

</body>
</html>
