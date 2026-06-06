<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String activeBorrowTab = request.getParameter("tab");
    if (activeBorrowTab == null || activeBorrowTab.isEmpty()) {
        activeBorrowTab = "requests";
    }
%>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/admin.css">
    <title>Mượn & Trả - Thư Viện</title>
</head>
<body>

<jsp:include page="/asset/component/navigation.jsp"/>
<jsp:include page="/asset/component/header.jsp"/>

<main class="admin-main">
    <div class="page-header">
        <div>
            <h1>Mượn & Trả</h1>
            <p class="breadcrumb">Quản lý / <span>Mượn & Trả</span></p>
        </div>
    </div>

    <div class="stats-grid">
        <div class="stat-card">
            <div class="stat-icon navy">
                <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="22 12 18 12 15 21 9 3 6 12 2 12"></polyline>
                </svg>
            </div>
            <div>
                <div class="stat-label">Yêu cầu đang chờ</div>
                <div class="stat-value">12</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon green">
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
            <div class="stat-icon orange">
                <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10"></circle>
                    <polyline points="12 6 12 12 16 14"></polyline>
                </svg>
            </div>
            <div>
                <div class="stat-label">Quá hạn</div>
                <div class="stat-value">23</div>
            </div>
        </div>
        <div class="stat-card">
            <div class="stat-icon red">
                <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M22 11.08V12a10 10 0 1 1-5.93-9.14"></path>
                    <polyline points="22 4 12 14.01 9 11.01"></polyline>
                </svg>
            </div>
            <div>
                <div class="stat-label">Đã trả hôm nay</div>
                <div class="stat-value">38</div>
            </div>
        </div>
    </div>

    <!-- Tabs -->
    <div class="borrow-tabs">
        <a href="${pageContext.request.contextPath}/admin/borrow-return?tab=requests"
           class="borrow-tab <%= "requests".equals(activeBorrowTab) ? "active" : "" %>">
            Yêu cầu
        </a>
        <a href="${pageContext.request.contextPath}/admin/borrow-return?tab=borrowing"
           class="borrow-tab <%= "borrowing".equals(activeBorrowTab) ? "active" : "" %>">
            Đang mượn
        </a>
    </div>

    <!-- Tab: Yêu cầu -->
    <% if ("requests".equals(activeBorrowTab)) { %>
    <div class="card">
        <div class="card-body">
            <div class="search-bar">
                <div class="search-input-wrap">
                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="11" cy="11" r="8"></circle>
                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                    </svg>
                    <input type="text" placeholder="Tìm kiếm độc giả...">
                </div>
            </div>
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Độc giả</th>
                            <th>Sách</th>
                            <th>Ngày yêu cầu</th>
                            <th>Hạn mượn dự kiến</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>Nguyễn Văn A</strong></td>
                            <td>Lập Trình Python</td>
                            <td>28/05/2026</td>
                            <td>11/06/2026</td>
                            <td>
                                <div class="action-group">
                                    <button class="action-btn action-btn-approve" title="Duyệt">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                            <polyline points="20 6 9 17 4 12"></polyline>
                                        </svg>
                                    </button>
                                    <button class="action-btn action-btn-reject" title="Từ chối">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                            <line x1="18" y1="6" x2="6" y2="18"></line>
                                            <line x1="6" y1="6" x2="18" y2="18"></line>
                                        </svg>
                                    </button>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>Trần Thị B</strong></td>
                            <td>Thiết Kế Web</td>
                            <td>28/05/2026</td>
                            <td>11/06/2026</td>
                            <td>
                                <div class="action-group">
                                    <button class="action-btn action-btn-approve" title="Duyệt">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                            <polyline points="20 6 9 17 4 12"></polyline>
                                        </svg>
                                    </button>
                                    <button class="action-btn action-btn-reject" title="Từ chối">
                                        <svg xmlns="http://www.w3.org/2000/svg" width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                            <line x1="18" y1="6" x2="6" y2="18"></line>
                                            <line x1="6" y1="6" x2="18" y2="18"></line>
                                        </svg>
                                    </button>
                                </div>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
    <% } %>

    <!-- Tab: Đang mượn -->
    <% if ("borrowing".equals(activeBorrowTab)) { %>
    <div class="card">
        <div class="card-body">
            <div class="search-bar">
                <div class="search-input-wrap">
                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="11" cy="11" r="8"></circle>
                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                    </svg>
                    <input type="text" placeholder="Tìm kiếm theo tên độc giả hoặc sách...">
                </div>
            </div>
            <div class="table-wrapper">
                <table>
                    <thead>
                        <tr>
                            <th>Độc giả</th>
                            <th>Sách</th>
                            <th>Ngày mượn</th>
                            <th>Hạn trả</th>
                            <th>Trạng thái</th>
                            <th>Thao tác</th>
                        </tr>
                    </thead>
                    <tbody>
                        <tr>
                            <td><strong>Nguyễn Văn A</strong></td>
                            <td>An Toàn Thông Tin</td>
                            <td>20/04/2026</td>
                            <td>04/05/2026</td>
                            <td><span class="badge badge-red">Quá hạn 22 ngày</span></td>
                            <td>
                                <button class="btn-primary" style="padding:8px 16px;font-size:13px;" onclick="openReturnModal()">Trả sách</button>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>Trần Thị B</strong></td>
                            <td>Cấu Trúc Dữ Liệu</td>
                            <td>10/05/2026</td>
                            <td>24/05/2026</td>
                            <td><span class="badge badge-green">Đang mượn</span></td>
                            <td>
                                <button class="btn-primary" style="padding:8px 16px;font-size:13px;" onclick="openReturnModal()">Trả sách</button>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>Lê Văn C</strong></td>
                            <td>Lập Trình Python</td>
                            <td>15/03/2026</td>
                            <td>29/03/2026</td>
                            <td><span class="badge badge-red">Quá hạn 58 ngày</span></td>
                            <td>
                                <button class="btn-primary" style="padding:8px 16px;font-size:13px;" onclick="openReturnModal()">Trả sách</button>
                            </td>
                        </tr>
                        <tr>
                            <td><strong>Phạm Thị D</strong></td>
                            <td>Học Máy Cơ Bản</td>
                            <td>10/05/2026</td>
                            <td>24/05/2026</td>
                            <td><span class="badge badge-green">Đang mượn</span></td>
                            <td>
                                <button class="btn-primary" style="padding:8px 16px;font-size:13px;" onclick="openReturnModal()">Trả sách</button>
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
                <span class="page-info">1–4 của 856</span>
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

    <!-- Modal Trả Sách -->
    <div id="returnModal" class="modal-overlay">
        <div class="modal-content">
            <div class="modal-header">
                <h2>Xác nhận trả sách</h2>
                <button class="modal-close" onclick="closeReturnModal()">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <line x1="18" y1="6" x2="6" y2="18"></line>
                        <line x1="6" y1="6" x2="18" y2="18"></line>
                    </svg>
                </button>
            </div>
            <div class="modal-body">
                <form id="returnForm">
                    <div class="form-group">
                        <label>Độc giả</label>
                        <input type="text" value="Nguyễn Văn A" readonly>
                    </div>
                    <div class="form-group">
                        <label>Sách</label>
                        <input type="text" value="An Toàn Thông Tin" readonly>
                    </div>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Ngày mượn</label>
                            <input type="text" value="20/04/2026" readonly>
                        </div>
                        <div class="form-group">
                            <label>Hạn trả</label>
                            <input type="text" value="04/05/2026" readonly>
                        </div>
                    </div>
                    <div class="form-group">
                        <label>Tình trạng sách</label>
                        <select>
                            <option value="good">Bình thường</option>
                            <option value="damaged">Hư hỏng</option>
                            <option value="lost">Mất sách</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label>Ghi chú</label>
                        <input type="text" placeholder="Nhập ghi chú (nếu có)">
                    </div>
                    <div class="fine-preview" id="finePreview" style="display:none;">
                        <div class="fine-preview-header">Thông tin phí phạt</div>
                        <div class="fine-preview-row">
                            <span>Phí quá hạn</span>
                            <span>5,000đ x 22 ngày = 110,000đ</span>
                        </div>
                        <div class="fine-preview-total">
                            <span>Tổng phí phạt</span>
                            <span class="fine-amount">110,000 đ</span>
                        </div>
                    </div>
                </form>
            </div>
            <div class="modal-footer">
                <button class="btn-cancel" onclick="closeReturnModal()">Hủy</button>
                <button class="btn-save">Xác nhận trả</button>
            </div>
        </div>
    </div>
    <% } %>
</main>

<script>
    function openReturnModal() {
        document.getElementById('returnModal').classList.add('show');
    }
    function closeReturnModal() {
        document.getElementById('returnModal').classList.remove('show');
    }
    document.getElementById('returnModal').addEventListener('click', function(e) {
        if (e.target === this) closeReturnModal();
    });
</script>

</body>
</html>
