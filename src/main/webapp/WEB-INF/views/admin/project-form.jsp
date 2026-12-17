
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Thông tin Project</title>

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
        .form-group select,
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
        <c:when test="${empty project.projectId}">
            <h2>THÊM PROJECT</h2>
        </c:when>

        <c:otherwise>
            <h2>CHỈNH SỬA PROJECT</h2>
        </c:otherwise>
    </c:choose>

    <c:if test="${not empty error}">
        <p class="error">
            <c:out value="${error}"/>
        </p>
    </c:if>

    <form method="post"
          action="${pageContext.request.contextPath}/admin/projects/save">

        <input type="hidden"
               name="projectId"
               value="${project.projectId}">

        <div class="form-group">

            <label>Mã Project</label>

            <input type="text"
                   name="projectCode"
                   value="<c:out value='${project.projectCode}'/>"
                   placeholder="Ví dụ: DA001"
                   maxlength="50"
                   required>

        </div>

        <div class="form-group">

            <label>Tên Project</label>

            <input type="text"
                   name="projectName"
                   value="<c:out value='${project.projectName}'/>"
                   placeholder="Nhập tên Project"
                   maxlength="150"
                   required>

        </div>

        <div class="form-group">

            <label>Category</label>

            <select name="categoryId" required>

                <option value="">
                    -- Chọn Category --
                </option>

                <c:forEach var="category" items="${categories}">

                    <option value="${category.categoryId}"
                        ${project.category.categoryId == category.categoryId
                            ? 'selected' : ''}>

                        <c:out value="${category.categoryCode}"/>
                        -
                        <c:out value="${category.categoryName}"/>

                    </option>

                </c:forEach>

            </select>

        </div>

        <div class="form-group">

            <label>Mô tả</label>

            <textarea name="description"
                      maxlength="500"
                      placeholder="Nhập mô tả Project"><c:out value="${project.description}"/></textarea>

        </div>

        <c:if test="${empty categories}">
            <p class="error">
                Chưa có Category. Vui lòng tạo Category trước.
                <a href="${pageContext.request.contextPath}/admin/categories/add">
                    Thêm Category
                </a>
            </p>
        </c:if>

        <button type="submit"
                class="btn btn-save"
                ${empty categories ? 'disabled' : ''}>
            Lưu Project
        </button>

        <a class="btn btn-back"
           href="${pageContext.request.contextPath}/admin/projects">
            Quay lại
        </a>

    </form>

</div>

</body>
</html>
