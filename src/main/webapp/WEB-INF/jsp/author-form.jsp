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
            <li><a href="${pageContext.request.contextPath}/authors" class="active">Authors</a></li>
            <li><a href="${pageContext.request.contextPath}/books">Books</a></li>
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

    <!-- Author Form -->
    <div class="form-card">
        <c:choose>
            <c:when test="${author.id != null}">
                <c:set var="formAction" value="${pageContext.request.contextPath}/authors/update/${author.id}" />
            </c:when>
            <c:otherwise>
                <c:set var="formAction" value="${pageContext.request.contextPath}/authors/save" />
            </c:otherwise>
        </c:choose>

        <form:form action="${formAction}" method="post" modelAttribute="author">

            <div class="form-group">
                <label for="firstName">First Name *</label>
                <form:input path="firstName" id="firstName" cssClass="form-control"
                            placeholder="Enter first name" />
                <form:errors path="firstName" cssClass="error-text" />
            </div>

            <div class="form-group">
                <label for="lastName">Last Name *</label>
                <form:input path="lastName" id="lastName" cssClass="form-control"
                            placeholder="Enter last name" />
                <form:errors path="lastName" cssClass="error-text" />
            </div>

            <div class="form-group">
                <label for="email">Email *</label>
                <form:input path="email" id="email" type="email" cssClass="form-control"
                            placeholder="author@example.com" />
                <form:errors path="email" cssClass="error-text" />
            </div>

            <div class="form-group">
                <label for="nationality">Nationality</label>
                <form:input path="nationality" id="nationality" cssClass="form-control"
                            placeholder="e.g., American, British, Indian" />
            </div>

            <div class="form-group">
                <label for="birthDate">Date of Birth *</label>
                <form:input path="birthDate" id="birthDate" type="date" cssClass="form-control" />
                <form:errors path="birthDate" cssClass="error-text" />
            </div>

            <div class="form-actions">
                <button type="submit" class="btn btn-success">
                    <c:choose>
                        <c:when test="${author.id != null}">&#10004; Update Author</c:when>
                        <c:otherwise>&#10004; Save Author</c:otherwise>
                    </c:choose>
                </button>
                <a href="${pageContext.request.contextPath}/authors" class="btn btn-secondary">&#10060; Cancel</a>
            </div>

        </form:form>
    </div>
</div>

</body>
</html>
