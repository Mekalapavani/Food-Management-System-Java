<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Your Cart</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h2 class="text-center mb-4">🛒 Your Cart</h2>

    <c:if test="${empty sessionScope.cart}">
        <div class="alert alert-warning text-center">
            Your cart is empty.
        </div>
        <div class="text-center">
            <a href="${pageContext.request.contextPath}/product/menu"
               class="btn btn-primary">
                Back to Menu
            </a>
        </div>
    </c:if>

    <c:if test="${not empty sessionScope.cart}">
        <table class="table table-bordered align-middle">
            <thead class="table-dark text-center">
            <tr>
                <th>Food</th>
                <th>Price (₹)</th>
                <th>Quantity</th>
                <th>Total (₹)</th>
                <th>Action</th>
            </tr>
            </thead>

            <tbody>
            <c:forEach var="item" items="${sessionScope.cart}">
                <tr class="text-center">
                    <td>${item.foodName}</td>
                    <td>${item.price}</td>

                    <td>
                        <form action="${pageContext.request.contextPath}/cart/decrease"
                              method="post" class="d-inline">
                            <input type="hidden" name="foodId" value="${item.foodId}">
                            <button class="btn btn-outline-danger btn-sm">➖</button>
                        </form>

                        <strong class="mx-2">${item.quantity}</strong>

                        <form action="${pageContext.request.contextPath}/cart/increase"
                              method="post" class="d-inline">
                            <input type="hidden" name="foodId" value="${item.foodId}">
                            <button class="btn btn-outline-success btn-sm">➕</button>
                        </form>
                    </td>

                    <td>${item.total}</td>

                    <td>
                        <form action="${pageContext.request.contextPath}/cart/remove"
                              method="post">
                            <input type="hidden" name="foodId" value="${item.foodId}">
                            <button class="btn btn-outline-dark btn-sm">❌ Remove</button>
                        </form>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>

        <div class="text-end mt-3">
            <a href="${pageContext.request.contextPath}/billing"
               class="btn btn-success btn-lg">
                Proceed to Checkout
            </a>
        </div>
    </c:if>

</div>

</body>
</html>
