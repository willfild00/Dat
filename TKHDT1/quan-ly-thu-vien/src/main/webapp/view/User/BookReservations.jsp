<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/digital-library.css">
    <title>Đặt Sách - Thư Viện </title>
</head>
<body>

<jsp:include page="/asset/component/user-header.jsp"/>

<div class="main-content">

    <div class="reservation-page">
        <div class="reservation-header">
            <div class="reservation-header-top">
                <svg class="reservation-icon" xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M19 21l-7-5-7 5V5a2 2 0 0 1 2-2h10a2 2 0 0 1 2 2z"></path>
                </svg>
                <h1>Đặt Sách</h1>
            </div>
            <p class="reservation-desc">Tìm kiếm và đặt sách bạn muốn mượn. Tối đa 5 đầu sách cùng lúc.</p>

            <div class="reservation-alert">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="12" cy="12" r="10"></circle>
                    <line x1="12" y1="8" x2="12" y2="12"></line>
                    <line x1="12" y1="16" x2="12.01" y2="16"></line>
                </svg>
                <span>Bạn đã đặt giới hạn số lượng sách Đặt rồi</span>
            </div>

            <div class="reservation-search-toggle" id="searchToggle">
                <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <circle cx="11" cy="11" r="8"></circle>
                    <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                </svg>
                <span>Tìm Sách Để Đặt</span>
                <svg class="toggle-chevron" id="chevronIcon" xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <polyline points="6 9 12 15 18 9"></polyline>
                </svg>
            </div>

            <div class="reservation-search-form" id="searchForm">
                <input type="text" id="searchInput" placeholder="Nhập tên sách, tác giả..." class="reservation-search-input">
                <button class="reservation-search-btn">
                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5" stroke-linecap="round" stroke-linejoin="round">
                        <circle cx="11" cy="11" r="8"></circle>
                        <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
                    </svg>
                    Tìm
                </button>
            </div>
        </div>

        <div class="content-section">
            <div class="section-header">
                <h2>Sách Có Sẵn</h2>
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
                        <p class="book-stock">Còn 3 cuốn</p>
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
                        <p class="book-stock">Còn 5 cuốn</p>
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
                        <p class="book-stock">Còn 2 cuốn</p>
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
                        <p class="book-stock">Còn 4 cuốn</p>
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
                        <p class="book-stock">Còn 6 cuốn</p>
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
                        <p class="book-stock">Còn 3 cuốn</p>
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
                        <p class="book-stock">Còn 1 cuốn</p>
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
                        <p class="book-stock">Còn 2 cuốn</p>
                        <div class="book-actions">
                            <a class="btn-detail" href="#">Chi tiết</a>
                            <a class="btn-borrow" href="#">Đặt sách</a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

</div>

<script>
    const toggle = document.getElementById('searchToggle');
    const form = document.getElementById('searchForm');
    const chevron = document.getElementById('chevronIcon');

    toggle.addEventListener('click', function () {
        form.classList.toggle('open');
        chevron.classList.toggle('rotated');
    });
</script>

</body>
</html>
