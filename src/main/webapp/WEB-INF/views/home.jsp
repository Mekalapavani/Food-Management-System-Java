<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Home | Millets-Bowl.com</title>

    <!-- Bootstrap CSS -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <style>
        html, body { height: 100%; }
        body {
            display: flex;
            flex-direction: column;
            background-image: url('${pageContext.request.contextPath}/images/mill5.jpg');
            background-size: cover;
            background-repeat: no-repeat;
            background-position: center;
            background-attachment: fixed;
            font-family: 'Poppins', sans-serif;
            margin: 0;
        }

        .navbar { background-color: #FFB5A7 !important; }

        .navbar-brand, .nav-link {
            color: #4a3b3b !important;
            font-weight: 600;
        }

        .page-title {
            background: #FFF1A8;
            padding: 15px;
            border-radius: 10px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
        }

        .footer {
         
            padding: 22px;
            color: black;
            text-align: center;
            font-weight: 500;
            margin-top: auto;
            background: transprant;
            padding: 15px;
            border-radius: 10px;
        }

        .footer a {
            color: black;
            text-decoration: none;
            font-weight: 500;
            background: #FFF1A8;
            box-shadow: 0 4px 10px rgba(0,0,0,0.1);
            padding: 10px;
            border-radius: 10px;
        }

        .footer-icons img {
            margin-right: 8px;
        }
    </style>
</head>

<body>

<!-- ================= NAVBAR ================= -->
<nav class="navbar navbar-expand-lg navbar-light">
    <div class="container">
        <a class="navbar-brand fw-bold" href="#">
            Millets-Feast
        </a>

        <button class="navbar-toggler" type="button" data-bs-toggle="collapse"
                data-bs-target="#navbarContent">
            <span class="navbar-toggler-icon"></span>
        </button>

        <div class="collapse navbar-collapse" id="navbarContent">
            <ul class="navbar-nav ms-auto">

                <!-- HOME -->
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/home" class="nav-link active">
                        <img src="${pageContext.request.contextPath}/images/home1.jpg" 
                             width="24" height="24" class="rounded-circle me-2">
                        Home
                    </a>
                </li>

                <!-- CATEGORY -->
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/category/list" class="nav-link">
                        <img src="${pageContext.request.contextPath}/images/catIcon1.jpg" 
                             width="24" height="24" class="rounded-circle me-2">
                        Categories
                    </a>
                </li>

                <!-- PRODUCTS -->
                <li class="nav-item">
                    <a href="${pageContext.request.contextPath}/product/list" class="nav-link">
                        <img src="${pageContext.request.contextPath}/images/ProdIcon.jpg" 
                             width="24" height="24" class="rounded-circle me-2">
                        Products
                    </a>
                </li>


                <!-- IF ADMIN LOGGED IN -->
                <c:if test="${not empty sessionScope.adminName}">
                    <li class="nav-item">
                        <a class="nav-link fw-bold text-success">
                            ${sessionScope.adminName} Account
                        </a>
                    </li>

                    <li class="nav-item">
                        <a href="${pageContext.request.contextPath}/admin/logout" class="nav-link text-danger">
                            <img src="${pageContext.request.contextPath}/images/login.jpg" 
                                 width="24" height="24" class="rounded-circle me-2">
                            Logout
                        </a>
                    </li>
                </c:if>

                <!-- IF ADMIN NOT LOGGED IN -->
                <c:if test="${empty sessionScope.adminName}">
                    <li class="nav-item">
                        <a href="${pageContext.request.contextPath}/admin/signup" class="nav-link">
                            <img src="${pageContext.request.contextPath}/images/login.jpg" 
                                 width="24" height="24" class="rounded-circle me-2">
                            Login
                        </a>
                    </li>
                </c:if>

            </ul>
        </div>
    </div>
</nav>

<!-- ================= PAGE CONTENT ================= -->
<div class="container mt-4">

    <!-- SUCCESS MESSAGE -->
    <c:if test="${not empty success}">
        <div class="alert alert-success text-center fw-bold">
            ${success}
        </div>
    </c:if>

    <div class="page-title text-center">
        <h2 class="fw-bold">Welcome To</h2>
        <h1 class="fw-bold">Millet Bowl Co.</h1>
        <p class="text-muted">“Healthy bowls, wholesome souls..!!”</p>
    </div>
    <!-- Menu Button -->
        <a href="${pageContext.request.contextPath}/product/menu" class="btn btn-primary btn-lg mt-3">
            🍲 View Our Menu
        </a>
</div>

<!-- ================= FOOTER (UPDATED) ================= -->
<footer class="footer">
    <h5 class="mb-3">Connect With Us</h5>

    <div class="d-flex justify-content-center gap-4 footer-icons">

        <!-- Email -->
        <a href="mailto:support@millets-bowl.com" target="_blank">
            <img src="${pageContext.request.contextPath}/images/email.jpeg" 
                 width="35" height="35">
            support@millets-bowl.com
        </a>

        <!-- Instagram -->
        <a href="https://instagram.com/" target="_blank">
            <img src="${pageContext.request.contextPath}/images/instagram.jpeg" 
                 width="35" height="35">
            Instagram
        </a>

        <!-- WhatsApp -->
        <a href="https://wa.me/916300000000" target="_blank">
            <img src="${pageContext.request.contextPath}/images/whatsup.jpeg" 
                 width="35" height="35">
            WhatsApp
        </a>

    </div>

    <p class="mt-3 mb-0">© 2025 Millets-Bowl. All Rights Reserved.</p>
</footer>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
