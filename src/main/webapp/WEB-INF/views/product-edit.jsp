<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Product</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <style>
        .product-img { width: 100px; height: 100px; object-fit: cover; border-radius: 10px; border: 1px solid #ccc; }
    </style>
</head>
<body class="bg-light">

<div class="container col-md-6 mt-4 p-4 bg-white rounded shadow">
    <h3 class="mb-4">Edit Product</h3>

    <form action="${pageContext.request.contextPath}/product/update" method="post" enctype="multipart/form-data">
        <input type="hidden" name="id" value="${product.id}">

        <div class="mb-3">
            <label class="form-label">Product Name</label>
            <input type="text" name="name" class="form-control" value="${product.name}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Price</label>
            <input type="number" step="0.01" name="price" class="form-control" value="${product.price}" required>
        </div>

        <div class="mb-3">
            <label class="form-label">Weight (grams)</label>
            <input type="number" step="0.01" name="weight" class="form-control" value="${product.weight}">
        </div>

        <div class="mb-3">
            <label class="form-label">Description</label>
            <textarea name="description" class="form-control" rows="3" required>${product.description}</textarea>
        </div>

        <div class="mb-3">
            <label class="form-label">Category</label>
            <select name="category.id" class="form-select" required>
                <c:forEach items="${categories}" var="c">
                    <option value="${c.id}" <c:if test="${c.id == product.category.id}">selected</c:if>>${c.name}</option>
                </c:forEach>
            </select>
        </div>

        <div class="mb-3">
            <label class="form-label">Current Image</label><br>
            <img src="/images/${product.imageName}" class="product-img">
        </div>

        <div class="mb-3">
            <label class="form-label">Upload New Image (optional)</label>
            <input type="file" name="imageFile" class="form-control">
        </div>

        <button class="btn btn-primary">Update Product</button>
        <a href="/product/list" class="btn btn-secondary">Back</a>
    </form>
</div>

</body>
</html>
