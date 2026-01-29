<%@ page import="java.util.List" %>
<%@ page import="com.nit.Entity.Product" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Products by Category</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-4">
    <h3>Category: ${category.name}</h3>
    <div class="row">
        <c:forEach items="${products}" var="p">
            <div class="col-md-3 mb-4">
                <div class="card p-2 shadow">
                    <img src="/images/${p.imageName}" class="card-img-top" style="height:150px; object-fit:cover;">
                    <div class="card-body">
                        <h5 class="card-title">${p.name}</h5>
                        <p class="card-text">₹ ${p.price}</p>
                        <p class="card-text">${p.description}</p>
                    </div>
                </div>
            </div>
        </c:forEach>
    </div>
    <a href="/product/list" class="btn btn-secondary">Back to List</a>
</div>

</body>
</html>
