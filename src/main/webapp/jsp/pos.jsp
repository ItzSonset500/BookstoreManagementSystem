<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.bookstore.dao.BookDAO" %>
<%@ page import="com.bookstore.models.Book" %>
<%
    String role = (String) session.getAttribute("USER_ROLE");
    if(role == null) {
        response.sendRedirect("login.jsp?error=Unauthorized");
        return; 
    }
    
    // Nạp danh sách sách
    BookDAO dao = new BookDAO();
    List<Book> books = dao.getAllBooks();
%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bán Hàng POS - Pro</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- Custom Style -->
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <style>
        .book-icon img {
            width: 3rem;
            height: 3rem;
            object-fit: cover;
            border-radius: 8px; /* Square with rounded corners like an emoji */
            display: inline-block;
        }
        
        .pos-navbar {
            background: var(--primary-color) !important;
            box-shadow: 0 4px 12px rgba(79, 70, 229, 0.2);
        }
        .book-card {
            border: 1px solid #e5e7eb;
            border-radius: var(--border-radius-lg);
            transition: all 0.2s;
            cursor: pointer;
            height: 100%;
            background: white;
            padding: 1rem;
            display: flex;
            flex-direction: column;
        }
        .book-card:hover {
            border-color: var(--primary-color);
            box-shadow: 0 8px 16px rgba(0,0,0,0.06);
            transform: translateY(-2px);
        }
        .book-icon {
            font-size: 2.5rem;
            color: var(--primary-color);
            opacity: 0.8;
            margin-bottom: 1rem;
            text-align: center;
        }
        .book-title {
            font-weight: 600;
            color: var(--text-main);
            margin-bottom: 0.5rem;
            line-height: 1.3;
        }
        .book-price {
            font-weight: 700;
            color: var(--secondary-color);
            font-size: 1.1rem;
            margin-top: auto;
        }
        .cart-panel {
            background: white;
            border-radius: var(--border-radius-lg);
            box-shadow: var(--shadow-md);
            height: calc(100vh - 100px);
            display: flex;
            flex-direction: column;
            position: sticky;
            top: 80px;
        }
        .cart-header {
            padding: 1.25rem;
            border-bottom: 1px solid #f1f5f9;
            font-weight: 700;
            font-size: 1.25rem;
        }
        .cart-body {
            flex-grow: 1;
            overflow-y: auto;
            padding: 1rem;
        }
        .cart-item {
            display: flex;
            align-items: center;
            padding: 0.75rem 0;
            border-bottom: 1px dashed #e5e7eb;
        }
        .cart-item-title {
            font-weight: 600;
            flex-grow: 1;
        }
        .cart-item-price {
            color: var(--text-muted);
            font-size: 0.9rem;
        }
        .qty-input {
            width: 50px;
            text-align: center;
            border: 1px solid #d1d5db;
            border-radius: 4px;
            padding: 2px 4px;
        }
        .cart-footer {
            padding: 1.5rem;
            background: #f8fafc;
            border-top: 1px solid #f1f5f9;
            border-radius: 0 0 var(--border-radius-lg) var(--border-radius-lg);
        }
        .total-row {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 1rem;
        }
        .total-label {
            font-weight: 600;
            color: var(--text-muted);
        }
        .total-amount {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary-color);
        }
        .btn-checkout {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            border: none;
            border-radius: var(--border-radius-md);
            padding: 1rem;
            font-weight: 700;
            font-size: 1.1rem;
            box-shadow: 0 4px 12px rgba(16, 185, 129, 0.3);
            width: 100%;
            color: white;
        }
        .btn-checkout:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 16px rgba(16, 185, 129, 0.4);
            color: white;
        }
        .btn-checkout:disabled {
            background: #cbd5e1;
            box-shadow: none;
            transform: none;
            color: #64748b;
        }
        /* Custom Scrollbar */
        .cart-body::-webkit-scrollbar { width: 6px; }
        .cart-body::-webkit-scrollbar-track { background: transparent; }
        .cart-body::-webkit-scrollbar-thumb { background: #cbd5e1; border-radius: 3px; }

        /* Print Styles */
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
            #printArea {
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
            #printArea, #printArea * {
                visibility: visible;
            }
        }

    </style>
    <script>
        let cart = [];
        
        function addThisToCart(el) {
            let container = el.closest('.book-card-container');
            let id = container.getAttribute('data-id');
            let title = container.getAttribute('data-title');
            let price = parseFloat(container.getAttribute('data-price'));
            let stock = parseInt(container.getAttribute('data-stock'));
            addToCart(id, title, price, stock);
        }

        function addToCart(bookID, title, price, stock) {
            let item = cart.find(x => x.id === bookID);
            if(item) {
                if(item.qty + 1 > stock) {
                    alert('Số lượng bổ sung vượt tồn kho!');
                    return;
                }
                item.qty++;
            } else {
                if(stock < 1) {
                    alert('Sách đã hết hàng!');
                    return;
                }
                cart.push({id: bookID, title: title, price: price, qty: 1, stock: stock});
            }
            renderCart();
            // Highlight effect for adding
            document.getElementById('cart-panel').classList.add('shadow-lg');
            setTimeout(() => document.getElementById('cart-panel').classList.remove('shadow-lg'), 300);
        }
        
        function updateQty(index, newQty) {
            let num = parseInt(newQty);
            if(isNaN(num) || num < 1) num = 1;
            if(num > cart[index].stock) {
                alert('Không đủ tồn kho!');
                num = cart[index].stock;
            }
            cart[index].qty = num;
            renderCart();
        }
        
        function removeCart(index) {
            cart.splice(index, 1);
            renderCart();
        }

        function formatMoney(amount) {
            return parseFloat(amount).toLocaleString('vi-VN') + ' ₫';
        }
        
        function renderCart() {
            let tbody = document.getElementById("cartBody");
            tbody.innerHTML = "";
            let total = 0;
            
            if(cart.length === 0) {
                tbody.innerHTML = `
                    <div class="text-center text-muted my-5">
                        <i class="fa-solid fa-basket-shopping fs-1 mb-3 opacity-25"></i>
                        <p>Giỏ hàng đang trống</p>
                    </div>`;
            } else {
                cart.forEach((item, index) => {
                    let subTotal = item.price * item.qty;
                    total += subTotal;
                    tbody.innerHTML += `
                        <div class="cart-item">
                            <div class="cart-item-title">
                                \${item.title}
                                <div class="cart-item-price">\${formatMoney(item.price)}</div>
                            </div>
                            <div class="d-flex align-items-center me-3">
                                <input type="number" value="\${item.qty}" min="1" max="\${item.stock}" 
                                class="qty-input" onchange="updateQty(\${index}, this.value)">
                            </div>
                            <div class="fw-bold me-3">\${formatMoney(subTotal)}</div>
                            <button class="btn btn-sm btn-outline-danger border-0" onclick="removeCart(\${index})">
                                <i class="fa-solid fa-xmark"></i>
                            </button>
                        </div>
                    `;
                });
            }
            
            document.getElementById("totalAmountDisplay").innerText = formatMoney(total);
            document.getElementById("totalAmountInput").value = total;
            
            let cartDataStr = cart.map(x => x.id + ":" + x.qty + ":" + x.price).join(",");
            document.getElementById("cartDataInput").value = cartDataStr;
            
            let btnSubmit = document.getElementById("btnCheckout");
            btnSubmit.disabled = (cart.length === 0);
        }

        // AJAX Lookup Customer
        function lookupCustomer(phone) {
            if(phone.length < 10) {
                document.getElementById('customerName').value = '';
                document.getElementById('rewardPointsLabel').innerText = '0';
                return;
            }
            fetch(`${window.location.protocol}//${window.location.host}${window.location.pathname.substring(0, window.location.pathname.indexOf("/", 1))}/CustomerLookup?phone=${phone}`)
                .then(res => res.json())
                .then(data => {
                    if(data.found) {
                        document.getElementById('customerName').value = data.name;
                        document.getElementById('customerName').readOnly = true;
                        document.getElementById('rewardPointsLabel').innerText = data.points;
                    } else {
                        document.getElementById('customerName').value = '';
                        document.getElementById('customerName').readOnly = false;
                        document.getElementById('rewardPointsLabel').innerText = '0';
                    }
                });
        }

        // Search Books
        function filterBooks(query) {
            let cards = document.querySelectorAll('.book-card-container');
            let q = query.toLowerCase();
            cards.forEach(card => {
                let title = card.getAttribute('data-title').toLowerCase();
                if(title.includes(q)) card.style.display = 'block';
                else card.style.display = 'none';
            });
        }

        // Calculate Change
        function calculateChange() {
            let total = parseFloat(document.getElementById('totalAmountInput').value) || 0;
            let paid = parseFloat(document.getElementById('customerPaidInput').value) || 0;
            let change = paid - total;
            let changeDisplay = document.getElementById('changeDisplay');
            if(change < 0) {
                changeDisplay.innerText = "Chưa đủ: " + formatMoney(Math.abs(change));
                changeDisplay.classList.add('text-danger');
                changeDisplay.classList.remove('text-primary');
            } else {
                changeDisplay.innerText = formatMoney(change);
                changeDisplay.classList.remove('text-danger');
                changeDisplay.classList.add('text-primary');
            }
        }

        // Show Last Receipt
        function showLastReceipt() {
            let lastOrder = JSON.parse(localStorage.getItem('lastOrder'));
            if(!lastOrder) return;
            
            let receiptBody = document.getElementById('receiptBody');
            receiptBody.innerHTML = '';
            lastOrder.items.forEach(item => {
                receiptBody.innerHTML += `
                    <tr>
                        <td>\${item.title}</td>
                        <td class="text-center">\${item.qty}</td>
                        <td class="text-end">\${formatMoney(item.price)}</td>
                        <td class="text-end fw-bold">\${formatMoney(item.price * item.qty)}</td>
                    </tr>
                `;
            });
            
            document.getElementById('receiptTotal').innerText = formatMoney(lastOrder.total);
            document.getElementById('receiptPaid').innerText = formatMoney(lastOrder.paid);
            document.getElementById('receiptChange').innerText = formatMoney(lastOrder.paid - lastOrder.total);
            document.getElementById('receiptCustomer').innerText = lastOrder.customerName || 'Khách vãng lai';
            document.getElementById('receiptDate').innerText = new Date().toLocaleString('vi-VN');
            
            var modal = new bootstrap.Modal(document.getElementById('receiptModal'));
            modal.show();
        }

        function prepareCheckout() {
            let customerName = document.getElementById('customerName').value;
            let total = parseFloat(document.getElementById('totalAmountInput').value);
            let paid = parseFloat(document.getElementById('customerPaidInput').value);
            
            if(paid < total) {
                alert('Tiền khách đưa chưa đủ!');
                return false;
            }
            
            // Save to localStorage for receipt display
            localStorage.setItem('lastOrder', JSON.stringify({
                items: cart,
                total: total,
                paid: paid,
                customerName: customerName
            }));
            return true;
        }

        // Initialize empty cart on load
        document.addEventListener('DOMContentLoaded', renderCart);

    </script>
