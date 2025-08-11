<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:if test="${sessionScope.customer.roleID == 2}">
    <c:redirect url="login.jsp" />
</c:if>
<c:if test="${sessionScope.customer.roleID == 3}">
    <c:redirect url="login.jsp" />
</c:if>

<!DOCTYPE html>
<html lang="zxx">
    <head>
        <meta charset="UTF-8">
        <meta name="description" content="Ogani Template">
        <meta name="keywords" content="Ogani, unica, creative, html">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta http-equiv="X-UA-Compatible" content="ie=edge">
        <title>Ogani | Customer Detail</title>

        <!-- Google Font -->
        <link href="https://fonts.googleapis.com/css2?family=Cairo:wght@200;300;400;600;900&display=swap" rel="stylesheet">

        <!-- Css Styles -->
        <link rel="stylesheet" href="css/bootstrap.min.css" type="text/css">
        <link rel="stylesheet" href="css/font-awesome.min.css" type="text/css">
        <link rel="stylesheet" href="css/elegant-icons.css" type="text/css">
        <link rel="stylesheet" href="css/nice-select.css" type="text/css">
        <link rel="stylesheet" href="css/jquery-ui.min.css" type="text/css">
        <link rel="stylesheet" href="css/owl.carousel.min.css" type="text/css">
        <link rel="stylesheet" href="css/slicknav.min.css" type="text/css">
        <link rel="stylesheet" href="css/style.css" type="text/css">

        <!-- CSS tùy chỉnh -->
        <style>
            /* Header styles */
            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                background: linear-gradient(90deg, #2c3e50, #3498db); /* Gradient background */
                padding: 20px 30px;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1); /* Subtle shadow */
                border-bottom: 3px solid #2980b9; /* Accent border */
            }

            .header-title {
                font-size: 28px;
                font-family: 'Arial', sans-serif;
                font-weight: bold;
                color: #ecf0f1; /* Light text color */
                margin: 0;
                letter-spacing: 1px; /* Slight spacing for elegance */
                text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.2); /* Subtle text shadow */
            }

            .home-btn {
                background: none;
                border: none;
                cursor: pointer;
                padding: 8px;
                border-radius: 50%; /* Circular button */
                background-color: rgba(255, 255, 255, 0.1); /* Slight background */
                transition: background-color 0.3s ease, transform 0.2s ease;
                text-decoration: none; /* Remove underline from link */
            }

            .home-btn:hover {
                background-color: rgba(255, 255, 255, 0.3); /* Hover effect */
                transform: scale(1.1); /* Slight scale-up on hover */
            }

            .home-btn::before {
                content: '🏠'; /* Unicode home icon */
                font-size: 24px;
                color: #ecf0f1; /* Match header text color */
                display: block;
            }

            /* Customer detail section */
            .customer-detail-section {
                padding: 80px 0;
                min-height: 100vh;
            }
            .customer-detail-container {
                max-width: 800px; /* Chiều rộng container */
                margin: 0 auto;
                padding: 30px;
            }
            .form-group {
                margin-bottom: 20px;
                display: flex;
                align-items: center;
                gap: 20px; /* Khoảng cách giữa label và ô nhập liệu */
            }
            .form-group label {
                flex: 0 0 150px; /* Chiều rộng cố định cho label */
                font-size: 16px;
                color: #333;
                text-align: right;
            }
            .form-group input {
                flex: 1; /* Ô nhập liệu chiếm phần còn lại */
                padding: 15px; /* Tăng padding để ô to hơn */
                border: 1px solid #ddd;
                border-radius: 4px;
                font-size: 16px;
                color: #666;
                min-height: 50px; /* Tăng chiều cao tối thiểu */
                box-sizing: border-box; /* Đảm bảo padding không làm tăng kích thước tổng */
            }
            .form-group input[readonly] {
                background-color: #f9f9f9; /* Màu nền cho ô chỉ đọc (CustomerID) */
            }
            .text-center {
                text-align: center;
            }
            .update-btn {
                margin-top: 30px;
                text-align: center;
            }
        </style>
    </head>
    <body>

        <!-- Header Section Begin -->
        <div class="header">
            <h1 class="header-title">Manage Product</h1>
            <a href="admin.jsp" class="home-btn"></a>
        </div>

        <!-- Customer Detail Section Begin -->
        ${sessionScope.action}

        <section class="customer-detail-section">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12">
                        <div class="customer-detail-container">

                            <h2 class="text-center">Product Detail</h2> <br> <br>

                            <form action="manageProduct" method="post">
                                <input type="hidden" name="action2" value="${sessionScope.action}">
                                
                                <div class="form-group">
                                    <label>Product ID:</label>
                                    <input type="text" name="productID" value="${requestScope.product.productID}" readonly>
                                </div>

                                <div class="form-group">
                                    <label>Product Name:</label>
                                    <input type="text" name="productName" value="${requestScope.product.productName}">
                                </div>

                                <div class="form-group">
                                    <label>Supplier:</label>
                                    <select name="supplierID" class="form-control" required>                                      
                                        <c:forEach var="supplier" items="${requestScope.supplier}">
                                            <option value="${supplier.supplierID}" 
                                                    ${supplier.supplierID == requestScope.product.supplier.supplierID ? 'selected' : ''}>
                                                ${supplier.supplierName}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label>Category:</label>
                                    <select name="categoryID" class="form-control" required>                                      
                                        <c:forEach var="category" items="${requestScope.category}">
                                            <option value="${category.categoryID}" 
                                                    ${category.categoryID == requestScope.product.category.categoryID ? 'selected' : ''}>
                                                ${category.categoryName}
                                            </option>
                                        </c:forEach>
                                    </select>
                                </div>

                                <div class="form-group">
                                    <label>Quantity:</label>
                                    <input type="text" name="quantity" value="${requestScope.product.quantity}" required>
                                </div>

                                <div class="form-group">
                                    <label>Unit Price:</label>
                                    <input type="text" name="unitPrice" value="${requestScope.product.unitPrice}" required>
                                </div> 

                                <div class="form-group">
                                    <label>ImgURL:</label>
                                    <input type="text" name="imgURL" value="${requestScope.product.imgURL}" required readonly>
                                </div> 

                                <div class="form-group">
                                    <label>Description:</label>
                                    <input type="text" name="description" value="${requestScope.product.description}" required>
                                </div>

                                <div class="form-group">
                                    <label>Status:</label>
                                    <select name="status" class="form-control" required>
                                        <option value="Active" ${requestScope.product.status == 'Active' ? 'selected' : ''}>Active</option>
                                        <option value="Deactive" ${requestScope.product.status == 'Deactive' ? 'selected' : ''}>Deactive</option>
                                    </select>
                                </div>                               

                                <br> <br>

                                <div>
                                    ${requestScope.mesUpdate}
                                </div>

                                <div class="update-btn">
                                    <button type="submit" class="site-btn">Update</button>
                                </div>
                            </form>

                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Footer Section Begin -->

    </body>
</html>