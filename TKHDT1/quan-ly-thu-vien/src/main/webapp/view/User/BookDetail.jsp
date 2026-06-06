<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!doctype html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <link rel="stylesheet" href="${pageContext.request.contextPath}/asset/css/digital-library.css">
    <title>Chi Tiết Sách - Thư Viện</title>
    <style>
        .book-detail-container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 20px;
        }
        .book-detail {
            display: grid;
            grid-template-columns: 320px 1fr;
            gap: 40px;
            background: white;
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.08);
        }
        .book-cover-large {
            width: 100%;
            height: 420px;
            background: #f1f5f9;
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            border: 1px solid #e2e8f0;
        }
        .book-cover-large svg {
            width: 180px;
            height: 240px;
            opacity: 0.7;
        }
        .book-info h1 {
            font-size: 28px;
            margin-bottom: 8px;
            color: #1e2937;
        }
        .book-author {
            font-size: 18px;
            color: #64748b;
            margin-bottom: 20px;
        }
        .book-meta {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 16px;
            margin: 24px 0;
        }
        .meta-item {
            background: #f8fafc;
            padding: 12px 16px;
            border-radius: 8px;
        }
        .meta-label {
            font-size: 13px;
            color: #64748b;
        }
        .meta-value {
            font-weight: 600;
            color: #1e2937;
        }
        .book-description {
            line-height: 1.7;
            color: #334155;
            margin: 24px 0;
        }
        .status-available {
            color: #10b981;
            background: #ecfdf5;
            padding: 6px 12px;
            border-radius: 9999px;
            font-size: 14px;
            font-weight: 500;
        }
        .action-buttons {
            display: flex;
            gap: 12px;
            margin-top: 30px;
        }
        .btn-borrow-large {
            padding: 14px 32px;
            font-size: 16px;
            font-weight: 600;
        }
        .related-books {
            margin-top: 60px;
        }
    </style>
</head>
<body>

<jsp:include page="/asset/component/user-header.jsp"/>

<div class="main-content">
    <div class="book-detail-container">
        <!-- Breadcrumb -->
        <div class="breadcrumb">
            <a href="${pageContext.request.contextPath}/user/home">Trang chủ</a>
            <span>›</span>
            <a href="${pageContext.request.contextPath}/books">Sách</a>
            <span>›</span>
            <span class="active">Chi tiết sách</span>
        </div>

        <div class="book-detail">
            <!-- Left: Cover -->
            <div>
                <div class="book-cover-large">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="1.5" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                        <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                        <path d="M12 6v7"></path>
                        <path d="M9 9l3-3 3 3"></path>
                    </svg>
                </div>
                <div style="margin-top: 20px; text-align: center;">
                    <span class="status-available">● Còn sách (3 cuốn)</span>
                </div>
            </div>

            <!-- Right: Info -->
            <div class="book-info">
                <h1>An Toàn Thông Tin</h1>
                <p class="book-author">Tác giả: Nguyễn Văn A</p>

                <div class="book-meta">
                    <div class="meta-item">
                        <div class="meta-label">ISBN</div>
                        <div class="meta-value">978-604-123-456-7</div>
                    </div>
                    <div class="meta-item">
                        <div class="meta-label">Nhà xuất bản</div>
                        <div class="meta-value">NXB Giáo Dục</div>
                    </div>
                    <div class="meta-item">
                        <div class="meta-label">Năm xuất bản</div>
                        <div class="meta-value">2024</div>
                    </div>
                    <div class="meta-item">
                        <div class="meta-label">Thể loại</div>
                        <div class="meta-value">Công nghệ thông tin</div>
                    </div>
                    <div class="meta-item">
                        <div class="meta-label">Số trang</div>
                        <div class="meta-value">320 trang</div>
                    </div>
                    <div class="meta-item">
                        <div class="meta-label">Ngôn ngữ</div>
                        <div class="meta-value">Tiếng Việt</div>
                    </div>
                </div>

                <div class="book-description">
                    <h3>Mô tả sách</h3>
                    <p>
                        Cuốn sách cung cấp kiến thức toàn diện về an toàn thông tin, bảo mật mạng và các mối đe dọa
                        an ninh mạng trong thời đại số. Phù hợp cho sinh viên CNTT, lập trình viên và những ai quan tâm
                        đến lĩnh vực bảo mật.
                    </p>
                </div>

                <div class="action-buttons">
                    <button class="btn-primary btn-borrow-large" onclick="borrowBook()">
                        📚 Đặt mượn sách
                    </button>
                    <button class="btn-secondary" style="padding:14px 24px;">
                        ❤️ Yêu thích
                    </button>
                </div>
            </div>
        </div>

        <!-- Related Books -->
        <div class="related-books">
            <div class="section-header">
                <h2>Sách liên quan</h2>
            </div>
            <div class="book-grid">
                <!-- Có thể copy từ UserHome.jsp -->
                <div class="book-card">...</div>
                <!-- Thêm các sách tương tự -->
            </div>
        </div>
    </div>
</div>

<script>
    function borrowBook() {
        alert("Đã thêm vào danh sách đặt sách! (Bạn sẽ được chuyển hướng đến trang xác nhận)");
        // window.location.href = "${pageContext.request.contextPath}/reservations";
    }
</script>

</body>
</html>