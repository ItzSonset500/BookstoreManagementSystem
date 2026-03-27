<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    String role = (String) session.getAttribute("USER_ROLE");
    if(role == null || !role.equals("Admin")) {
        response.sendRedirect("login.jsp?error=Unauthorized");
        return; 
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bảng Điều Khiển - Admin Pro</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>
    <!-- Custom Styles -->
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <style>
        .navbar-custom {
            background: rgba(255, 255, 255, 0.9);
            backdrop-filter: blur(10px);
            border-bottom: 1px solid rgba(0,0,0,0.05);
            box-shadow: var(--shadow-sm);
        }
        .navbar-brand {
            font-weight: 700;
            color: var(--primary-color) !important;
            font-size: 1.5rem;
        }
        .nav-link-custom {
            color: var(--text-muted);
            font-weight: 500;
            transition: color 0.2s;
            margin-left: 1rem;
        }
        .nav-link-custom:hover, .nav-link-custom.active {
            color: var(--primary-color);
        }
        .nav-link-logout {
            color: var(--accent-color);
        }
        .nav-link-logout:hover {
            color: #e11d48;
        }
        .page-title {
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 1.5rem;
        }
        .table-wrapper {
            background: white;
            border-radius: var(--border-radius-lg);
            padding: 0;
            overflow: hidden;
            box-shadow: var(--shadow-sm);
        }
        .table {
            margin-bottom: 0;
        }
        .table thead {
            background-color: #f8fafc;
        }
        .card-header-custom {
            background-color: transparent;
            border-bottom: 1px solid #f1f5f9;
            padding: 1.25rem 1.5rem;
            display: flex;
            align-items: center;
        }
        .card-header-icon {
            background: var(--primary-color);
            color: white;
            width: 32px;
            height: 32px;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 12px;
        }
        .btn-action {
            border-radius: 8px;
            padding: 0.375rem 0.75rem;
        }
        .form-label {
            font-weight: 500;
            font-size: 0.9rem;
            color: var(--text-main);
        }
    </style>
</head>
<body class="bg-light">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light navbar-custom sticky-top py-3">
        <div class="container-fluid px-4">
            <a class="navbar-brand" href="#"><i class="fa-solid fa-book-open me-2"></i>Bookstore Pro</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <li class="nav-item">
                        <a class="nav-link nav-link-custom" href="${pageContext.request.contextPath}/BookServlet"><i class="fa-solid fa-chart-line me-1"></i> Dashboard</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link nav-link-custom" href="${pageContext.request.contextPath}/OrderServlet"><i class="fa-solid fa-file-invoice-dollar me-1"></i> Hóa Đơn</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link nav-link-custom active" href="${pageContext.request.contextPath}/jsp/pos.jsp"><i class="fa-solid fa-cash-register me-1"></i> Bán Hàng</a>
                    </li>

                </ul>
                <div class="d-flex align-items-center">
                    <div class="me-4 text-muted">
                        <i class="fa-regular fa-user-circle me-1"></i> Xin chào, <span class="fw-bold text-dark"><%= session.getAttribute("FULL_NAME") %></span>
                    </div>
                    <a href="${pageContext.request.contextPath}/jsp/login.jsp" class="nav-link-custom nav-link-logout text-decoration-none"><i class="fa-solid fa-arrow-right-from-bracket me-1"></i> Đăng xuất</a>

                </div>
            </div>
        </div>
    </nav>

    <!-- Main Content -->
    <div class="container-fluid px-4 py-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="page-title">Tổng quan hệ thống</h2>
        </div>
        
        <c:if test="${param.msg == 'success'}">
            <div class="alert alert-success alert-dismissible fade show shadow-sm border-0 glass-panel" role="alert">
                <i class="fa-solid fa-check-circle me-2"></i> Thêm sách thành công!
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>
        <c:if test="${param.msg == 'success_edit'}">
            <div class="alert alert-success alert-dismissible fade show shadow-sm border-0 glass-panel" role="alert">
                <i class="fa-solid fa-check-circle me-2"></i> Cập nhật sách thành công!
                <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
            </div>
        </c:if>

        <div class="row g-4">
            <!-- Left Column: Form & Chart -->
            <div class="col-lg-4 animate-up">
                <!-- Add Book Card -->
                <div class="card mb-4 border-0 hover-lift">
                    <div class="card-header card-header-custom">
                        <div class="card-header-icon bg-gradient-success"><i class="fa-solid fa-plus"></i></div>
                        <h5 class="mb-0 fw-bold">Thêm Sách Mới</h5>
                    </div>
                    <div class="card-body p-4">
                        <form action="${pageContext.request.contextPath}/BookServlet" method="POST">
                            <input type="hidden" name="action" value="add">
                            <div class="mb-3">
                                <label class="form-label">Mã sách (ISBN)</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-light border-end-0"><i class="fa-solid fa-barcode text-muted"></i></span>
                                    <input type="text" class="form-control border-start-0" name="txtBookID" required placeholder="Ex: B001">
                                </div>
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Tên sách</label>
                                <input type="text" class="form-control" name="txtTitle" required placeholder="Nhập tên sách">
                            </div>
                            <div class="mb-3">
                                <label class="form-label">Tác giả</label>
                                <input type="text" class="form-control" name="txtAuthor" placeholder="Nhập tên tác giả">
                            </div>
                            <div class="row">
                                <div class="col-6 mb-4">
                                    <label class="form-label">Giá bán (VNĐ)</label>
                                    <input type="number" class="form-control" name="txtPrice" required placeholder="0">
                                </div>
                                <div class="col-6 mb-4">
                                    <label class="form-label">Tồn kho ban đầu</label>
                                    <input type="number" class="form-control" name="txtStock" value="10" min="0">
                                </div>
                            </div>
                            <button type="submit" class="btn btn-success w-100 py-2 fw-bold shadow-sm"><i class="fa-solid fa-floppy-disk me-2"></i>Lưu Thông Tin</button>
                        </form>
                    </div>
                </div>

                <!-- Revenue Chart Card -->
                <div class="card border-0 hover-lift delay-1">
                    <div class="card-header card-header-custom">
                        <div class="card-header-icon bg-gradient-primary"><i class="fa-solid fa-chart-bar"></i></div>
                        <h5 class="mb-0 fw-bold">Doanh Thu Theo Ngày</h5>
                    </div>
                    <div class="card-body p-4">
                        <div style="height: 250px; width: 100%;">
                            <canvas id="revenueChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Right Column: Book List -->
            <div class="col-lg-8 animate-up delay-2">
                <div class="card border-0 h-100 d-flex flex-column hover-lift">
                    <div class="card-header card-header-custom">
                        <div class="card-header-icon" style="background: var(--text-main);"><i class="fa-solid fa-swatchbook"></i></div>
                        <h5 class="mb-0 fw-bold">Kho Sách Hiện Tại</h5>
                        <div class="ms-auto d-flex align-items-center">
                            <div class="input-group me-3" style="width: 250px;">
                                <span class="input-group-text bg-light border-end-0"><i class="fa-solid fa-search text-muted small"></i></span>
                                <input type="text" class="form-control form-control-sm border-start-0" id="bookSearch" placeholder="Tìm sách..." onkeyup="filterDashboardBooks(this.value)">
                            </div>
                            <span class="badge bg-primary text-white px-3 py-2 rounded-pill shadow-sm"><i class="fa-solid fa-boxes-stacked me-1"></i> Tổng: <span id="totalBooksCount">0</span> cuốn</span>
                        </div>
                    </div>
                    <div class="card-body p-0 flex-grow-1 table-wrapper custom-scrollbar" style="max-height: 800px; overflow-y: auto;">
                        <table class="table table-hover align-middle mb-0">
                            <thead class="sticky-top bg-white border-bottom" style="z-index: 1;">
                                <tr>
                                    <th class="ps-4">Mã Sách</th>
                                    <th>Thông Tin Sách</th>
                                    <th class="text-end">Giá (VNĐ)</th>
                                    <th class="text-center">Tồn Kho</th>
                                    <th class="text-center pe-4">Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:choose>
                                    <c:when test="${not empty LIST_BOOKS}">
                                        <c:forEach var="book" items="${LIST_BOOKS}">
                                            <tr class="book-row" 
                                                data-title="${book.title.toLowerCase()}" 
                                                data-author="${book.author.toLowerCase()}"
                                                data-id="${book.bookID}"
                                                data-price="${book.price}"
                                                data-stock="${book.stockQuantity}">
                                                <td class="ps-4 fw-bold text-muted">${book.bookID}</td>
                                                <td>
                                                    <div class="fw-bold text-dark">${book.title}</div>
                                                    <div class="small text-muted"><i class="fa-solid fa-pen-nib me-1"></i>${book.author}</div>
                                                </td>
                                                <td class="text-end fw-bold text-primary">₫<span class="price-format">${book.price}</span></td>
                                                <td class="text-center">
                                                    <c:choose>
                                                        <c:when test="${book.stockQuantity < 5}">
                                                            <span class="badge bg-danger bg-opacity-10 text-danger border border-danger border-opacity-25 px-2 py-1 align-middle"><i class="fa-solid fa-triangle-exclamation me-1"></i>${book.stockQuantity}</span>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <span class="badge bg-success bg-opacity-10 text-success border border-success border-opacity-25 px-2 py-1 align-middle">${book.stockQuantity}</span>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </td>
                                                <td class="text-center pe-4">
                                                    <button class="btn btn-sm btn-outline-primary btn-action" 
                                                        onclick="openEditThisModal(this)">
                                                        <i class="fa-solid fa-pen-to-square"></i> Sửa
                                                    </button>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </c:when>
                                    <c:otherwise>
                                        <tr class="empty-row"><td colspan="5" class="text-center text-muted py-5"><i class="fa-solid fa-box-open fs-1 mb-2 d-block opacity-25"></i>Chưa có dữ liệu sách trong kho.</td></tr>
                                    </c:otherwise>
                                </c:choose>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Edit Book -->
    <div class="modal fade" id="editBookModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <form action="${pageContext.request.contextPath}/BookServlet" method="POST" class="w-100">
                <div class="modal-content border-0 shadow-lg" style="border-radius: 1rem; overflow: hidden;">
                    <div class="modal-header bg-light border-0 py-3">
                        <h5 class="modal-title fw-bold"><i class="fa-solid fa-pen-to-square me-2 text-primary"></i> Sửa Thông Tin Sách</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body p-4">
                        <input type="hidden" name="action" value="edit">
                        <div class="mb-3">
                            <label class="form-label text-muted">Mã sách</label>
                            <input type="text" class="form-control bg-light" name="txtEditBookID" id="editBookID" readonly>
                        </div>
                        <div class="mb-3">
                            <label class="form-label text-muted">Tên sách</label>
                            <input type="text" class="form-control bg-light" id="editTitle" disabled>
                        </div>
                        <div class="row">
                            <div class="col-6 mb-3">
                                <label class="form-label">Giá bán (VNĐ)</label>
                                <input type="number" class="form-control" name="txtEditPrice" id="editPrice" required>
                            </div>
                            <div class="col-6 mb-3">
                                <label class="form-label">Tồn kho</label>
                                <input type="number" class="form-control" name="txtEditStock" id="editStock" required>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer border-0 pb-4 pt-0 px-4">
                        <button type="button" class="btn btn-light" data-bs-dismiss="modal">Hủy</button>
                        <button type="submit" class="btn btn-primary px-4 shadow-sm"><i class="fa-solid fa-check me-2"></i>Cập Nhật</button>
                    </div>
                </div>
            </form>
        </div>
    </div>

    <!-- Bootstrap Bundle -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        // Count total books for badge
        document.addEventListener("DOMContentLoaded", function() {
            let rowCount = document.querySelectorAll("tbody tr:not(.empty-row)").length;
            document.getElementById("totalBooksCount").innerText = rowCount;
            
            // Format existing prices
            document.querySelectorAll('.price-format').forEach(el => {
                let val = parseFloat(el.innerText);
                if(!isNaN(val)) el.innerText = val.toLocaleString('vi-VN');
            });
        });

        function openEditThisModal(btn) {
            let row = btn.closest('.book-row');
            let id = row.getAttribute('data-id');
            let title = row.querySelector('.fw-bold.text-dark').innerText; // Lấy text từ div
            let price = row.getAttribute('data-price');
            let stock = row.getAttribute('data-stock');
            openEditModal(id, title, price, stock);
        }

        function openEditModal(id, title, price, stock) {
            document.getElementById("editBookID").value = id;
            document.getElementById("editTitle").value = title;
            document.getElementById("editPrice").value = price;
            document.getElementById("editStock").value = stock;
            var modal = new bootstrap.Modal(document.getElementById('editBookModal'));
            modal.show();
        }

        function filterDashboardBooks(q) {
            let filter = q.toLowerCase();
            let rows = document.querySelectorAll('.book-row');
            rows.forEach(row => {
                let title = row.getAttribute('data-title');
                let author = row.getAttribute('data-author');
                if(title.includes(filter) || author.includes(filter)) row.style.display = '';
                else row.style.display = 'none';
            });
        }

        // Render Chart
        document.addEventListener("DOMContentLoaded", function() {
            fetch('${pageContext.request.contextPath}/StatsServlet')
                .then(response => response.json())
                .then(data => {
                    const ctx = document.getElementById('revenueChart').getContext('2d');
                    const labels = Object.keys(data);
                    const values = Object.values(data);
                    
                    // Gradient fill for Chart
                    let gradient = ctx.createLinearGradient(0, 0, 0, 250);
                    gradient.addColorStop(0, 'rgba(79, 70, 229, 0.8)');   
                    gradient.addColorStop(1, 'rgba(79, 70, 229, 0.1)');

                    new Chart(ctx, {
                        type: 'bar',
                        data: {
                            labels: labels,
                            datasets: [{
                                label: 'Doanh thu',
                                data: values,
                                backgroundColor: gradient,
                                borderColor: '#4f46e5',
                                borderWidth: 0,
                                borderRadius: 6,
                                barPercentage: 0.6
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            plugins: {
                                legend: { display: false },
                                tooltip: {
                                    backgroundColor: 'rgba(17, 24, 39, 0.9)',
                                    padding: 12,
                                    titleFont: { family: 'Inter', size: 14 },
                                    bodyFont: { family: 'Inter', size: 14, weight: 'bold' },
                                    callbacks: {
                                        label: function(context) {
                                            return ' ₫' + context.raw.toLocaleString('vi-VN');
                                        }
                                    }
                                }
                            },
                            scales: {
                                y: {
                                    beginAtZero: true,
                                    grid: { borderDash: [4, 4], color: '#e5e7eb' },
                                    ticks: {
                                        font: { family: 'Inter' },
                                        callback: function(value) { return '₫' + value.toLocaleString('vi-VN'); }
                                    }
                                },
                                x: {
                                    grid: { display: false },
                                    ticks: { font: { family: 'Inter' } }
                                }
                            }
                        }
                    });
                })
                .catch(err => console.error("Lỗi lấy dữ liệu chart: ", err));
        });
    </script>
</body>
</html>
