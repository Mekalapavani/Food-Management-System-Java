<%@ page contentType="text/html;charset=UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html>
<head>
    <title>Billing</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <h2 class="text-center mb-4">🧾 Billing Summary</h2>

    <table class="table table-bordered align-middle">
        <thead class="table-dark text-center">
        <tr>
            <th>Food</th>
            <th>Price (₹)</th>
            <th>Quantity</th>
            <th>Total (₹)</th>
        </tr>
        </thead>

        <tbody>
        <c:forEach var="item" items="${cart}">
            <tr class="text-center">
                <td>${item.foodName}</td>
                <td>${item.price}</td>

                <!-- QUANTITY CONTROLS -->
                <td>
                    <div class="d-flex justify-content-center align-items-center gap-2">

                        <!-- DECREASE -->
                        <form action="${pageContext.request.contextPath}/cart/decrease"
                              method="post">
                            <input type="hidden" name="foodId" value="${item.foodId}">
                            <button class="btn btn-outline-danger btn-sm">➖</button>
                        </form>

                        <strong>${item.quantity}</strong>

                        <!-- INCREASE -->
                        <form action="${pageContext.request.contextPath}/cart/increase"
                              method="post">
                            <input type="hidden" name="foodId" value="${item.foodId}">
                            <button class="btn btn-outline-success btn-sm">➕</button>
                        </form>

                    </div>
                </td>

                <td>${item.total}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <div class="text-end">
        <p><strong>Subtotal:</strong> ₹${subtotal}</p>
        <p><strong>Tax (5%):</strong> ₹${tax}</p>
        <h4><strong>Grand Total:</strong> ₹${grandTotal}</h4>
    </div>

    <form action="${pageContext.request.contextPath}/placeOrder"
          method="post"
          class="text-center mt-4">
        <button type="submit" class="btn btn-success btn-lg">
            ✅ Place Order
        </button>
    </form>

</div>

</body>
</html>
