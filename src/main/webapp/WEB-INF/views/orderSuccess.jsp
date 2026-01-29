<!DOCTYPE html>
<html>
<head>
    <title>Order Success</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css"
          rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5 text-center">

    <h1 class="text-success mb-3">Order Placed Successfully!</h1>

    <p class="fs-5">
        Thank you for ordering with us!  
        <br>
        Your delicious meal is being preparing.
    </p>

    <div class="mt-4">
        <span class="badge bg-success p-3 fs-6">
            Payment Confirmed....
        </span>
    </div>

    <a href="${pageContext.request.contextPath}/product/menu"
       class="btn btn-primary btn-lg mt-4">
        Back to Menu
    </a>

    <p class="mt-5 text-muted">
        We hope to serve you again soon!
    </p>

</div>

</body>
</html>
