
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Thông tin cá nhân</title>
</head>

<body>

    <h2>THÔNG TIN CÁ NHÂN</h2>

    <table>
        <tr>
            <th>Mã thành viên</th>
            <td><c:out value="${sessionScope.userId}"/></td>
        </tr>

        <tr>
            <th>Họ và tên</th>
            <td><c:out value="${sessionScope.user}"/></td>
        </tr>

        <tr>
            <th>Email</th>
            <td><c:out value="${sessionScope.email}"/></td>
        </tr>

        <tr>
            <th>Vai trò</th>
            <td><c:out value="${sessionScope.role}"/></td>
        </tr>
    </table>

    <p>
        <a href="${pageContext.request.contextPath}/logout">
            Đăng xuất
        </a>
    </p>

</body>
</html>