</head>
<body class="bg-light custom-scrollbar">
    <!-- Top Navbar -->
    <nav class="navbar navbar-dark pos-navbar sticky-top py-3">
        <div class="container-fluid px-4">
            <a class="navbar-brand fw-bold mb-0 h4" href="#"><i class="fa-solid fa-desktop me-2"></i>Màn hình Thu Ngân (POS)</a>
            <span class="navbar-text text-white">
                <i class="fa-regular fa-user me-1"></i> Thu ngân: <span class="fw-bold"><%= session.getAttribute("FULL_NAME") %></span> | 
                <% if("Admin".equals(role)) { %>
                    <a href="${pageContext.request.contextPath}/BookServlet" class="text-warning text-decoration-none mx-2"><i class="fa-solid fa-chart-line me-1"></i>Trở về Quản trị</a> | 
                <% } %>
                <a href="${pageContext.request.contextPath}/jsp/login.jsp" class="text-light text-decoration-none ms-2"><i class="fa-solid fa-arrow-right-from-bracket me-1"></i>Đăng xuất</a>

            </span>
        </div>
    </nav>

    <div class="container-fluid px-4 mt-4">
        <% 
            String msg = request.getParameter("msg");
            if("CheckoutSuccess".equals(msg)) {
                out.print("<div class='alert alert-success alert-dismissible bg-success text-white border-0 shadow-sm'><i class='fa-solid fa-circle-check me-2'></i>Thanh toán thành công! Hệ thống đã tự động trừ kho và in hóa đơn.<button type='button' class='btn-close btn-close-white' data-bs-dismiss='alert'></button></div>");
                out.print("<script>document.addEventListener('DOMContentLoaded', function() { showLastReceipt(); });</script>");
            } else if("CheckoutFailed".equals(msg)) {
                out.print("<div class='alert alert-danger alert-dismissible shadow-sm'><i class='fa-solid fa-triangle-exclamation me-2'></i>Lỗi thanh toán (Transaction bị hủy).<button type='button' class='btn-close' data-bs-dismiss='alert'></button></div>");
            }
        %>

        
        <div class="row g-4 d-flex align-items-stretch">
            <!-- Left Column: Products Grid -->
            <div class="col-lg-8 col-xl-9">
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <h5 class="fw-bold mb-0 text-dark"><i class="fa-solid fa-tags text-primary me-2"></i>Kho Sách Sẵn Sàng Bán</h5>
                    <div class="input-group w-50">
                        <span class="input-group-text bg-white border-end-0"><i class="fa-solid fa-magnifying-glass text-muted"></i></span>
                        <input type="text" class="form-control border-start-0 shadow-none" placeholder="Tìm tên sách nhanh..." onkeyup="filterBooks(this.value)">
                    </div>
                </div>
                
                 <div class="row row-cols-2 row-cols-md-3 row-cols-xl-4 g-3" style="max-height: calc(100vh - 160px); overflow-y: auto; padding-bottom: 20px;">
                    <% for(Book b : books) { %>
                    <div class="col book-card-container animate-up" 
                         data-title="<%= b.getTitle() %>"
                         data-id="<%= b.getBookID() %>"
                         data-price="<%= b.getPrice() %>"
                         data-stock="<%= b.getStockQuantity() %>">
                        <div class="book-card position-relative pos-card-anim" onclick="addThisToCart(this)">
                            <% if(b.getStockQuantity() < 5) { %>
                                <span class="position-absolute top-0 start-100 translate-middle badge rounded-pill bg-danger border border-light px-2 py-1 shadow-sm">Sắp hết</span>
                            <% } %>
                            <div class="book-icon">
                                <% if("Sách Thể Thao".equalsIgnoreCase(b.getTitle())) { %>
                                    <img src="https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQMnxZGw7q8vO0Kz_CtEF3KEo3ZzjjjMwBfGA&s" alt="Sports">
                                <% } else { %>
                                    <i class="fa-solid fa-book"></i>
                                <% } %>
                            </div>
                            <div class="book-title text-center" title="<%= b.getTitle() %>"><%= b.getTitle().length() > 35 ? b.getTitle().substring(0, 35) + "..." : b.getTitle() %></div>
                            <div class="d-flex justify-content-between align-items-end mt-auto pt-2 border-top">
                                <div class="text-muted small">Tồn: <span class="fw-bold text-dark"><%= b.getStockQuantity() %></span></div>
                                <div class="book-price">₫<%= String.format("%,.0f", b.getPrice()) %></div>
                            </div>
                        </div>
                    </div>
                    <% } %>
                </div>
            </div>
            
            <!-- Right Column: Cart -->
            <div class="col-lg-4 col-xl-3 animate-up delay-1">
                <div class="cart-panel glass-panel" id="cart-panel">
                    <div class="cart-header">
                        <i class="fa-solid fa-basket-shopping text-primary me-2"></i>Giỏ hàng
                    </div>
                    
                    <div class="cart-body custom-scrollbar" id="cartBody">
                        <!-- Items injected by JS -->
                    </div>
                    
                    <div class="cart-footer">
                        <form action="${pageContext.request.contextPath}/POSServlet" method="POST">
                            <input type="hidden" name="cartData" id="cartDataInput">
                            <input type="hidden" name="totalAmount" id="totalAmountInput" value="0">
                            
                            <div class="total-row">
                                <span class="total-label">Tổng thanh toán:</span>
                                <span class="total-amount" id="totalAmountDisplay">0 ₫</span>
                            </div>
                            
                            <div class="mb-3 bg-white p-3 rounded shadow-sm border">
                                <label class="form-label text-muted fw-bold small text-uppercase"><i class="fa-solid fa-user-tag me-1"></i>Thông tin Khách hàng</label>
                                <div class="row g-2">
                                    <div class="col-6">
                                        <input type="text" name="customerPhone" class="form-control form-control-sm" placeholder="SĐT khách..." onkeyup="lookupCustomer(this.value)">
                                    </div>
                                    <div class="col-6">
                                        <input type="text" name="customerName" id="customerName" class="form-control form-control-sm" placeholder="Tên khách hàng...">
                                    </div>
                                </div>
                                <div class="mt-2 small text-muted">
                                    <i class="fa-solid fa-star text-warning me-1"></i>Điểm tích lũy: <span id="rewardPointsLabel" class="fw-bold text-dark">0</span>
                                </div>
                            </div>

                            <div class="mb-3">
                                <label class="form-label text-muted fw-bold small text-uppercase">Tiền khách đưa (VNĐ)</label>
                                <div class="input-group">
                                    <span class="input-group-text bg-white text-muted border-end-0"><i class="fa-solid fa-money-bill-wave"></i></span>
                                    <input type="number" name="customerPaid" id="customerPaidInput" class="form-control border-start-0 fs-5 fw-bold text-success" required min="0" value="0" placeholder="0" style="padding: 10px;" onkeyup="calculateChange()" onchange="calculateChange()">
                                </div>
                            </div>

                            <div class="total-row mb-3 p-2 bg-light rounded border border-dashed text-end">
                                <span class="total-label me-auto">Tiền thối:</span>
                                <span class="fw-bold fs-5 text-primary" id="changeDisplay">0 ₫</span>
                            </div>
                            
                            <button type="submit" id="btnCheckout" class="btn btn-success btn-checkout" onclick="return prepareCheckout()" disabled>
                                <i class="fa-solid fa-check-circle me-2"></i>Xác nhận Thanh toán
                            </button>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Hóa đơn (Receipt) -->
    <div class="modal fade" id="receiptModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg">
                <div class="modal-header border-0 bg-light">
                    <h5 class="modal-title fw-bold"><i class="fa-solid fa-file-invoice text-primary me-2"></i>Hóa Đơn Thanh Toán</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-4" id="printArea">
                    <div class="text-center mb-4">
                        <h4 class="fw-bold mb-1">PRO BOOKSTORE</h4>
                        <p class="text-muted small mb-0">Địa chỉ: 123 Đường Sách, Hà Nội</p>
                        <p class="text-muted small">SĐT: 0123 456 789</p>
                        <hr class="border-secondary opacity-25">
                    </div>
                    
                    <div class="row mb-3 small">
                        <div class="col-6">Ngày: <span id="receiptDate" class="fw-bold"></span></div>
                        <div class="col-6 text-end">Khách hàng: <span id="receiptCustomer" class="fw-bold"></span></div>
                    </div>
                    
                    <table class="table table-sm table-borderless align-middle mb-4">
                        <thead class="border-bottom border-top">
                            <tr class="small text-uppercase text-muted">
                                <th>Tên Sách</th>
                                <th class="text-center">SL</th>
                                <th class="text-end">Đơn giá</th>
                                <th class="text-end">Thành tiền</th>
                            </tr>
                        </thead>
                        <tbody id="receiptBody" class="small">
                            <!-- Injected by JS -->
                        </tbody>
                        <tfoot class="border-top">
                            <tr>
                                <td colspan="3" class="pt-3">Tổng cộng:</td>
                                <td class="text-end pt-3 fw-bold fs-5" id="receiptTotal">0 ₫</td>
                            </tr>
                            <tr class="small">
                                <td colspan="3">Khách đưa:</td>
                                <td class="text-end" id="receiptPaid">0 ₫</td>
                            </tr>
                            <tr class="small">
                                <td colspan="3">Tiền thối:</td>
                                <td class="text-end fw-bold text-primary" id="receiptChange">0 ₫</td>
                            </tr>
                        </tfoot>
                    </table>
                    
                    <div class="text-center mt-4">
                        <p class="mb-0">Cảm ơn quý khách đã ủng hộ!</p>
                        <p class="small text-muted">Hẹn gặp lại quý khách.</p>
                    </div>
                </div>
                <div class="modal-footer border-0">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Đóng</button>
                    <button type="button" class="btn btn-primary" onclick="window.print()"><i class="fa-solid fa-print me-2"></i>In Hóa Đơn</button>
                </div>
            </div>
        </div>
    </div>

    
    <!-- Bootstrap JS -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
