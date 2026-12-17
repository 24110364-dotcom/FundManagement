
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title><sitemesh:write property="title"/></title>

    <style>
        * {
            box-sizing: border-box;
        }

        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: #f4f6f9;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        header {
            background: #263238;
            color: white;
            padding: 20px 40px;
        }

        header h2 {
            margin: 0 0 20px;
        }

        nav a {
            color: white;
            text-decoration: none;
            margin-right: 25px;
            font-weight: bold;
        }

        nav a:hover {
            text-decoration: underline;
        }

        main {
            width: 90%;
            margin: 30px auto;
            padding: 25px;
            background: white;
            border-radius: 8px;
            flex: 1;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th, td {
            padding: 12px;
            border: 1px solid #ddd;
            text-align: center;
        }

        th {
            background: #cfd8dc;
        }

        footer {
            background: #263238;
            color: white;
            padding: 20px;
            text-align: center;
        }
    </style>

    <sitemesh:write property="head"/>
</head>

<body>

    <header>
        <h2>ADMIN - QUẢN LÝ QUỸ LỚP</h2>

        <nav>
            <a href="${pageContext.request.contextPath}/admin">
                Trang chủ
            </a>

            <a href="${pageContext.request.contextPath}/products">
                Sản phẩm
            </a>

            <c:choose>
                <c:when test="${empty sessionScope.user}">
                    <a href="${pageContext.request.contextPath}/login">
                        Đăng nhập
                    </a>
                </c:when>

                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/profile">
                        Profile
                    </a>
					
					<a href="${pageContext.request.contextPath}/admin/tasks">
					    Quản lý nhiệm vụ
					</a>

					<a href="${pageContext.request.contextPath}/admin/projects">
					    Project
					</a>

					<a href="${pageContext.request.contextPath}/admin/categories">
					    Category
					</a>
                </c:otherwise>
            </c:choose>

            <a href="${pageContext.request.contextPath}/logout">
                Đăng xuất
            </a>
        </nav>
    </header>

    <main>
        <sitemesh:write property="body"/>
    </main>

    <footer>
        <p>Họ tên: Nguyễn Quốc Trung</p>
        <p>MSSV: 24110364</p>
        <p>Mã đề: 3</p>
    </footer>

</body>
</html>
