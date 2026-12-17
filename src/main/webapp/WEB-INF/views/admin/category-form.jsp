
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thông tin Category</title>

    <style>
        .form-container {
            max-width: 650px;
            margin: 30px auto;
            padding: 30px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 8px #ddd;
        }

        .form-container h2 {
            color: #263238;
            margin-bottom: 25px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 8px;
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
        }

        .form-group textarea {
            min-height: 120px;
            resize: vertical;
        }

        .btn {
            display: inline-block;
            padding: 10px 18px;
            border: none;
            border-radius: 4px;
            color: white;
            text-decoration: none;
            cursor: pointer;
        }

        .btn-save {
            background: #198754;
        }

        .btn-back {
            background: #757575;
        }

        .error {
            padding: 12px;
            background: #ffebee;
            color: #c62828;
            border-radius: 4px;
        }
    </style>
</head>

<body>

<div class="form-container">

    <c:choose>
        <c:when test="${empty category.categoryId}">
            <h2>THÊM CATEGORY</h2>
        </c:when>

        <c:otherwise>
            <h2>CHỈNH SỬA CATEGORY</h2>
        </c:otherwise>
    </c:choose>

    <c:if test="${not empty error}">
        <p class="error">
            <c:out value="${error}"/>
        </p>
    </c:if>

    <form method="post"
          action="${pageContext.request.contextPath}/admin/categories/save">

        <input type="hidden"
               name="categoryId"
               value="${category.categoryId}">

        <div class="form-group">

            <label>Mã danh mục</label>

            <input type="text"
                   name="categoryCode"
                   value="<c:out value='${category.categoryCode}'/>"
                   placeholder="Ví dụ: DM001"
                   maxlength="50"
                   required>

        </div>

        <div class="form-group">

            <label>Tên danh mục</label>

            <input type="text"
                   name="categoryName"
                   value="<c:out value='${category.categoryName}'/>"
                   placeholder="Nhập tên danh mục"
                   maxlength="150"
                   required>

        </div>

        <div class="form-group">

            <label>Mô tả</label>

            <textarea name="description"
                      maxlength="500"
                      placeholder="Nhập mô tả danh mục"><c:out value="${category.description}"/></textarea>

        </div>

        <button type="submit" class="btn btn-save">
            Lưu danh mục
        </button>

        <a class="btn btn-back"
           href="${pageContext.request.contextPath}/admin/categories">
            Quay lại
        </a>

    </form>

</div>

</body>
</html>
