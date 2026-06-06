<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%
    String currentPage = (String) request.getAttribute("currentPage");
    if (currentPage == null) {
        String uri = request.getRequestURI();
        if (uri.contains("/managementuser")) currentPage = "manage-users";
        else if (uri.contains("/fines")) currentPage = "fines";
        else if (uri.contains("/admin/books")) currentPage = "books";
        else if (uri.contains("/admin/borrow-return")) currentPage = "borrow-return";
        else currentPage = "dashboard";
    }
%>
<aside class="sidebar">
    <div class="sidebar-logo">
        <div class="logo-icon">📖</div>
        <span class="logo-text">Thư Viện</span>
    </div>

    <ul class="sidebar-menu">
        <li class="menu-label">Tổng quan</li>
        <li>
            <a href="${pageContext.request.contextPath}/admin/dashboard" class="<%= "dashboard".equals(currentPage) ? "active" : "" %>">
                <span class="menu-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect x="3" y="3" width="7" height="7"></rect>
                        <rect x="14" y="3" width="7" height="7"></rect>
                        <rect x="14" y="14" width="7" height="7"></rect>
                        <rect x="3" y="14" width="7" height="7"></rect>
                    </svg>
                </span>
                <span>Dashboard</span>
            </a>
        </li>

        <li class="menu-label">Quản lý</li>
        <li>
            <a href="${pageContext.request.contextPath}/admin/books" class="<%= "books".equals(currentPage) ? "active" : "" %>">
                <span class="menu-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 19.5A2.5 2.5 0 0 1 6.5 17H20"></path>
                        <path d="M6.5 2H20v20H6.5A2.5 2.5 0 0 1 4 19.5v-15A2.5 2.5 0 0 1 6.5 2z"></path>
                    </svg>
                </span>
                <span>Quản lý sách</span>
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/managementuser" class="<%= "manage-users".equals(currentPage) ? "active" : "" %>">
                <span class="menu-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                        <circle cx="9" cy="7" r="4"></circle>
                        <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                        <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                    </svg>
                </span>
                <span>Quản lý độc giả</span>
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/admin/borrow-return" class="<%= "borrow-return".equals(currentPage) ? "active" : "" %>">
                <span class="menu-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polyline points="17 1 21 5 17 9"></polyline>
                        <path d="M3 11V9a4 4 0 0 1 4-4h14"></path>
                        <polyline points="7 23 3 19 7 15"></polyline>
                        <path d="M21 13v2a4 4 0 0 1-4 4H3"></path>
                    </svg>
                </span>
                <span>Mượn & Trả</span>
            </a>
        </li>
        <li>
            <a href="${pageContext.request.contextPath}/fines" class="<%= "fines".equals(currentPage) ? "active" : "" %>">
                <span class="menu-icon">
                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M10.29 3.86L1.82 18a2 2 0 0 0 1.71 3h16.94a2 2 0 0 0 1.71-3L13.71 3.86a2 2 0 0 0-3.42 0z"></path>
                        <line x1="12" y1="9" x2="12" y2="13"></line>
                        <line x1="12" y1="17" x2="12.01" y2="17"></line>
                    </svg>
                </span>
                <span>Xử lý vi phạm</span>
            </a>
        </li>
    </ul>
</aside>
