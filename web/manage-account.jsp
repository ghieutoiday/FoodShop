<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:if test="${empty sessionScope.customer || sessionScope.customer.roleID != 1}">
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
        /* Existing table styles */
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
            font-size: 18px;
            text-align: left;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 12px;
        }

        th {
            background-color: #4CAF50;
            color: white;
            text-transform: uppercase;
        }

        tbody tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tbody tr:hover {
            background-color: #ddd;
            transition: 0.3s;
        }

        td {
            color: #333;
        }

        /* Enhanced header styles */
        .header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: linear-gradient(90deg, #2c3e50, #3498db);
            padding: 20px 30px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
            border-bottom: 3px solid #2980b9;
        }

        .header-title {
            font-size: 28px;
            font-family: 'Arial', sans-serif;
            font-weight: bold;
            color: #ecf0f1;
            margin: 0;
            letter-spacing: 1px;
            text-shadow: 1px 1px 2px rgba(0, 0, 0, 0.2);
        }

        .home-btn {
            background: none;
            border: none;
            cursor: pointer;
            padding: 8px;
            border-radius: 50%;
            background-color: rgba(255, 255, 255, 0.1);
            transition: background-color 0.3s ease, transform 0.2s ease;
            text-decoration: none;
        }

        .home-btn:hover {
            background-color: rgba(255, 255, 255, 0.3);
            transform: scale(1.1);
        }

        .home-btn::before {
            content: '🏠';
            font-size: 24px;
            color: #ecf0f1;
            display: block;
        }

        /* Container for Search and Notification */
        .action-container {
            display: flex;
            justify-content: space-between;
            gap: 20px;
            margin: 20px 0;
        }

        /* Search and Create Button Section (Left) */
        .search-container {
            flex: 0 0 40%; /* Chiếm 40% chiều rộng */
            display: flex;
            gap: 10px;
            align-items: center;
        }

        .search-input {
            padding: 8px;
            width: 100%;
            max-width: 300px;
            border: 1px solid #ddd;
            border-radius: 4px;
            font-size: 16px;
        }

        .create-btn {
            padding: 8px 16px;
            background-color: #4CAF50;
            color: white;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            text-decoration: none;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        .create-btn:hover {
            background-color: #45a049;
        }

        /* Notification Section (Right) */
        .notification-container {
            flex: 0 0 60%; /* Chiếm 60% chiều rộng */
            background-color: #f9f9f9;
            padding: 15px;
            border-radius: 8px;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            min-height: 100px;
        }

        .notification-container h3 {
            margin: 0 0 10px 0;
            font-size: 20px;
            color: #2c3e50;
            font-family: 'Arial', sans-serif;
        }

        .notification-list {
            list-style: none;
            padding: 0;
            margin: 0;
        }

        .notification-item {
            background-color: #ffffff;
            padding: 10px;
            margin-bottom: 8px;
            border-left: 4px solid #3498db;
            border-radius: 4px;
            box-shadow: 0 1px 3px rgba(0, 0, 0, 0.1);
            transition: transform 0.2s ease, box-shadow 0.2s ease;
        }

        .notification-item:hover {
            transform: translateY(-2px);
            box-shadow: 0 3px 6px rgba(0, 0, 0, 0.15);
        }

        .notification-item.success {
            border-left-color: #4CAF50;
        }

        .notification-item.error {
            border-left-color: #e74c3c;
        }

        .notification-item p {
            margin: 0;
            font-size: 16px;
            color: #333;
        }
    </style>

    </head>
    <body>
        <!-- Page Preloder -->
        <!-- Header Section -->
    <div class="header">
        <h1 class="header-title">Manage Product</h1>
        <a href="admin.jsp" class="home-btn"></a>
    </div>

    <!-- Action Container (Search + Notification) -->
    <div class="action-container">
        <!-- Search and Create Button (Left) -->
        

        <!-- Notification Area (Right) -->
        <div class="notification-container">
            <h3>Notifications</h3>
            <ul class="notification-list">
                <!-- Example notifications (you can dynamically add these via session or request attributes) -->
                <li class="notification-item success">
                    <p>
                        <c:if test="${sessionScope.mesDelete ne null}">
                            ${sessionScope.mesDelete}
                            <c:remove var="mesDelete" scope="session"/>
                        </c:if>
                        <c:if test="${sessionScope.mesUpdate ne null}">
                            ${sessionScope.mesUpdate}
                            <c:remove var="mesUpdate" scope="session"/>
                        </c:if>
                        <c:if test="${sessionScope.mesCreate ne null}">
                            ${sessionScope.mesCreate}
                            <c:remove var="mesCreate" scope="session"/>
                        </c:if>
                    </p>
                </li>
                
            </ul>
        </div>
    </div>

        <!-- Customer Detail Section Begin -->
        <table border="1">
            <thead>
                <tr>
                    <th>Id</th>
                    <th>Name</th>
                    <th>Sex</th>
                    <th>Email</th>
                    <th>Phone</th>
                    <th>Password</th>
                    <th>RoleID</th>
                    <th>Address</th>
                    <th>History Buy</th>
                </tr>
            </thead>

            <tbody>         
                <c:forEach var="i" items="${sessionScope.list}">
                    <tr>
                        <td>${i.customerID}</td>
                        <td>${i.customerName}</td>
                        <td>${i.sex}</td>
                        <td>${i.email}</td>
                        <td>${i.phone}</td>
                        <td>${i.password}</td>
                           <td>
                            <form action="updateCustomerRoleByAdmin" class="action-links">
                                <input type="hidden" name="cusID" value="${i.customerID}">
                                <select name="status">
                                    <option value="1" ${i.roleID eq '1' ? 'selected' : ''}>Admin</option>
                                    <option value="2" ${i.roleID eq '2' ? 'selected' : ''}>Customer</option>
                                    <option value="3" ${i.roleID eq '3' ? 'selected' : ''}>Banner</option>
                                </select>
                                <button type="submit" class="edit-btn">
                                    <img src="img/editIcon.png" width="32px" alt="Edit"/>
                                </button>
                            </form>
                        </td>
                        <td>${i.address}</td>
                        <td><h5><a href="manageOrder?cusID=${i.customerID}" style="color: red">Show detail</a></h5></td>
                        
                    </tr>

                </c:forEach>


            </tbody>

        </table>


        <!-- Footer Section Begin -->
        
        <!-- Footer Section End -->

        <!-- Js Plugins -->
        <script src="js/jquery-3.3.1.min.js"></script>
        <script src="js/bootstrap.min.js"></script>
        <script src="js/jquery.nice-select.min.js"></script>
        <script src="js/jquery-ui.min.js"></script>
        <script src="js/jquery.slicknav.js"></script>
        <script src="js/mixitup.min.js"></script>
        <script src="js/owl.carousel.min.js"></script>
        <script src="js/main.js"></script>
    </body>
</html>