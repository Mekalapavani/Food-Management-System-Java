<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Category</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-4 col-md-4">

    <h2>Edit Category</h2>

    <form action="${pageContext.request.contextPath}/category/update" method="post">

        <input type="hidden" name="id" value="${category.id}">

        <div class="mb-3">
            <label class="form-label">Category Name</label>
            <input type="text" name="name" value="${category.name}" class="form-control" required>
        </div>

        <button class="btn btn-success">Update</button>
        <a href="${pageContext.request.contextPath}/category/list" class="btn btn-secondary">Back</a>

    </form>
</div>

</body>
</html>
