
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng nhập</title>

    <style>
        .login-box {
            max-width: 450px;
            margin: 20px auto;
            padding: 25px;
            border: 1px solid #ddd;
            border-radius: 8px;
        }

        .login-box h2 {
            text-align: center;
            color: #1565c0;
        }

        .login-box label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        .login-box input {
            width: 100%;
            padding: 12px;
            margin-top: 8px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .login-box button {
            width: 100%;
            padding: 12px;
            margin-top: 20px;
            background: #1565c0;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .error {
            color: red;
            text-align: center;
        }

        .success {
            color: green;
            text-align: center;
        }
    </style>
</head>

<body>

    <div class="login-box">

        <h2>ĐĂNG NHẬP</h2>

        <c:if test="${param.registered == 'true'}">
            <p class="success">
                Đăng ký thành công! Vui lòng đăng nhập.
            </p>
        </c:if>

        <c:if test="${not empty error}">
            <p class="error">
                <c:out value="${error}"/>
            </p>
        </c:if>

        <form action="${pageContext.request.contextPath}/login"
              method="post">

            <label>Email</label>
            <input type="email" name="email"
                   placeholder="Nhập email" required>

            <label>Mật khẩu</label>
            <input type="password" name="password"
                   placeholder="Nhập mật khẩu" required>

            <button type="submit">Đăng nhập</button>

        </form>

        <p style="text-align:center">
            Chưa có tài khoản?
            <a href="${pageContext.request.contextPath}/register">
                Đăng ký ngay
            </a>
        </p>

    </div>

</body>
</html>
