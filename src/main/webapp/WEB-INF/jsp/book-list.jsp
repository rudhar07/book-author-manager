<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Books — Book Author Manager</title>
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
            <li><a href="${pageContext.request.contextPath}/books" class="active">Books</a></li>
            <li><a href="${pageContext.request.contextPath}/books-authors">Books &amp; Authors</a></li>
        </ul>
    </div>
</nav>

<div class="container">
    <!-- Success Message -->
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">&#10004; ${successMessage}</div>
    </c:if>

    <!-- Page Header -->
    <div class="page-header">
        <h1>&#128214; All Books</h1>
        <a href="${pageContext.request.contextPath}/books/new" class="btn btn-primary">&#10133; Add New Book</a>
    </div>

    <!-- Books Table -->
    <c:choose>
        <c:when test="${not empty books}">
            <div class="table-wrapper">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>Title</th>
                            <th>ISBN</th>
                            <th>Genre</th>
                            <th>Price</th>
                            <th>Published</th>
                            <th>Author</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="book" items="${books}">
                            <tr>
                                <td>${book.id}</td>
                                <td><strong>${book.title}</strong></td>
                                <td><code>${book.isbn}</code></td>
                                <td><span class="badge badge-genre">${book.genre}</span></td>
                                <td><span class="badge badge-price">$${book.price}</span></td>
                                <td>${book.publishedDate}</td>
                                <td>${book.author.firstName} ${book.author.lastName}</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/books/edit/${book.id}"
                                       class="btn btn-warning btn-sm">&#9998; Edit</a>
                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>
        </c:when>
        <c:otherwise>
            <div class="empty-state">
                <div class="empty-icon">&#128214;</div>
                <p>No books found. Start by adding a new book.</p>
                <a href="${pageContext.request.contextPath}/books/new" class="btn btn-primary">&#10133; Add Book</a>
            </div>
        </c:otherwise>
    </c:choose>
</div>

</body>
</html>
