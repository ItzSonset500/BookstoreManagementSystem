3<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng nhập - Bookstore Premium</title>
    <!-- Bootstrap 5 -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- FontAwesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
    <!-- Custom Styles -->
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
    <style>
        body {
            background: radial-gradient(circle at top left, #4f46e5, #7c3aed, #ec4899);
            background-size: 200% 200%;
            animation: gradientBG 15s ease infinite;
            min-height: 100vh;
            display: flex;
            align-items: center;
        }
        @keyframes gradientBG {
            0% { background-position: 0% 50%; }
            50% { background-position: 100% 50%; }
            100% { background-position: 0% 50%; }
        }
        .login-wrapper {
            max-width: 900px;
            margin: 0 auto;
            border-radius: 24px;
            overflow: hidden;
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
            background: rgba(255, 255, 255, 0.7);
            backdrop-filter: blur(20px);
            border: 1px solid rgba(255, 255, 255, 0.3);
            display: flex;
            flex-wrap: wrap;
        }
        .login-left {
            background: linear-gradient(135deg, var(--primary-color) 0%, #7c3aed 100%);
            color: white;
            padding: 40px;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            text-align: center;
        }
        .login-right {
            padding: 50px;
            background: #ffffff;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }
        .login-left h2 {
            font-weight: 700;
            margin-bottom: 20px;
            font-family: 'Inter', sans-serif;
        }
        .login-left p {
            opacity: 0.9;
            font-size: 1.1rem;
        }
        .login-right h3 {
            font-weight: 700;
            color: var(--text-main);
            margin-bottom: 30px;
            font-family: 'Inter', sans-serif;
        }
        .form-floating > label {
            color: var(--text-muted);
        }
        .btn-login {
            border-radius: 50px;
            padding: 12px;
            font-weight: 600;
            letter-spacing: 0.5px;
            background: var(--primary-color);
            color: white;
            border: none;
            transition: all 0.3s;
        }
        .btn-login:hover {
            background: var(--primary-hover);
            transform: translateY(-2px);
            box-shadow: 0 10px 20px rgba(79, 70, 229, 0.3);
            color: white;
        }
        .system-logo {
            font-size: 4rem;
            margin-bottom: 20px;
            text-shadow: 0 4px 6px rgba(0,0,0,0.1);
        }
    </style>
</head>
<body>
    <div class="container animate-up">
        <div class="login-wrapper row g-0">
            <!-- Cột trái -->
            <div class="col-md-5 login-left d-none d-md-flex">
                <i class="fa-solid fa-book-open system-logo"></i>
                <h2>Bookstore Pro</h2>
                <p>Hệ thống Quản lý Hiệu sách thông minh, chuyên nghiệp và hiệu quả.</p>
                <div class="mt-4" style="font-size: 0.85rem; opacity: 0.7;">&copy; 2026 Admin Pro</div>
            </div>
            
            <!-- Cột phải -->
            <div class="col-md-7 login-right">
                <h3 class="text-center">Đăng Nhập <span style="color: var(--primary-color)">Hệ Thống</span></h3>
                
                <% 
                    String error = request.getParameter("error"); 
                    if("invalid".equals(error)) {
                %>
                    <div class="alert alert-danger shadow-sm border-0" role="alert">
                        <i class="fa-solid fa-circle-exclamation me-2"></i>Tài khoản hoặc mật khẩu không chính xác!
                    </div>
                <% } else if ("Unauthorized".equals(error)) { %>
                    <div class="alert alert-warning shadow-sm border-0" role="alert">
                        <i class="fa-solid fa-lock me-2"></i>Vui lòng đăng nhập để truy cập!
                    </div>
                <% } %>
                
                <form action="${pageContext.request.contextPath}/LoginServlet" method="POST" class="mt-4">
                    <div class="form-floating mb-4">
                        <input type="text" class="form-control" id="txtUsername" name="txtUsername" required placeholder="admin">
                        <label for="txtUsername"><i class="fa-regular fa-user me-2"></i>Tên đăng nhập</label>
                    </div>
                    
                    <div class="form-floating mb-4">
                        <input type="password" class="form-control" id="txtPassword" name="txtPassword" required placeholder="123456">
                        <label for="txtPassword"><i class="fa-solid fa-lock me-2"></i>Mật khẩu</label>
                    </div>
                    
                    <div class="d-grid mt-5">
                        <button type="submit" class="btn btn-login w-100">ĐĂNG NHẬP <i class="fa-solid fa-arrow-right ms-2"></i></button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</body>
</html>
