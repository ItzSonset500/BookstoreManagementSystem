<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
    String role = (String) session.getAttribute("USER_ROLE");
    if(role == null) {
        response.sendRedirect("login.jsp?error=Unauthorized");
        return; 
    }
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh Sách Hóa Đơn - Admin Pro</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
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
        
        /* Modal Invoice Styles */
        .invoice-paper {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.05);
            font-family: 'Courier New', Courier, monospace;
        }
        .invoice-table th, .invoice-table td {
            border-color: #e2e8f0;
            padding: 0.5rem;
        }
        .dashed-divider {
            border-top: 1px dashed #cbd5e1;
            margin: 15px 0;
        }

        /* Print Styles cho Hoá Đơn */
        @media print {
            @page {
                size: auto;
                margin: 0mm;
            }
            body {
                margin: 0;
                padding: 0;
                background: white;
            }
            nav, .container-fluid, .modal-footer, .btn-close, .modal-header {
                display: none !important;
            }
            .modal {
                position: absolute;
                left: 0;
                top: 0;
                margin: 0;
                padding: 0;
                overflow: visible !important;
                display: block !important;
            }
            .modal-dialog {
                max-width: 100% !important;
                width: 100% !important;
                margin: 0 !important;
                padding: 0 !important;
            }
            .modal-content {
                border: none !important;
                box-shadow: none !important;
            }
            .modal-body {
                padding: 0 !important;
            }
            #printSection {
                visibility: visible !important;
                display: block !important;
                width: 80mm !important; /* Typical receipt width */
                box-shadow: none !important;
                border: none !important;
                margin: 0 auto !important; /* Center on page */
                padding: 10px !important;
                background: white !important;
            }

            body * {
                visibility: hidden;
            }
            #printSection, #printSection * {
                visibility: visible;
            }
        }

    </style>
