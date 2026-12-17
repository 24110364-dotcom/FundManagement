
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Khai báo nhiệm vụ</title>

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
            color: #1565c0;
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
        .form-group select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 4px;
            box-sizing: border-box;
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
            background: #1565c0;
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

    <h2>KHAI BÁO NHIỆM VỤ</h2>

    <c:if test="${not empty error}">
        <p class="error">
            <c:out value="${error}"/>
        </p>
    </c:if>

    <form method="post"
          action="${pageContext.request.contextPath}/tasks/save">

        <div class="form-group">

            <label>Người thực hiện</label>

            <input type="text"
                   value="<c:out value='${sessionScope.user}'/>"
                   readonly>

        </div>

        <div class="form-group">

            <label>Tên nhiệm vụ</label>

            <input type="text"
                   name="taskName"
                   placeholder="Nhập tên nhiệm vụ"
                   maxlength="255"
                   required>

        </div>

        <div class="form-group">

            <label>Quỹ</label>

            <select name="fundId" required>

                <option value="">-- Chọn quỹ --</option>

                <c:forEach var="fund" items="${funds}">

                    <option value="${fund.fundId}">
                        <c:out value="${fund.fundName}"/>
                    </option>

                </c:forEach>

            </select>

        </div>

        <div class="form-group">

            <label>Project</label>

            <select name="projectId" required>

                <option value="">-- Chọn Project --</option>

                <c:forEach var="project" items="${projects}">

                    <option value="${project.projectId}">
                        <c:out value="${project.projectCode}"/>
                        -
                        <c:out value="${project.projectName}"/>
                    </option>

                </c:forEach>

            </select>

        </div>

        <div class="form-group">

            <label>Hạn hoàn thành</label>

            <input type="date"
                   name="deadline"
                   required>

        </div>

        <c:if test="${empty funds or empty projects}">
            <p class="error">
                Chưa có dữ liệu quỹ hoặc Project.
                Vui lòng liên hệ quản trị viên.
            </p>
        </c:if>

        <button type="submit"
                class="btn btn-save"
                ${empty funds or empty projects ? 'disabled' : ''}>
            Khai báo nhiệm vụ
        </button>

        <a class="btn btn-back"
           href="${pageContext.request.contextPath}/dashboard">
            Quay lại
        </a>

    </form>

</div>

</body>
</html>
