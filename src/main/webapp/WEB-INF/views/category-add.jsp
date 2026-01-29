<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Add Category</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-4 col-md-4">

    <h2>Add Category</h2>

    <form action="${pageContext.request.contextPath}/category/save" method="post">

        <div class="mb-3">
            <label class="form-label">Category Name</label>
            <input type="text" name="name" class="form-control" required>
        </div>

        <button class="btn btn-success">Save</button>
        <a href="${pageContext.request.contextPath}/category/list" class="btn btn-secondary">Back</a>

    </form>

</div>

</body>
</html>
