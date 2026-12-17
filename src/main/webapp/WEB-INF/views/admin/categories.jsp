
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý Category</title>

    <style>
        .category-container {
            max-width: 1100px;
            margin: 30px auto;
            padding: 25px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 8px #ddd;
        }

        .category-container h2 {
            color: #263238;
        }

        .search-form {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
        }

        .search-form input {
            width: 320px;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 4px;
        }

        .category-container table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .category-container th,
        .category-container td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }

        .category-container th {
            background: #37474f;
            color: white;
        }

        .category-container tr:nth-child(even) {
            background: #f5f5f5;
        }

        .btn {
            display: inline-block;
            padding: 8px 14px;
            border: none;
            border-radius: 4px;
            background: #1565c0;
            color: white;
            text-decoration: none;
            cursor: pointer;
        }

        .btn-add {
            background: #198754;
        }

        .btn-delete {
            background: #c62828;
        }

        .btn-reset {
            background: #757575;
        }

        .success {
            padding: 12px;
            background: #e8f5e9;
            color: #198754;
        }

        .error {
            padding: 12px;
            background: #ffebee;
            color: #c62828;
        }

        .pagination {
            display: flex;
            justify-content: center;
            gap: 6px;
            margin-top: 20px;
        }

        .pagination a,
        .pagination span {
            padding: 8px 13px;
            border: 1px solid #ddd;
            border-radius: 4px;
            text-decoration: none;
            color: #1565c0;
        }

        .pagination .active {
            background: #1565c0;
            color: white;
        }
    </style>
</head>

<body>

<div class="category-container">

    <h2>QUẢN LÝ CATEGORY</h2>

    <c:if test="${not empty success}">
        <p class="success">
            <c:out value="${success}"/>
        </p>
    </c:if>

    <c:if test="${not empty error}">
        <p class="error">
            <c:out value="${error}"/>
        </p>
    </c:if>

    <!-- Tim kiem -->

    <form class="search-form"
          action="${pageContext.request.contextPath}/admin/categories"
          method="get">

        <input type="text"
               name="keyword"
               value="<c:out value='${keyword}'/>"
               placeholder="Nhập tên hoặc mã danh mục">

        <button type="submit" class="btn">
            Tìm kiếm
        </button>

        <a class="btn btn-reset"
           href="${pageContext.request.contextPath}/admin/categories">
            Đặt lại
        </a>

    </form>

    <!-- Them danh muc -->

    <a class="btn btn-add"
       href="${pageContext.request.contextPath}/admin/categories/add">
        + Thêm danh mục
    </a>

    <p>Tổng số danh mục: <strong>${totalItems}</strong></p>

    <!-- Danh sach -->

    <table>
        <thead>
            <tr>
                <th>ID</th>
                <th>Mã danh mục</th>
                <th>Tên danh mục</th>
                <th>Mô tả</th>
                <th>Thao tác</th>
            </tr>
        </thead>

        <tbody>

            <c:forEach var="category" items="${categories}">
                <tr>
                    <td>${category.categoryId}</td>

                    <td>
                        <c:out value="${category.categoryCode}"/>
                    </td>

                    <td>
                        <c:out value="${category.categoryName}"/>
                    </td>

                    <td>
                        <c:out value="${category.description}"/>
                    </td>

                    <td>

                        <a class="btn"
                           href="${pageContext.request.contextPath}/admin/categories/edit/${category.categoryId}">
                            Sửa
                        </a>

                        <form method="post"
                              style="display:inline;"
                              action="${pageContext.request.contextPath}/admin/categories/delete/${category.categoryId}">

                            <button type="submit"
                                    class="btn btn-delete"
                                    onclick="return confirm('Bạn có chắc chắn muốn xóa danh mục này?')">
                                Xóa
                            </button>

                        </form>

                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty categories}">
                <tr>
                    <td colspan="5">
                        Không tìm thấy danh mục phù hợp.
                    </td>
                </tr>
            </c:if>

        </tbody>
    </table>

    <!-- Phan trang -->

    <c:if test="${totalPages > 1}">

        <div class="pagination">

            <c:if test="${currentPage > 0}">

                <c:url var="prevUrl" value="/admin/categories">
                    <c:param name="page" value="${currentPage - 1}"/>
                    <c:param name="keyword" value="${keyword}"/>
                </c:url>

                <a href="${prevUrl}">Trước</a>

            </c:if>

            <c:forEach begin="0"
                       end="${totalPages - 1}"
                       var="i">

                <c:url var="pageUrl" value="/admin/categories">
                    <c:param name="page" value="${i}"/>
                    <c:param name="keyword" value="${keyword}"/>
                </c:url>

                <c:choose>
                    <c:when test="${currentPage == i}">
                        <span class="active">${i + 1}</span>
                    </c:when>

                    <c:otherwise>
                        <a href="${pageUrl}">${i + 1}</a>
                    </c:otherwise>
                </c:choose>

            </c:forEach>

            <c:if test="${currentPage < totalPages - 1}">

                <c:url var="nextUrl" value="/admin/categories">
                    <c:param name="page" value="${currentPage + 1}"/>
                    <c:param name="keyword" value="${keyword}"/>
                </c:url>

                <a href="${nextUrl}">Sau</a>

            </c:if>

        </div>

    </c:if>

</div>

</body>
</html>
