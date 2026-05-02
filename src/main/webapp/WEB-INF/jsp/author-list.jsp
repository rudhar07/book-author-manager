<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Authors — Book Author Manager</title>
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
            <li><a href="${pageContext.request.contextPath}/authors" class="active">Authors</a></li>
            <li><a href="${pageContext.request.contextPath}/books">Books</a></li>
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
        <h1>&#9997;&#65039; All Authors</h1>
        <a href="${pageContext.request.contextPath}/authors/new" class="btn btn-primary">&#10133; Add New Author</a>
    </div>

    <!-- Authors Table -->
    <c:choose>
        <c:when test="${not empty authors}">
            <div class="table-wrapper">
                <table class="data-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>First Name</th>
                            <th>Last Name</th>
                            <th>Email</th>
                            <th>Nationality</th>
                            <th>Birth Date</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="author" items="${authors}">
                            <tr>
                                <td>${author.id}</td>
                                <td>${author.firstName}</td>
                                <td>${author.lastName}</td>
                                <td>${author.email}</td>
                                <td>${author.nationality}</td>
                                <td>${author.birthDate}</td>
                                <td>
                                    <a href="${pageContext.request.contextPath}/authors/edit/${author.id}"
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
                <div class="empty-icon">&#128100;</div>
                <p>No authors found. Start by adding a new author.</p>
                <a href="${pageContext.request.contextPath}/authors/new" class="btn btn-primary">&#10133; Add Author</a>
            </div>
        </c:otherwise>
    </c:choose>
</div>

</body>
</html>
