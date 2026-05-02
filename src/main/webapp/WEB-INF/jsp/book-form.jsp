<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="form" uri="http://www.springframework.org/tags/form" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${pageTitle} — Book Author Manager</title>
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
    <!-- Error Message -->
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger">&#10060; ${errorMessage}</div>
    </c:if>

    <!-- Page Header -->
    <div class="page-header">
        <h1>${pageTitle}</h1>
    </div>

    <!-- Book Form -->
    <div class="form-card">
        <c:choose>
            <c:when test="${book.id != null}">
                <c:set var="formAction" value="${pageContext.request.contextPath}/books/update/${book.id}" />
            </c:when>
            <c:otherwise>
                <c:set var="formAction" value="${pageContext.request.contextPath}/books/save" />
            </c:otherwise>
        </c:choose>

        <form:form action="${formAction}" method="post" modelAttribute="book">

            <div class="form-group">
                <label for="title">Title *</label>
                <form:input path="title" id="title" cssClass="form-control"
                            placeholder="Enter book title" />
                <form:errors path="title" cssClass="error-text" />
            </div>

            <div class="form-group">
                <label for="isbn">ISBN *</label>
                <form:input path="isbn" id="isbn" cssClass="form-control"
                            placeholder="e.g., 978-0-13-468599-1" />
                <form:errors path="isbn" cssClass="error-text" />
            </div>

            <div class="form-group">
                <label for="genre">Genre</label>
                <form:input path="genre" id="genre" cssClass="form-control"
                            placeholder="e.g., Fiction, Science, History" />
            </div>

            <div class="form-group">
                <label for="price">Price ($) *</label>
                <form:input path="price" id="price" type="number" step="0.01" cssClass="form-control"
                            placeholder="e.g., 29.99" />
                <form:errors path="price" cssClass="error-text" />
            </div>

            <div class="form-group">
                <label for="publishedDate">Published Date *</label>
                <form:input path="publishedDate" id="publishedDate" type="date" cssClass="form-control" />
                <form:errors path="publishedDate" cssClass="error-text" />
            </div>

            <div class="form-group">
                <label for="author.id">Author *</label>
                <form:select path="author.id" id="author.id" cssClass="form-control">
                    <form:option value="" label="-- Select an Author --" />
                    <c:forEach var="auth" items="${authors}">
                        <form:option value="${auth.id}" label="${auth.firstName} ${auth.lastName}" />
                    </c:forEach>
                </form:select>
                <form:errors path="author" cssClass="error-text" />
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-success">
                    <c:choose>
                        <c:when test="${book.id != null}">&#10004; Update Book</c:when>
                        <c:otherwise>&#10004; Save Book</c:otherwise>
                    </c:choose>
                </button>
                <a href="${pageContext.request.contextPath}/books" class="btn btn-secondary">&#10060; Cancel</a>
            </div>

        </form:form>
    </div>
</div>

</body>
</html>
