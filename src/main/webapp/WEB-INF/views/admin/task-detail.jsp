
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Duyệt nhiệm vụ</title>

    <style>
        .detail-container {
            max-width: 900px;
            margin: 30px auto;
            padding: 25px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 8px #ddd;
        }

        .detail-container h2 {
            color: #263238;
        }

        .detail-container table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 20px;
        }

        .detail-container th,
        .detail-container td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }

        .detail-container th {
            width: 30%;
            background: #eceff1;
        }

        .evidence-image {
            display: block;
            max-width: 100%;
            max-height: 450px;
            margin: 20px auto;
            border: 1px solid #ddd;
            border-radius: 6px;
        }

        .approval-box {
            padding: 20px;
            margin: 20px 0;
            background: #f5f5f5;
            border-radius: 6px;
        }

        .approval-box textarea {
            width: 100%;
            box-sizing: border-box;
            padding: 12px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 4px;
            resize: vertical;
        }

        .btn {
            display: inline-block;
            padding: 10px 18px;
            border: none;
            border-radius: 5px;
            background: #1565c0;
            color: white;
            text-decoration: none;
            cursor: pointer;
        }

        .btn-approve {
            background: #198754;
        }

        .btn-reject {
            background: #c62828;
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
    </style>
</head>

<body>

<div class="detail-container">

    <h2>CHI TIẾT VÀ DUYỆT NHIỆM VỤ</h2>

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

    <table>
        <tr>
            <th>Mã nhiệm vụ</th>
            <td>${task.taskId}</td>
        </tr>

        <tr>
            <th>Tên nhiệm vụ</th>
            <td><c:out value="${task.taskName}"/></td>
        </tr>

        <tr>
            <th>Quỹ</th>
            <td><c:out value="${task.fund.fundName}"/></td>
        </tr>

        <tr>
            <th>Project</th>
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
        </tr>

        <tr>
            <th>Category</th>
            <td>
                <c:choose>
                    <c:when test="${not empty task.project}">
                        <c:out value="${task.project.category.categoryName}"/>
                    </c:when>
                    <c:otherwise>
                        Chưa phân loại
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>

        <tr>
            <th>Người thực hiện</th>
            <td><c:out value="${task.member.fullName}"/></td>
        </tr>

        <tr>
            <th>Hạn hoàn thành</th>
            <td>${task.deadline}</td>
        </tr>

        <tr>
            <th>Trạng thái thực hiện</th>
            <td>
                <c:choose>
                    <c:when test="${task.status == 'COMPLETED'}">
                        Hoàn thành
                    </c:when>
                    <c:when test="${task.status == 'IN_PROGRESS'}">
                        Đang thực hiện
                    </c:when>
                    <c:otherwise>
                        Chưa thực hiện
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>

        <tr>
            <th>Trạng thái phê duyệt</th>
            <td>
                <c:choose>
                    <c:when test="${task.approvalStatus == 'APPROVED'}">
                        <span class="approved">Đã duyệt</span>
                    </c:when>

                    <c:when test="${task.approvalStatus == 'REJECTED'}">
                        <span class="rejected">Đã từ chối</span>
                    </c:when>

                    <c:otherwise>
                        <span class="pending">Chờ duyệt</span>
                    </c:otherwise>
                </c:choose>
            </td>
        </tr>

        <c:if test="${not empty task.rejectionReason}">
            <tr>
                <th>Lý do từ chối</th>
                <td class="rejected">
                    <c:out value="${task.rejectionReason}"/>
                </td>
            </tr>
        </c:if>

    </table>

    <h3>Hình minh chứng</h3>

    <c:choose>
        <c:when test="${not empty task.evidenceImage}">
            <img class="evidence-image"
                 src="${pageContext.request.contextPath}${task.evidenceImage}"
                 alt="Hình minh chứng">
        </c:when>

        <c:otherwise>
            <p>Chưa có hình minh chứng.</p>
        </c:otherwise>
    </c:choose>

    <div class="approval-box">

        <h3>Duyệt nhiệm vụ</h3>

        <form method="post"
              action="${pageContext.request.contextPath}/admin/tasks/${task.taskId}/approve">

            <button type="submit"
                    class="btn btn-approve"
                    onclick="return confirm('Bạn có chắc chắn muốn duyệt nhiệm vụ này?')">
                Duyệt nhiệm vụ
            </button>

        </form>

        <hr>

        <h3>Từ chối nhiệm vụ</h3>

        <form method="post"
              action="${pageContext.request.contextPath}/admin/tasks/${task.taskId}/reject">

            <textarea name="reason"
                      rows="4"
                      maxlength="1000"
                      placeholder="Nhập lý do từ chối nhiệm vụ..."
                      required></textarea>

            <button type="submit"
                    class="btn btn-reject"
                    onclick="return confirm('Bạn có chắc chắn muốn từ chối nhiệm vụ này?')">
                Từ chối nhiệm vụ
            </button>

        </form>

    </div>

    <a class="btn"
       href="${pageContext.request.contextPath}/admin/tasks">
        Quay lại danh sách
    </a>

</div>

</body>
</html>
