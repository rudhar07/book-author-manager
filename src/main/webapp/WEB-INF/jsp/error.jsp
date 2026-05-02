<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Error — Book Author Manager</title>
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
            <li><a href="${pageContext.request.contextPath}/books-authors">Books &amp; Authors</a></li>
        </ul>
    </div>
</nav>

<div class="container">
    <div class="error-container">
        <div class="error-icon">&#9888;&#65039;</div>
        <h1>${errorTitle != null ? errorTitle : 'Oops! Something went wrong'}</h1>
        <p>${errorMessage != null ? errorMessage : 'An unexpected error occurred. Please try again.'}</p>
        <a href="${pageContext.request.contextPath}/" class="btn btn-primary">&#127968; Back to Dashboard</a>
    </div>
</div>

</body>
</html>
