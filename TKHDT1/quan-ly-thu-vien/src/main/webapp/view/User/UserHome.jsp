<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/digital-library.css">
    <title>Trang chủ - Thư Viện </title>
</head>
<body>

<jsp:include page="/asset/component/user-header.jsp"/>

<div class="main-content">

    <div class="hero-section">
        <h1 class="hero-title">Chào Mừng Đến Với Hệ Thống Thư Viện</h1>
        <p class="hero-subtitle">Khám phá kho tàng tri thức với hàng ngàn đầu sách</p>

        <div class="hero-stats">
            <div class="hero-stat">
                <div class="hero-stat-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                        <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                    </svg>
                </div>
                <div>
                    <div class="hero-stat-value">12 đầu sách</div>
                    <div class="hero-stat-label">Đa dạng thể loại</div>
                </div>
            </div>
            <div class="hero-stat">
                <div class="hero-stat-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M12 22s8-4 8-10V5l-8-3-8 3v7c0 6 8 10 8 10z"></path>
                    </svg>
                </div>
                <div>
                    <div class="hero-stat-value">Miễn phí</div>
                    <div class="hero-stat-label">Không mất phí</div>
                </div>
            </div>
            <div class="hero-stat">
                <div class="hero-stat-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="12" cy="12" r="10"></circle>
                        <polyline points="12 6 12 12 16 14"></polyline>
                    </svg>
                </div>
                <div>
                    <div class="hero-stat-value">14 ngày</div>
                    <div class="hero-stat-label">Thời gian mượn</div>
                </div>
            </div>
        </div>

        <form class="hero-search" action="${pageContext.request.contextPath}/books" method="get">
            <input type="text" name="q" placeholder="Tìm kiếm sách...">
            <button class="search-btn" type="submit">
                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="11" cy="11" r="8"></circle>
                    <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                </svg>
                Tìm kiếm
            </button>
        </form>
    </div>

    <div class="content-section">
        <div class="section-header">
            <h2>Kho Sách</h2>
            <a href="#">Xem tất cả →</a>
        </div>

        <div class="book-grid">
            <div class="book-card">
                <div class="book-cover">
                    <svg class="book-cover-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                        <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                        <path d="M12 6v7"></path>
                        <path d="M9 9l3-3 3 3"></path>
                    </svg>
                </div>
                <div class="book-info">
                    <h3>An Toàn Thông Tin</h3>
                    <p class="author">Nguyễn Văn A</p>
                    <div class="book-actions">
                        <a class="btn-detail" href="#">Chi tiết</a>
                        <a class="btn-borrow" href="#">Đặt sách</a>
                    </div>
                </div>
            </div>

            <div class="book-card">
                <div class="book-cover">
                    <svg class="book-cover-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                        <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                        <path d="M12 6v7"></path>
                        <path d="M9 9l3-3 3 3"></path>
                    </svg>
                </div>
                <div class="book-info">
                    <h3>Lập Trình Python</h3>
                    <p class="author">Trần Thị B</p>
                    <div class="book-actions">
                        <a class="btn-detail" href="#">Chi tiết</a>
                        <a class="btn-borrow" href="#">Đặt sách</a>
                    </div>
                </div>
            </div>

            <div class="book-card">
                <div class="book-cover">
                    <svg class="book-cover-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                        <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                        <path d="M12 6v7"></path>
                        <path d="M9 9l3-3 3 3"></path>
                    </svg>
                </div>
                <div class="book-info">
                    <h3>Trí Tuệ Nhân Tạo</h3>
                    <p class="author">Lê Văn C</p>
                    <div class="book-actions">
                        <a class="btn-detail" href="#">Chi tiết</a>
                        <a class="btn-borrow" href="#">Đặt sách</a>
                    </div>
                </div>
            </div>

            <div class="book-card">
                <div class="book-cover">
                    <svg class="book-cover-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                        <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                        <path d="M12 6v7"></path>
                        <path d="M9 9l3-3 3 3"></path>
                    </svg>
                </div>
                <div class="book-info">
                    <h3>Cấu Trúc Dữ Liệu & Giải Thuật</h3>
                    <p class="author">Phạm Thị D</p>
                    <div class="book-actions">
                        <a class="btn-detail" href="#">Chi tiết</a>
                        <a class="btn-borrow" href="#">Đặt sách</a>
                    </div>
                </div>
            </div>

            <div class="book-card">
                <div class="book-cover">
                    <svg class="book-cover-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                        <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                        <path d="M12 6v7"></path>
                        <path d="M9 9l3-3 3 3"></path>
                    </svg>
                </div>
                <div class="book-info">
                    <h3>Học Máy Cơ Bản</h3>
                    <p class="author">Hoàng Văn E</p>
                    <div class="book-actions">
                        <a class="btn-detail" href="#">Chi tiết</a>
                        <a class="btn-borrow" href="#">Đặt sách</a>
                    </div>
                </div>
            </div>

            <div class="book-card">
                <div class="book-cover">
                    <svg class="book-cover-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                        <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                        <path d="M12 6v7"></path>
                        <path d="M9 9l3-3 3 3"></path>
                    </svg>
                </div>
                <div class="book-info">
                    <h3>Phân Tích Dữ Liệu Với Pandas</h3>
                    <p class="author">Ngô Thị F</p>
                    <div class="book-actions">
                        <a class="btn-detail" href="#">Chi tiết</a>
                        <a class="btn-borrow" href="#">Đặt sách</a>
                    </div>
                </div>
            </div>

            <div class="book-card">
                <div class="book-cover">
                    <svg class="book-cover-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                        <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                        <path d="M12 6v7"></path>
                        <path d="M9 9l3-3 3 3"></path>
                    </svg>
                </div>
                <div class="book-info">
                    <h3>Hệ Quản Trị Cơ Sở Dữ Liệu</h3>
                    <p class="author">Đặng Văn G</p>
                    <div class="book-actions">
                        <a class="btn-detail" href="#">Chi tiết</a>
                        <a class="btn-borrow" href="#">Đặt sách</a>
                    </div>
                </div>
            </div>

            <div class="book-card">
                <div class="book-cover">
                    <svg class="book-cover-icon" xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                        <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                        <path d="M12 6v7"></path>
                        <path d="M9 9l3-3 3 3"></path>
                    </svg>
                </div>
                <div class="book-info">
                    <h3>Mạng Máy Tính</h3>
                    <p class="author">Bùi Thị H</p>
                    <div class="book-actions">
                        <a class="btn-detail" href="#">Chi tiết</a>
                        <a class="btn-borrow" href="#">Đặt sách</a>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>

</body>
</html>
