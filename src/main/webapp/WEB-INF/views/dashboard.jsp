
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<%@ taglib prefix="fmt" uri="jakarta.tags.fmt" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Dashboard quản lý quỹ</title>

<style>
    .dashboard {
        max-width: 1200px;
        margin: 25px auto;
        padding: 20px;
        font-family: Arial, sans-serif;
    }

    .dashboard h2 {
        color: #1565c0;
    }

    .filter-box {
        background: #f4f6f9;
        padding: 20px;
        border-radius: 8px;
        margin-bottom: 25px;
    }

    .filter-box form {
        display: flex;
        align-items: end;
        gap: 15px;
        flex-wrap: wrap;
    }

    .filter-box label {
        display: block;
        margin-bottom: 8px;
        font-weight: bold;
    }

    .filter-box input {
        padding: 10px;
        border: 1px solid #ccc;
        border-radius: 5px;
    }

    .btn-filter, .btn-reset {
        padding: 11px 18px;
        border: none;
        border-radius: 5px;
        color: white;
        text-decoration: none;
        cursor: pointer;
        background: #1565c0;
    }

    .btn-reset {
        background: #757575;
    }

    .stat-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(210px, 1fr));
        gap: 15px;
        margin-bottom: 30px;
    }

    .stat-card {
        background: white;
        border: 1px solid #ddd;
        border-left: 5px solid #1565c0;
        border-radius: 8px;
        padding: 20px;
        box-shadow: 0 2px 5px #00000015;
    }

    .stat-card h3 {
        font-size: 16px;
        margin: 0 0 12px;
        color: #555;
    }

    .stat-card p {
        font-size: 25px;
        font-weight: bold;
        margin: 0;
        color: #1565c0;
    }

    .income {
        border-left-color: #198754;
    }

    .income p {
        color: #198754;
    }

    .expense {
        border-left-color: #dc3545;
    }

    .expense p {
        color: #dc3545;
    }

    .dashboard table {
        width: 100%;
        border-collapse: collapse;
        margin-bottom: 30px;
    }

    .dashboard th, .dashboard td {
        padding: 12px;
        border: 1px solid #ddd;
        text-align: center;
    }

    .dashboard th {
        background: #1565c0;
        color: white;
    }

    .dashboard tbody tr:nth-child(even) {
        background: #f5f5f5;
    }

    .error {
        color: #dc3545;
        margin-top: 15px;
    }
</style>
</head>

<body>