</head>
<body class="bg-light custom-scrollbar">
    <!-- Navbar -->
    <nav class="navbar navbar-expand-lg navbar-light navbar-custom sticky-top py-3">
        <div class="container-fluid px-4">
            <a class="navbar-brand" href="#"><i class="fa-solid fa-book-open me-2"></i>Bookstore Pro</a>
            <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                <span class="navbar-toggler-icon"></span>
            </button>
            <div class="collapse navbar-collapse" id="navbarNav">
                <ul class="navbar-nav me-auto mb-2 mb-lg-0">
                    <% if("Admin".equals(role)) { %>
                    <li class="nav-item">
                        <a class="nav-link nav-link-custom" href="${pageContext.request.contextPath}/BookServlet"><i class="fa-solid fa-chart-line me-1"></i> Dashboard</a>
                    </li>
                    <% } %>
                    <li class="nav-item">
                        <a class="nav-link nav-link-custom active" href="#"><i class="fa-solid fa-file-invoice-dollar me-1"></i> Hóa Đơn</a>
                    </li>
                    <li class="nav-item">
                        <a class="nav-link nav-link-custom" href="${pageContext.request.contextPath}/jsp/pos.jsp"><i class="fa-solid fa-cash-register me-1"></i> Bán Hàng</a>
                    </li>
                </ul>
                <div class="d-flex align-items-center">
                    <div class="me-4 text-muted">
                        <i class="fa-regular fa-user-circle me-1"></i> Xin chào, <span class="fw-bold text-dark"><%= session.getAttribute("FULL_NAME") %></span>
                    </div>
                    <a href="${pageContext.request.contextPath}/jsp/login.jsp" class="nav-link-custom text-danger text-decoration-none"><i class="fa-solid fa-arrow-right-from-bracket me-1"></i> Đăng xuất</a>
                </div>
            </div>
        </div>
    </nav>

    <div class="container-fluid px-4 py-4 animate-up">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h2 class="page-title">Quản lý Giao Dịch</h2>
        </div>

        <div class="card border-0 shadow-sm glass-panel">
            <div class="card-header card-header-custom">
                <div class="card-header-icon bg-gradient-primary"><i class="fa-solid fa-list-check"></i></div>
                <h5 class="mb-0 fw-bold">Lịch Sử Hóa Đơn</h5>
            </div>
            <div class="card-body p-0">
                <div class="table-wrapper custom-scrollbar" style="max-height: 700px; overflow-y: auto;">
                    <table class="table table-hover align-middle mb-0 text-center">
                        <thead class="sticky-top bg-white border-bottom">
                            <tr>
                                <th class="ps-4">Mã HĐ</th>
                                <th>Ngày Tạo</th>
                                <th class="text-end">Tổng Tiền (VNĐ)</th>
                                <th class="text-end">Khách Đưa</th>
                                <th class="text-end">Tiền Thừa</th>
                                <th>Người Tạo</th>
                                <th class="pe-4">Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:choose>
                                <c:when test="${not empty LIST_ORDERS}">
                                    <c:forEach var="order" items="${LIST_ORDERS}">
                                        <tr>
                                            <td class="ps-4 fw-bold text-muted">#${order.orderID}</td>
                                            <td><div class="badge bg-light text-dark border"><i class="fa-regular fa-calendar me-1"></i>${order.orderDate}</div></td>
                                            <td class="text-end text-danger fw-bold fs-6">₫<span class="price-format">${order.totalAmount}</span></td>
                                            <td class="text-end">₫<span class="price-format">${order.customerPaid}</span></td>
                                            <td class="text-end">₫<span class="price-format">${order.changeAmount}</span></td>
                                            <td><span class="badge bg-info bg-opacity-10 text-info border border-info border-opacity-25 px-2 py-1"><i class="fa-solid fa-user-pen me-1"></i>${order.createdBy}</span></td>
                                            <td class="pe-4">
                                                <button class="btn btn-sm btn-outline-primary" style="border-radius: 8px;" onclick="viewDetails('${order.orderID}', '${order.orderDate}', '${order.totalAmount}', '${order.customerPaid}', '${order.changeAmount}', '${order.createdBy}')">
                                                    <i class="fa-solid fa-print me-1"></i> Xem & In
                                                </button>
                                            </td>
                                        </tr>
                                    </c:forEach>
                                </c:when>
                                <c:otherwise>
                                    <tr><td colspan="7" class="text-muted py-5"><i class="fa-solid fa-folder-open fs-1 opacity-25 d-block mb-2"></i>Chưa có hóa đơn nào.</td></tr>
                                </c:otherwise>
                            </c:choose>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Xem Chi Tiết Invoice -->
    <div class="modal fade" id="invoiceModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg" style="border-radius: 12px; overflow: hidden;">
                <div class="modal-header bg-light border-0 py-3">
                    <h5 class="modal-title fw-bold"><i class="fa-solid fa-receipt text-primary me-2"></i>Chi Tiết Hóa Đơn</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-4 bg-light">
                    <!-- Khu vực in -->
                    <div id="printSection" class="invoice-paper mx-auto">
                        <div class="text-center mb-3">
                            <i class="fa-solid fa-book-open fs-2 mb-2"></i>
                            <h4 class="fw-bold mb-0">BOOKSTORE PRO</h4>
                            <p class="mb-0 text-muted" style="font-size: 0.85rem;">HÓA ĐƠN BÁN LẺ</p>
                        </div>
                        
                        <div class="dashed-divider"></div>
                        
                        <div style="font-size: 0.9rem;">
                            <div class="d-flex justify-content-between mb-1">
                                <span>Số HĐ:</span> <strong id="lblOrderID"></strong>
                            </div>
                            <div class="d-flex justify-content-between mb-1">
                                <span>Ngày:</span> <span id="lblOrderDate"></span>
                            </div>
                            <div class="d-flex justify-content-between">
                                <span>Thu ngân:</span> <span id="lblCreatedBy"></span>
                            </div>
                        </div>
                        
                        <div class="dashed-divider"></div>
                        
                        <table class="table table-sm table-borderless invoice-table mb-2" style="font-size: 0.85rem;">
                            <thead class="border-bottom border-dark border-1">
                                <tr>
                                    <th class="ps-0">Tên SP</th>
                                    <th class="text-center">SL</th>
                                    <th class="text-end">Đ.Giá</th>
                                    <th class="text-end pe-0">T.Tiền</th>
                                </tr>
                            </thead>
                            <tbody id="invoiceDetailsBody">
                                <!-- Dữ liệu đổ từ Ajax -->
                            </tbody>
                        </table>
                        
                        <div class="dashed-divider mt-0"></div>
                        
                        <div style="font-size: 0.9rem;">
                            <div class="d-flex justify-content-between mb-1">
                                <span>TỔNG CỘNG:</span> <strong class="fs-6 text-danger" id="lblTotalAmount"></strong>
                            </div>
                            <div class="d-flex justify-content-between mb-1 text-muted">
                                <span>Khách đưa:</span> <span id="lblCustomerPaid"></span>
                            </div>
                            <div class="d-flex justify-content-between text-muted">
                                <span>Tiền thừa:</span> <span id="lblChangeAmount"></span>
                            </div>
                        </div>
                        
                        <div class="dashed-divider"></div>
                        
                        <div class="text-center mt-3" style="font-size: 0.85rem;">
                            <p class="mb-1"><i>Cảm ơn Quý khách & Hẹn gặp lại!</i></p>
                            <p class="text-muted" style="font-size: 0.75rem;">Phần mềm bởi BookStore Pro</p>
                        </div>
                    </div>
                </div>
                <div class="modal-footer border-0 bg-light pb-4 pt-0 px-4">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    <button type="button" class="btn btn-primary px-4 shadow-sm" onclick="printInvoice()"><i class="fa-solid fa-print me-2"></i>In Biên Lai</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Bootstrap Bundle with Popper -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.addEventListener("DOMContentLoaded", function() {
            // Format existing prices
            document.querySelectorAll('.price-format').forEach(el => {
                let val = parseFloat(el.innerText);
                if(!isNaN(val)) el.innerText = val.toLocaleString('vi-VN');
            });
        });

        function formatMoney(amount) {
            return parseFloat(amount).toLocaleString('vi-VN');
        }

        function viewDetails(orderId, orderDate, total, paid, change, createdBy) {
            document.getElementById('lblOrderID').innerText = '#' + orderId;
            document.getElementById('lblOrderDate').innerText = orderDate;
            document.getElementById('lblTotalAmount').innerText = formatMoney(total) + ' ₫';
            document.getElementById('lblCustomerPaid').innerText = formatMoney(paid) + ' ₫';
            document.getElementById('lblChangeAmount').innerText = formatMoney(change) + ' ₫';
            document.getElementById('lblCreatedBy').innerText = createdBy;

            // Fetch detail from server by AJAX
            fetch('${pageContext.request.contextPath}/OrderServlet?action=details&id=' + orderId)
                .then(response => response.text())
                .then(html => {
                    document.getElementById('invoiceDetailsBody').innerHTML = html;
                    var modal = new bootstrap.Modal(document.getElementById('invoiceModal'));
                    modal.show();
                })
                .catch(err => console.error(err));
        }

        function printInvoice() {
            window.print();
        }
    </script>
</body>
</html>
