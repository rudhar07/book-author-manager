<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Books &amp; Authors (Inner Join) — Book Author Manager</title>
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
            <li><a href="${pageContext.request.contextPath}/">Dashboard</a></li>
            <li><a href="${pageContext.request.contextPath}/authors">Authors</a></li>
            <li><a href="${pageContext.request.contextPath}/books">Books</a></li>
            <li><a href="${pageContext.request.contextPath}/books-authors" class="active">Books &amp; Authors</a></li>
        </ul>
    </div>
</nav>

<div class="container">
    <!-- Page Header -->
    <div class="page-header">
        <h1>&#128279; Books &amp; Authors — Inner Join Results</h1>
    </div>

    <div class="alert alert-warning" style="margin-bottom: 1.5rem;">
        &#128161; This page displays results from a <strong>custom JPQL Inner Join query</strong>:
        <code>SELECT b FROM Book b INNER JOIN b.author a</code>
    </div>

    <!-- Inner Join Results Table -->
    <c:choose>
        <c:when test="${not empty booksWithAuthors}">
            <div class="table-wrapper">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>Book ID</th>
                            <th>Book Title</th>
                            <th>ISBN</th>
                            <th>Genre</th>
                            <th>Price</th>
                            <th>Published</th>
                            <th>Author ID</th>
                            <th>Author Name</th>
                            <th>Author Email</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="book" items="${booksWithAuthors}">
                            <tr>
                                <td>${book.id}</td>
                                <td><strong>${book.title}</strong></td>
                                <td><code>${book.isbn}</code></td>
                                <td><span class="badge badge-genre">${book.genre}</span></td>
                                <td><span class="badge badge-price">$${book.price}</span></td>
                                <td>${book.publishedDate}</td>
                                <td>${book.author.id}</td>
                                <td>${book.author.firstName} ${book.author.lastName}</td>
                                <td>${book.author.email}</td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:when>
        <c:otherwise>
            <div class="empty-state">
                <div class="empty-icon">&#128279;</div>
                <p>No join results found. Add some books with authors first.</p>
            </div>
        </c:otherwise>
    </c:choose>
</div>

</body>
</html>
