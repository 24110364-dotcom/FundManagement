
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng ký tài khoản</title>

    <style>
        .register-box {
            max-width: 450px;
            margin: 20px auto;
            padding: 25px;
            border: 1px solid #ddd;
            border-radius: 8px;
        }

        .register-box h2 {
            text-align: center;
            color: #1565c0;
        }

        .register-box label {
            display: block;
            margin-top: 15px;
            font-weight: bold;
        }

        .register-box input {
            width: 100%;
            padding: 12px;
            margin-top: 8px;
            border: 1px solid #ccc;
            border-radius: 5px;
        }

        .register-box button {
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
    </style>
</head>

<body>

    <div class="register-box">

        <h2>ĐĂNG KÝ TÀI KHOẢN</h2>

        <c:if test="${not empty error}">
            <p class="error">
                <c:out value="${error}"/>
            </p>
        </c:if>

        <form action="${pageContext.request.contextPath}/register"
              method="post">

            <label>Họ và tên</label>
            <input type="text" name="fullName"
                   placeholder="Nhập họ và tên" required>

            <label>Email</label>
            <input type="email" name="email"
                   placeholder="Nhập email" required>

            <label>Mật khẩu</label>
            <input type="password" name="password"
                   placeholder="Nhập mật khẩu"
                   minlength="6" required>

            <button type="submit">Đăng ký</button>

        </form>

        <p style="text-align:center">
            Đã có tài khoản?
            <a href="${pageContext.request.contextPath}/login">
                Đăng nhập
            </a>
        </p>

    </div>

</body>
</html>
