<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/admin.css">
    <title>Xử lý vi phạm - Thư Viện</title>
</head>
<body>

<jsp:include page="/asset/component/navigation.jsp"/>
<jsp:include page="/asset/component/header.jsp"/>

<main class="admin-main">
    <div class="page-header">
        <div>
            <h1>Xử lý vi phạm</h1>
            <p class="breadcrumb">Quản lý / <span>Xử lý vi phạm</span></p>
        </div>
    </div>

    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon navy">📋</div>
            <div class="stat-info">
                <div class="stat-label">Tổng vi phạm</div>
                <div class="stat-value">12</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon orange">⏰</div>
            <div class="stat-info">
                <div class="stat-label">Quá hạn</div>
                <div class="stat-value">7</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon red">🔴</div>
            <div class="stat-info">
                <div class="stat-label">Hư hỏng / Mất</div>
                <div class="stat-value">3</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon green">💰</div>
            <div class="stat-info">
                <div class="stat-label">Tổng tiền phạt</div>
                <div class="stat-value">2,350,000 ₫</div>
            </div>
        </div>
    </div>

    <div class="card">
        <div class="card-body">
            <div class="search-bar">
                <div class="search-input-wrap">
                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="11" cy="11" r="8"></circle>
                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                    </svg>
                    <input type="text" placeholder="Tìm kiếm theo tên độc giả...">
                </div>
                <select style="padding:10px 14px;border:1px solid #e2e8f0;border-radius:8px;font-size:14px;font-family:inherit;color:#334155;outline:none;background:#fff;">
                    <option value="">Loại vi phạm</option>
                    <option value="overdue">Quá hạn</option>
                    <option value="damaged">Hư hỏng</option>
                    <option value="lost">Mất sách</option>
                </select>
            </div>

            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Độc giả</th>
                            <th>Sách</th>
                            <th>Ngày mượn</th>
                            <th>Hạn trả</th>
                            <th>Quá hạn</th>
                            <th>Tình trạng</th>
                            <th>Tiền phạt</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>Nguyễn Văn A</strong></td>
                            <td>An Toàn Thông Tin</td>
                            <td>20/04/2026</td>
                            <td>04/05/2026</td>
                            <td><span class="badge badge-red">22 ngày</span></td>
                            <td><span class="badge badge-yellow">Quá hạn</span></td>
                            <td><strong>110,000 ₫</strong></td>
                            <td>
                                <div class="action-group">
                                    <button class="action-btn action-btn-view" title="Xử lý">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                                            <circle cx="12" cy="12" r="3"></circle>
                                        </svg>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>Lê Văn C</strong></td>
                            <td>Lập Trình Python</td>
                            <td>15/03/2026</td>
                            <td>29/03/2026</td>
                            <td><span class="badge badge-red">58 ngày</span></td>
                            <td><span class="badge badge-orange">Mất sách</span></td>
                            <td><strong>350,000 ₫</strong></td>
                            <td>
                                <div class="action-group">
                                    <button class="action-btn action-btn-view" title="Xử lý">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                                            <circle cx="12" cy="12" r="3"></circle>
                                        </svg>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>Phạm Thị D</strong></td>
                            <td>Học Máy Cơ Bản</td>
                            <td>10/05/2026</td>
                            <td>24/05/2026</td>
                            <td><span class="badge badge-red">2 ngày</span></td>
                            <td><span class="badge badge-yellow">Quá hạn</span></td>
                            <td><strong>10,000 ₫</strong></td>
                            <td>
                                <div class="action-group">
                                    <button class="action-btn action-btn-view" title="Xử lý">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                                            <circle cx="12" cy="12" r="3"></circle>
                                        </svg>
                                    </button>
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>

            <div class="pagination">
                <div class="rows-select">
                    <span>Số hàng:</span>
                    <select>
                        <option>10</option>
                        <option>20</option>
                        <option>50</option>
                    </select>
                </div>
                <span class="page-info">1–3 của 12</span>
                <div class="page-btns">
                    <a href="#">‹</a>
                    <a href="#" class="active">1</a>
                    <a href="#">2</a>
                    <a href="#">3</a>
                    <a href="#">›</a>
                </div>
            </div>
        </div>
    </div>
</main>

</body>
</html>
