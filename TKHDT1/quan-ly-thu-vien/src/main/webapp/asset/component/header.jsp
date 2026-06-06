<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="org.library.model.User" %>

<%
    User user = (User) session.getAttribute("user");
    String userName = "Quản trị viên";
    String userInitial = "A";

    if (user != null) {
        userName = user.getFull_Name() != null ? user.getFull_Name() : "Quản trị viên";
        userInitial = userName.substring(0, 1).toUpperCase();
    }
%>

<header class="admin-header">
    <div class="header-search">
        <svg class="search-icon" xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
            <circle cx="11" cy="11" r="8"></circle>
            <line x1="21" y1="21" x2="16.65" y2="16.65"></line>
        </svg>
        <input type="text" placeholder="Tìm kiếm sách, độc giả...">
    </div>

    <div class="header-right">
        <!-- Nút thông báo -->
        <button class="header-btn">
            <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <path d="M18 8A6 6 0 0 0 6 8c0 7-3 9-3 9h18s-3-2-3-9"></path>
                <path d="M13.73 21a2 2 0 0 1-3.46 0"></path>
            </svg>
            <span class="notif-dot"></span>
        </button>

        <!-- Profile với Dropdown -->
        <div class="admin-profile" id="adminProfile">
            <div class="admin-avatar"><%= userInitial %></div>
            <div class="admin-info">
                <div class="admin-name"><%= userName %></div>
                <div class="admin-role">Quản trị viên</div>
            </div>
        </div>

        <!-- Dropdown Menu -->
        <div class="profile-dropdown" id="profileDropdown">
            <a href="${pageContext.request.contextPath}/admin/profile" class="dropdown-item">
                👤 Thông tin tài khoản
            </a>
            <a href="${pageContext.request.contextPath}/admin/change-password" class="dropdown-item">
                🔑 Đổi mật khẩu
            </a>
            <div class="dropdown-divider"></div>
            <a href="${pageContext.request.contextPath}/logout" class="dropdown-item logout">
                🚪 Đăng xuất
            </a>
        </div>
    </div>
</header>

<!-- JavaScript -->
<script>
    document.addEventListener('DOMContentLoaded', function() {
        const profile = document.getElementById('adminProfile');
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