
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Chi tiết nhiệm vụ</title>

    <style>
        .detail-container {
            max-width: 850px;
            margin: 30px auto;
            padding: 25px;
            background: white;
            border-radius: 8px;
            box-shadow: 0 2px 8px #ddd;
        }

        .detail-container h2 {
            color: #1565c0;
        }

        .detail-container table {
            width: 100%;
            border-collapse: collapse;
            margin-bottom: 25px;
        }

        .detail-container th,
        .detail-container td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: left;
        }

        .detail-container th {
            width: 30%;
            background: #f0f5ff;
        }

        .evidence-image {
            max-width: 100%;
            max-height: 450px;
            display: block;
            margin: 20px auto;
            border: 1px solid #ddd;
            border-radius: 6px;
        }

        .upload-box {
            background: #f5f5f5;
            padding: 20px;
            margin: 20px 0;
            border-radius: 6px;
        }

        .btn {
            display: inline-block;
            padding: 10px 18px;
            border: none;
            border-radius: 5px;
            color: white;
            background: #1565c0;
            text-decoration: none;
            cursor: pointer;
        }

        .btn-upload {
            background: #198754;
        }

        .success {
            color: #198754;
            padding: 12px;
            background: #e8f5e9;
        }

        .error {
            color: #c62828;
            padding: 12px;
            background: #ffebee;
        }
    </style>
</head>

<body>

<div class="detail-container">

    <h2>CHI TIẾT NHIỆM VỤ</h2>

    <c:if test="${not empty success}">
        <p class="success"><c:out value="${success}"/></p>
    </c:if>

    <c:if test="${not empty error}">
        <p class="error"><c:out value="${error}"/></p>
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
            <th>Người thực hiện</th>
            <td><c:out value="${task.member.fullName}"/></td>
        </tr>

        <tr>
            <th>Hạn hoàn thành</th>
            <td>${task.deadline}</td>
        </tr>

        <tr>
            <th>Trạng thái</th>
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
		                <strong style="color:#198754;">
		                    Đã duyệt
		                </strong>
		            </c:when>

		            <c:when test="${task.approvalStatus == 'REJECTED'}">
		                <strong style="color:#c62828;">
		                    Đã từ chối
		                </strong>
		            </c:when>

		            <c:otherwise>
		                <strong style="color:#e69100;">
		                    Chờ duyệt
		                </strong>
		            </c:otherwise>
		        </c:choose>
		    </td>
		</tr>

		<c:if test="${not empty task.rejectionReason}">
		    <tr>
		        <th>Lý do từ chối</th>
		        <td style="color:#c62828;">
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
                 alt="Hình minh chứng nhiệm vụ">
        </c:when>

        <c:otherwise>
            <p>Chưa có hình minh chứng.</p>
        </c:otherwise>
    </c:choose>

    <c:if test="${sessionScope.role == 'ADMIN'
                  or sessionScope.userId == task.member.memberId}">

        <div class="upload-box">

            <h3>Tải lên hình minh chứng</h3>

            <form action="${pageContext.request.contextPath}/tasks/${task.taskId}/upload"
                  method="post"
                  enctype="multipart/form-data">

                <input type="file"
                       name="file"
                       accept="image/*"
                       required>

                <p>Dung lượng tối đa: 5 MB.</p>

                <button type="submit" class="btn btn-upload">
                    Lưu hình minh chứng
                </button>

            </form>

        </div>

    </c:if>

    <a href="${pageContext.request.contextPath}/dashboard"
       class="btn">
        Quay lại Dashboard
    </a>

</div>

</body>
</html>