<div class="dashboard">

    <h2>DASHBOARD QUẢN LÝ QUỸ LỚP</h2>

    <p>
        Xin chào,
        <strong><c:out value="${sessionScope.user}"/></strong>!
    </p>

    <!-- Bộ lọc ngày -->
    <div class="filter-box">

        <form action="${pageContext.request.contextPath}/dashboard"
              method="get">

            <div>
                <label>Ngày bắt đầu</label>
                <input type="date" name="startDate"
                       value="${startDate}">
            </div>

            <div>
                <label>Ngày kết thúc</label>
                <input type="date" name="endDate"
                       value="${endDate}">
            </div>

            <button type="submit" class="btn-filter">
                Lọc dữ liệu
            </button>

            <a class="btn-reset"
               href="${pageContext.request.contextPath}/dashboard">
                Đặt lại
            </a>

        </form>

        <c:if test="${not empty error}">
            <p class="error">
                <c:out value="${error}"/>
            </p>
        </c:if>

    </div>

    <!-- Thống kê -->
    <div class="stat-grid">

        <div class="stat-card">
            <h3>Tổng số quỹ</h3>
            <p>${totalFunds}</p>
        </div>

        <div class="stat-card">
            <h3>Tổng số thành viên</h3>
            <p>${totalMembers}</p>
        </div>

        <div class="stat-card">
            <h3>Tổng số nhiệm vụ</h3>
            <p>${totalTasks}</p>
        </div>
		
		<div class="stat-card" style="border-left-color: #e67e22;">
		    <h3>Nhiệm vụ chờ thực hiện</h3>
		    <p style="color: #e67e22;">${pendingTasks}</p>
		</div>

		<div class="stat-card">
		    <h3>Nhiệm vụ đang thực hiện</h3>
		    <p>${inProgressTasks}</p>
		</div>

		<div class="stat-card income">
		    <h3>Nhiệm vụ đã hoàn thành</h3>
		    <p>${completedTasks}</p>
		</div>


        <div class="stat-card">
            <h3>Tổng số giao dịch</h3>
            <p>${totalTransactions}</p>
        </div>

        <div class="stat-card income">
            <h3>Tổng tiền thu</h3>
            <p>
                <fmt:formatNumber value="${totalIncome}"
                    pattern="#,##0.##"/> đ
            </p>
        </div>

        <div class="stat-card expense">
            <h3>Tổng tiền chi</h3>
            <p>
                <fmt:formatNumber value="${totalExpense}"
                    pattern="#,##0.##"/> đ
            </p>
        </div>

        <div class="stat-card">
            <h3>Chênh lệch thu chi</h3>
            <p>
                <fmt:formatNumber value="${balance}"
                    pattern="#,##0.##"/> đ
            </p>
        </div>

    </div>
	
	<!-- Danh sách quỹ -->
	<h2>Danh sách quỹ</h2>

	<table>
	    <thead>
	        <tr>
	            <th>STT</th>
	            <th>Mã quỹ</th>
	            <th>Tên quỹ</th>
	            <th>Mô tả</th>
	            <th>Ngày tạo</th>
	            <th>Số tiền mục tiêu</th>
	        </tr>
	    </thead>

	    <tbody>

	        <c:forEach var="f" items="${funds}"
	                   varStatus="status">

	            <tr>
	                <td>${status.count}</td>
	                <td>${f.fundId}</td>
	                <td><c:out value="${f.fundName}"/></td>
	                <td><c:out value="${f.description}"/></td>
	                <td>${f.createdDate}</td>
	                <td>
	                    <fmt:formatNumber value="${f.targetAmount}"
	                        pattern="#,##0.##"/> đ
	                </td>
	            </tr>

	        </c:forEach>

	        <c:if test="${empty funds}">
	            <tr>
	                <td colspan="6">
	                    Không có dữ liệu quỹ.
	                </td>
	            </tr>
	        </c:if>

	    </tbody>
	</table>
	
	<!-- Danh sách thành viên -->
	<h2>Danh sách thành viên</h2>

	<table>
	    <thead>
	        <tr>
	            <th>STT</th>
	            <th>Mã thành viên</th>
	            <th>Họ và tên</th>
	            <th>Email</th>
	            <th>Vai trò</th>
	        </tr>
	    </thead>

	    <tbody>

	        <c:forEach var="m" items="${members}"
	                   varStatus="status">

	            <tr>
	                <td>${status.count}</td>
	                <td>${m.memberId}</td>
	                <td><c:out value="${m.fullName}"/></td>
	                <td><c:out value="${m.email}"/></td>
	                <td><c:out value="${m.role}"/></td>
	            </tr>

	        </c:forEach>

	        <c:if test="${empty members}">
	            <tr>
	                <td colspan="5">
	                    Không có dữ liệu thành viên.
	                </td>
	            </tr>
	        </c:if>

	    </tbody>
	</table>
	
	<!-- Danh sách nhiệm vụ -->
	<h2>Danh sách nhiệm vụ</h2>
	
	<div style="margin: 15px 0;">
	    <a href="${pageContext.request.contextPath}/tasks/add"
	       style="display:inline-block;
	              background:#198754;
	              color:white;
	              padding:10px 16px;
	              border-radius:5px;
	              text-decoration:none;">
	        + Khai báo nhiệm vụ
	    </a>
	</div>


	<table>
	    <thead>
	        <tr>
	            <th>STT</th>
	            <th>Mã nhiệm vụ</th>
	            <th>Tên nhiệm vụ</th>
	            <th>Quỹ</th>
	            <th>Người thực hiện</th>
	            <th>Hạn hoàn thành</th>
	            <th>Trạng thái</th>
				<th>Thao tác</th>
	        </tr>
	    </thead>

	    <tbody>

	        <c:forEach var="task" items="${tasks}"
	                   varStatus="status">

	            <tr>
	                <td>${status.count}</td>
	                <td>${task.taskId}</td>
	                <td><c:out value="${task.taskName}"/></td>
	                <td><c:out value="${task.fund.fundName}"/></td>
	                <td><c:out value="${task.member.fullName}"/></td>
	                <td>${task.deadline}</td>
	                <td>
	                    <c:choose>
	                        <c:when test="${task.status eq 'PENDING'}">
	                            <span style="color: #e67e22;">
	                                Chờ thực hiện
	                            </span>
	                        </c:when>

	                        <c:when test="${task.status eq 'IN_PROGRESS'}">
	                            <span style="color: #1565c0;">
	                                Đang thực hiện
	                            </span>
	                        </c:when>

	                        <c:when test="${task.status eq 'COMPLETED'}">
	                            <span style="color: #198754;">
	                                Hoàn thành
	                            </span>
	                        </c:when>

	                        <c:otherwise>
	                            <c:out value="${task.status}"/>
	                        </c:otherwise>
	                    </c:choose>
	                </td>
					
					<td>
					    <a href="${pageContext.request.contextPath}/tasks/${task.taskId}"
					       style="display:inline-block;
					              background:#1565c0;
					              color:white;
					              padding:6px 12px;
					              border-radius:4px;
					              text-decoration:none;">
					        Chi tiết
					    </a>
					</td>
	            </tr>

	        </c:forEach>

	        <c:if test="${empty tasks}">
	            <tr>
	                <td colspan="7">
	                    Không có dữ liệu nhiệm vụ.
	                </td>
	            </tr>
	        </c:if>

	    </tbody>
	</table>




    <!-- Danh sách giao dịch -->
    <h2>Danh sách giao dịch</h2>

    <table>
        <thead>
            <tr>
                <th>STT</th>
                <th>Mã giao dịch</th>
                <th>Thành viên</th>
                <th>Loại giao dịch</th>
                <th>Số tiền</th>
                <th>Ngày giao dịch</th>
            </tr>
        </thead>

        <tbody>

            <c:forEach var="t" items="${transactions}"
                       varStatus="status">

                <tr>
                    <td>${status.count}</td>
                    <td>${t.transactionId}</td>
                    <td><c:out value="${t.member.fullName}"/></td>
                    <td><c:out value="${t.transactionType}"/></td>
                    <td>
                        <fmt:formatNumber value="${t.amount}"
                            pattern="#,##0.##"/> đ
                    </td>
                    <td>${t.transactionDate}</td>
                </tr>

            </c:forEach>

            <c:if test="${empty transactions}">
                <tr>
                    <td colspan="6">
                        Không có dữ liệu giao dịch.
                    </td>
                </tr>
            </c:if>

        </tbody>
    </table>

</div>

</body>
</html>
