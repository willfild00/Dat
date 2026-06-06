<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.library.model.User" %>
<%
    String currentUri = request.getRequestURI();
    String ctxPath = request.getContextPath();

    boolean isHome = currentUri.contains("/home") || currentUri.contains("/UserHome") || currentUri.contains("/view/User/index.jsp");
    boolean isBooks = currentUri.contains("/books") || currentUri.contains("/BookReservations");
    boolean isProfile = currentUri.contains("/profile") || currentUri.contains("/UserProfile");

    User user = (User) session.getAttribute("user");
    String userName = "Độc giả";
    String userInitial = "Đ";
    if (user != null) {
        userName = user.getFull_Name();
        userInitial = userName != null && !userName.isEmpty() ? userName.substring(0, 1).toUpperCase() : "Đ";
    }
%>
<nav class="user-nav">
    <div class="nav-inner">
        <a href="${pageContext.request.contextPath}/home" class="nav-logo">
            <svg class="nav-logo-icon" xmlns="http://www.w3.org/2000/svg" width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
            </svg>
            <span class="nav-logo-text">Thư Viện</span>
        </a>

        <ul class="nav-links">
            <li><a href="${pageContext.request.contextPath}/home" class="nav-link <%= isHome ? "active" : "" %>">Trang Chủ</a></li>
            <li><a href="${pageContext.request.contextPath}/books" class="nav-link <%= isBooks ? "active" : "" %>">Đặt Sách</a></li>
            <li><a href="${pageContext.request.contextPath}/profile" class="nav-link <%= isProfile ? "active" : "" %>">Cá Nhân</a></li>
        </ul>

        <!-- Phần Profile - Đã thêm dropdown -->
        <div class="nav-profile" id="navProfile">
            <div class="profile-avatar"><%= userInitial %></div>
            <div class="profile-info">
                <span class="profile-name"><%= userName %></span>
                <span class="profile-role">Độc giả</span>
            </div>
        </div>

        <!-- Dropdown Menu -->
        <div class="profile-dropdown" id="profileDropdown">
            <a href="${pageContext.request.contextPath}/profile" class="dropdown-item">
                👤 Thông tin cá nhân
            </a>
            <a href="${pageContext.request.contextPath}/user/borrow-history" class="dropdown-item">
                📚 Lịch sử mượn sách
            </a>
            <div class="dropdown-divider"></div>
            <a href="${pageContext.request.contextPath}/logout" class="dropdown-item logout">
                🚪 Đăng xuất
            </a>
        </div>
    </div>
</nav>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const profile = document.getElementById('navProfile');
        const dropdown = document.getElementById('profileDropdown');

        profile.addEventListener('click', function(e) {
            e.stopPropagation();
            dropdown.classList.toggle('show');
        });

        document.addEventListener('click', function() {
            dropdown.classList.remove('show');
        });
    });
</script>
