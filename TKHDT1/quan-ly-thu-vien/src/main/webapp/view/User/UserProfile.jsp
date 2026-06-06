<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String activeTab = request.getParameter("tab");
    if (activeTab == null || activeTab.isEmpty()) {
        activeTab = "info";
    }
%>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/digital-library.css">
    <title>Cá Nhân - Thư Viện </title>
</head>
<body>

<jsp:include page="/asset/component/user-header.jsp"/>

<div class="main-content">

    <div class="profile-page">
        <!-- Profile Header -->
        <div class="profile-hero">
            <div class="profile-avatar-large">T</div>
            <div class="profile-hero-info">
                <h1>Trần Thị Bình</h1>
                <p class="profile-hero-role">Độc giả</p>
                <p class="profile-hero-email">tranthibinh@example.com</p>
            </div>
        </div>

        <!-- Tabs -->
        <div class="profile-tabs">
            <a href="${pageContext.request.contextPath}/profile?tab=info"
               class="profile-tab <%= "info".equals(activeTab) ? "active" : "" %>">
                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                    <circle cx="12" cy="7" r="4"></circle>
                </svg>
                Thông Tin
            </a>
            <a href="${pageContext.request.contextPath}/profile?tab=history"
               class="profile-tab <%= "history".equals(activeTab) ? "active" : "" %>">
                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10"></circle>
                    <polyline points="12 6 12 12 16 14"></polyline>
                </svg>
                Lịch Sử Mượn/Trả
            </a>
            <a href="${pageContext.request.contextPath}/profile?tab=violations"
               class="profile-tab <%= "violations".equals(activeTab) ? "active" : "" %>">
                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path>
                    <line x1="12" y1="9" x2="12" y2="13"></line>
                    <line x1="12" y1="17" x2="12.01" y2="17"></line>
                </svg>
                Vi Phạm
            </a>
        </div>

        <!-- Tab: Thông Tin -->
        <% if ("info".equals(activeTab)) { %>
        <div class="profile-card">
            <div class="profile-card-header">
                <h2>Thông Tin Cá Nhân</h2>
            </div>
            <div class="profile-details">
                <div class="profile-detail-row">
                    <span class="profile-detail-label">Họ và tên</span>
                    <span class="profile-detail-value">Trần Thị Bình</span>
                </div>
                <div class="profile-detail-row">
                    <span class="profile-detail-label">Email</span>
                    <span class="profile-detail-value">tranthibinh@example.com</span>
                </div>
                <div class="profile-detail-row">
                    <span class="profile-detail-label">Số điện thoại</span>
                    <span class="profile-detail-value">0123 456 789</span>
                </div>
                <div class="profile-detail-row">
                    <span class="profile-detail-label">Vai trò</span>
                    <span class="profile-detail-value">Độc giả</span>
                </div>
                <div class="profile-detail-row">
                    <span class="profile-detail-label">Ngày tham gia</span>
                    <span class="profile-detail-value">15/01/2024</span>
                </div>
            </div>
        </div>
        <% } %>

        <!-- Tab: Lịch Sử Mượn/Trả -->
        <% if ("history".equals(activeTab)) { %>
        <div class="profile-card">
            <div class="profile-card-header">
                <h2>Lịch Sử Mượn/Trả Sách</h2>
            </div>
            <div class="profile-search-bar">
                <div class="profile-search-wrap">
                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="11" cy="11" r="8"></circle>
                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                    </svg>
                    <input type="text" id="historySearch" placeholder="Tìm kiếm theo tên sách hoặc mã phiếu..." onkeyup="filterHistory()">
                </div>
                <button class="profile-search-submit" onclick="filterHistory()">Tìm kiếm</button>
            </div>
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Mã phiếu</th>
                            <th>Tên sách</th>
                            <th>Ngày mượn</th>
                            <th>Hạn trả</th>
                            <th>Ngày trả</th>
                            <th>Trạng thái</th>
                        </tr>
                    </thead>
                    <tbody id="historyTable">
                        <tr>
                            <td>MP001</td>
                            <td>An Toàn Thông Tin</td>
                            <td>2024-01-15</td>
                            <td>2024-01-29</td>
                            <td>2024-01-28</td>
                            <td><span class="badge badge-green">Đã trả</span></td>
                        </tr>
                        <tr>
                            <td>MP002</td>
                            <td>Lập Trình Python</td>
                            <td>2024-02-01</td>
                            <td>2024-02-15</td>
                            <td>2024-02-20</td>
                            <td><span class="badge badge-red">Quá hạn</span></td>
                        </tr>
                        <tr>
                            <td>MP003</td>
                            <td>Cơ Sở Dữ Liệu</td>
                            <td>2024-03-10</td>
                            <td>2024-03-24</td>
                            <td>-</td>
                            <td><span class="badge badge-yellow">Đang mượn</span></td>
                        </tr>
                        <tr>
                            <td>MP004</td>
                            <td>Trí Tuệ Nhân Tạo</td>
                            <td>2023-12-05</td>
                            <td>2023-12-19</td>
                            <td>2023-12-18</td>
                            <td><span class="badge badge-green">Đã trả</span></td>
                        </tr>
                        <tr>
                            <td>MP005</td>
                            <td>Mạng Máy Tính</td>
                            <td>2024-04-20</td>
                            <td>2024-05-04</td>
                            <td>-</td>
                            <td><span class="badge badge-yellow">Đang mượn</span></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        <% } %>

        <!-- Tab: Vi Phạm -->
        <% if ("violations".equals(activeTab)) { %>
        <div class="violations-summary">
            <div class="violations-summary-icon">
                <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path>
                    <line x1="12" y1="9" x2="12" y2="13"></line>
                    <line x1="12" y1="17" x2="12.01" y2="17"></line>
                </svg>
            </div>
            <div class="violations-summary-text">
                <p class="violations-summary-label">Tổng tiền vi phạm chưa thanh toán</p>
                <p class="violations-summary-amount">150,000 đ</p>
            </div>
        </div>

        <div class="profile-card">
            <div class="profile-card-header">
                <h2>Chi Tiết Vi Phạm</h2>
            </div>
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Mã vi phạm</th>
                            <th>Tên sách</th>
                            <th>Loại vi phạm</th>
                            <th>Ngày vi phạm</th>
                            <th>Phí phạt</th>
                            <th>Trạng thái</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td>VP001</td>
                            <td>Lập Trình Python</td>
                            <td>Trả muộn (5 ngày)</td>
                            <td>2024-02-20</td>
                            <td class="text-red">50,000 đ</td>
                            <td><span class="badge badge-red">Chưa thanh toán</span></td>
                        </tr>
                        <tr>
                            <td>VP002</td>
                            <td>An Toàn Thông Tin</td>
                            <td>Làm hỏng sách</td>
                            <td>2024-03-15</td>
                            <td class="text-red">100,000 đ</td>
                            <td><span class="badge badge-red">Chưa thanh toán</span></td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        <% } %>
    </div>

</div>

<script>
    function filterHistory() {
        const input = document.getElementById('historySearch');
        const filter = input.value.toLowerCase();
        const table = document.getElementById('historyTable');
        const rows = table.getElementsByTagName('tr');

        for (let i = 0; i < rows.length; i++) {
            const cells = rows[i].getElementsByTagName('td');
            let found = false;
            for (let j = 0; j < cells.length; j++) {
                const txt = cells[j].textContent || cells[j].innerText;
                if (txt.toLowerCase().indexOf(filter) > -1) {
                    found = true;
                    break;
                }
            }
            rows[i].style.display = found ? '' : 'none';
        }
    }
</script>

</body>
</html>
