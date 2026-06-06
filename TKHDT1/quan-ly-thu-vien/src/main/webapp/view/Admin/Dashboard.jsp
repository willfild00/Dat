<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/admin.css">
    <title>Dashboard - Thư Viện</title>
</head>
<body>

<jsp:include page="/asset/component/navigation.jsp"/>
<jsp:include page="/asset/component/header.jsp"/>

<main class="admin-main">
    <div class="page-header">
        <div>
            <h1>Dashboard</h1>
            <p class="breadcrumb">Tổng quan / <span>Dashboard</span></p>
        </div>
    </div>

    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon navy">
                <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                    <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                </svg>
            </div>
            <div>
                <div class="stat-label">Tổng sách</div>
                <div class="stat-value">12,547</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon green">
                <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                    <circle cx="9" cy="7" r="4"></circle>
                    <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                    <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                </svg>
            </div>
            <div>
                <div class="stat-label">Độc giả</div>
                <div class="stat-value">1,234</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon orange">
                <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                    <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                </svg>
            </div>
            <div>
                <div class="stat-label">Đang mượn</div>
                <div class="stat-value">856</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon red">
                <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="22 12 18 12 15 21 9 3 6 12 2 12"></polyline>
                </svg>
            </div>
            <div>
                <div class="stat-label">Mượn hôm nay</div>
                <div class="stat-value">42</div>
            </div>
        </div>
    </div>

    <div class="dashboard-grid">
        <div class="card">
            <div class="card-body">
                <h3 class="card-title">Sách Được Mượn Nhiều Nhất</h3>
                <div class="popular-list">
                    <div class="popular-item">
                        <div class="popular-rank">1</div>
                        <div class="popular-info">
                            <span class="popular-title">Lập Trình Python</span>
                            <span class="popular-author">John Smith</span>
                        </div>
                        <div class="popular-count">
                            <span class="popular-num">45</span>
                            <span class="popular-label">lượt mượn</span>
                        </div>
                    </div>
                    <div class="popular-item">
                        <div class="popular-rank">2</div>
                        <div class="popular-info">
                            <span class="popular-title">Cấu Trúc Dữ Liệu</span>
                            <span class="popular-author">Jane Doe</span>
                        </div>
                        <div class="popular-count">
                            <span class="popular-num">38</span>
                            <span class="popular-label">lượt mượn</span>
                        </div>
                    </div>
                    <div class="popular-item">
                        <div class="popular-rank">3</div>
                        <div class="popular-info">
                            <span class="popular-title">Thiết Kế Web</span>
                            <span class="popular-author">Bob Wilson</span>
                        </div>
                        <div class="popular-count">
                            <span class="popular-num">32</span>
                            <span class="popular-label">lượt mượn</span>
                        </div>
                    </div>
                    <div class="popular-item">
                        <div class="popular-rank">4</div>
                        <div class="popular-info">
                            <span class="popular-title">Cơ Sở Dữ Liệu</span>
                            <span class="popular-author">Alice Brown</span>
                        </div>
                        <div class="popular-count">
                            <span class="popular-num">28</span>
                            <span class="popular-label">lượt mượn</span>
                        </div>
                    </div>
                    <div class="popular-item">
                        <div class="popular-rank">5</div>
                        <div class="popular-info">
                            <span class="popular-title">Mạng Máy Tính</span>
                            <span class="popular-author">Charlie Davis</span>
                        </div>
                        <div class="popular-count">
                            <span class="popular-num">25</span>
                            <span class="popular-label">lượt mượn</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="card">
            <div class="card-body">
                <h3 class="card-title">Hoạt Động Gần Đây</h3>
                <div class="activity-list">
                    <div class="activity-item">
                        <div class="activity-avatar">NV</div>
                        <div class="activity-info">
                            <span class="activity-user">Nguyễn Văn A</span>
                            <span class="activity-desc">Mượn sách "Lập Trình Python"</span>
                        </div>
                        <span class="activity-time">10 phút trước</span>
                    </div>
                    <div class="activity-item">
                        <div class="activity-avatar">TB</div>
                        <div class="activity-info">
                            <span class="activity-user">Trần Thị B</span>
                            <span class="activity-desc">Trả sách "Cấu Trúc Dữ Liệu"</span>
                        </div>
                        <span class="activity-time">25 phút trước</span>
                    </div>
                    <div class="activity-item">
                        <div class="activity-avatar">LC</div>
                        <div class="activity-info">
                            <span class="activity-user">Lê Văn C</span>
                            <span class="activity-desc">Đăng ký thành viên mới</span>
                        </div>
                        <span class="activity-time">1 giờ trước</span>
                    </div>
                    <div class="activity-item">
                        <div class="activity-avatar">PD</div>
                        <div class="activity-info">
                            <span class="activity-user">Phạm Thị D</span>
                            <span class="activity-desc">Mượn sách "Thiết Kế Web"</span>
                        </div>
                        <span class="activity-time">2 giờ trước</span>
                    </div>
                    <div class="activity-item">
                        <div class="activity-avatar">HE</div>
                        <div class="activity-info">
                            <span class="activity-user">Hoàng Văn E</span>
                            <span class="activity-desc">Trả sách "Cơ Sở Dữ Liệu"</span>
                        </div>
                        <span class="activity-time">3 giờ trước</span>
                    </div>
                </div>
            </div>
        </div>
    </div>
</main>

</body>
</html>
