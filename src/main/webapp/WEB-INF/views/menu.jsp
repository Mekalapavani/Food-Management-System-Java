<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html>
<head>
    <title>Menu | Millets Bowls</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <style>
        .product-card {
            border-radius: 12px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
            transition: 0.3s;
        }
        .product-card:hover {
            transform: scale(1.03);
        }
        .category-title {
            padding: 10px 0;
            border-bottom: 2px solid #ddd;
            margin-bottom: 20px;
            font-size: 24px;
            font-weight: bold;
        }
        .product-image {
            height: 160px;
            object-fit: cover;
            border-radius: 12px 12px 0 0;
        }
    </style>
</head>

<body class="bg-light">

<div class="container mt-4">

    <h1 class="text-center mb-4">Millets-Bowl Menu</h1>

    <!-- LOOP CATEGORIES -->
    <c:forEach var="cat" items="${categories}">

        <div class="category-title">${cat.name}</div>

        <div class="row">
            <c:forEach var="p" items="${cat.products}">

                <div class="col-md-4 mb-4">
                    <div class="card product-card">

                        <!-- PRODUCT IMAGE -->
                        <img src="${pageContext.request.contextPath}/images/productImages/${p.imageName}"
                             class="card-img-top"
                             style="height:230px; object-fit:cover;">

                        <div class="card-body">
                            <h5 class="card-title">${p.name}</h5>

                            <p class="card-text">
                                <strong>${p.price}</strong><br>
                                <small>${p.weight} grams</small><br>
                                <small>${p.description}</small>
                            </p>

                            <!-- ADD TO CART -->
                            <form action="${pageContext.request.contextPath}/cart/add"
                                  method="post"
                                  class="d-inline">

                                <input type="hidden" name="foodId" value="${p.id}">
                                <input type="hidden" name="foodName" value="${p.name}">
                                <input type="hidden" name="price" value="${p.price}">

                                <button type="submit" class="btn btn-secondary">
                                    Add to Cart
                                </button>
                            </form>

                            <!-- BUY NOW -->
                           <form action="${pageContext.request.contextPath}/cart/buyNow"
      method="post"
      class="d-inline ms-2">

    <input type="hidden" name="foodId" value="${p.id}">
    <input type="hidden" name="foodName" value="${p.name}">
    <input type="hidden" name="price" value="${p.price}">

    <button type="submit" class="btn btn-primary">
        Buy Now
    </button>
</form>


                        </div>
                    </div>
                </div>

            </c:forEach>

            <!-- If category has no products -->
            <c:if test="${empty cat.products}">
                <p class="text-muted">No products available in this category.</p>
            </c:if>

        </div>
    </c:forEach>

</div>

</body>
</html>
