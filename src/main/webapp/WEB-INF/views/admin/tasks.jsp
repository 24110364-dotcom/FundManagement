
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Quản lý nhiệm vụ</title>

    <style>
        .task-container {
            max-width: 1200px;
            margin: 30px auto;
            padding: 25px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 8px #ddd;
        }

        .task-container h2 {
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

        .task-container table {
            width: 100%;
            border-collapse: collapse;
        }

        .task-container th,
        .task-container td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }

        .task-container th {
            background: #37474f;
            color: white;
        }

        .task-container tr:nth-child(even) {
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

        .btn-reset {
            background: #757575;
        }

        .pending {
            color: #e69100;
            font-weight: bold;
        }

        .approved {
            color: #198754;
            font-weight: bold;
        }

        .rejected {
            color: #c62828;
            font-weight: bold;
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

<div class="task-container">

    <h2>QUẢN LÝ NHIỆM VỤ</h2>

    <form class="search-form"
          action="${pageContext.request.contextPath}/admin/tasks"
          method="get">

        <input type="text"
               name="keyword"
               value="<c:out value='${keyword}'/>"
               placeholder="Nhập tên hoặc mã nhiệm vụ">

        <button type="submit" class="btn">
            Tìm kiếm
        </button>

        <a href="${pageContext.request.contextPath}/admin/tasks"
           class="btn btn-reset">
            Đặt lại
        </a>

    </form>

    <p>Tổng số nhiệm vụ: <strong>${totalItems}</strong></p>

    <table>
        <thead>
            <tr>
                <th>Mã</th>
                <th>Tên nhiệm vụ</th>
                <th>Quỹ</th>
                <th>Project</th>
                <th>Người thực hiện</th>
                <th>Hạn hoàn thành</th>
                <th>Phê duyệt</th>
                <th>Thao tác</th>
            </tr>
        </thead>

        <tbody>

            <c:forEach var="task" items="${tasks}">
                <tr>
                    <td>${task.taskId}</td>

                    <td>
                        <c:out value="${task.taskName}"/>
                    </td>

                    <td>
                        <c:out value="${task.fund.fundName}"/>
                    </td>

                    <td>
                        <c:choose>
                            <c:when test="${not empty task.project}">
                                <c:out value="${task.project.projectName}"/>
                            </c:when>
                            <c:otherwise>
                                Chưa phân loại
                            </c:otherwise>
                        </c:choose>
                    </td>

                    <td>
                        <c:out value="${task.member.fullName}"/>
                    </td>

                    <td>${task.deadline}</td>

                    <td>
                        <c:choose>
                            <c:when test="${task.approvalStatus == 'APPROVED'}">
                                <span class="approved">
                                    Đã duyệt
                                </span>
                            </c:when>

                            <c:when test="${task.approvalStatus == 'REJECTED'}">
                                <span class="rejected">
                                    Đã từ chối
                                </span>
                            </c:when>

                            <c:otherwise>
                                <span class="pending">
                                    Chờ duyệt
                                </span>
                            </c:otherwise>
                        </c:choose>
                    </td>

                    <td>
                        <a class="btn"
                           href="${pageContext.request.contextPath}/admin/tasks/${task.taskId}">
                            Chi tiết
                        </a>
                    </td>
                </tr>
            </c:forEach>

            <c:if test="${empty tasks}">
                <tr>
                    <td colspan="8">
                        Không tìm thấy nhiệm vụ phù hợp.
                    </td>
                </tr>
            </c:if>

        </tbody>
    </table>

    <!-- Phan trang -->

    <c:if test="${totalPages > 1}">

        <div class="pagination">

            <c:if test="${currentPage > 0}">
                <c:url var="prevUrl" value="/admin/tasks">
                    <c:param name="page" value="${currentPage - 1}"/>
                    <c:param name="keyword" value="${keyword}"/>
                </c:url>

                <a href="${prevUrl}">Trước</a>
            </c:if>

            <c:forEach begin="0"
                       end="${totalPages - 1}"
                       var="i">

                <c:url var="pageUrl" value="/admin/tasks">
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
                <c:url var="nextUrl" value="/admin/tasks">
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
