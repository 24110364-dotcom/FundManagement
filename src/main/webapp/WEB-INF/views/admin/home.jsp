
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Trang quản trị</title>
</head>
<body>

    <h1>Trang quản trị quỹ lớp</h1>
    <p>Chào mừng quản trị viên đến với hệ thống.</p>

    <h2>Danh sách quỹ đang quản lý</h2>

    <table border="1" cellpadding="10" cellspacing="0">
        <thead>
            <tr>
                <th>Mã quỹ</th>
                <th>Tên quỹ</th>
                <th>Mô tả</th>
                <th>Ngày tạo</th>
                <th>Số tiền mục tiêu</th>
            </tr>
        </thead>

        <tbody>
            <c:forEach var="fund" items="${funds}">
                <tr>
                    <td><c:out value="${fund.fundId}"/></td>
                    <td><c:out value="${fund.fundName}"/></td>
                    <td><c:out value="${fund.description}"/></td>
                    <td><c:out value="${fund.createdDate}"/></td>
                    <td><c:out value="${fund.targetAmount}"/> VNĐ</td>
                </tr>
            </c:forEach>

            <c:if test="${empty funds}">
                <tr>
                    <td colspan="5">Chưa có dữ liệu quỹ.</td>
                </tr>
            </c:if>
        </tbody>
    </table>

</body>
</html>
