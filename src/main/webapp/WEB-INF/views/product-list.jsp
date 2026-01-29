<%@ page import="java.util.List" %>
<%@ page import="com.nit.Entity.Product" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Product List</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-4">
    <h2>Products</h2>


<c:if test="${not empty sessionScope.loggedAdmin}">
    <a href="${pageContext.request.contextPath}/product/add"
       class="btn btn-success mb-3">
        Add Product
    </a>
</c:if>

    <table class="table table-bordered table-striped bg-white">
        <thead class="table-dark">
            <tr>
                <th>ID</th><th>Name</th><th>Price</th><th>Category</th><th>Description</th><th>Actions</th>
            </tr>
        </thead>
        <tbody>
            <c:forEach items="${products}" var="p">
                <tr>
                    <td>${p.id}</td>
                    <td>${p.name}</td>
                    <td> ${p.price}</td>
                    <td>${p.category.name}</td>
                    <td>${p.description}</td>
                    <td>
                        <a href="/product/edit/${p.id}" class="btn btn-warning btn-sm">Edit</a>
                        <a href="/product/delete/${p.id}" class="btn btn-danger btn-sm" onclick="return confirm('Delete this product?')">Delete</a>
                    </td>
                </tr>
            </c:forEach>
        </tbody>
    </table>
</div>

</body>
</html>
