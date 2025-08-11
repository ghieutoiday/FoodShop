<!DOCTYPE html>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:if test="${sessionScope.customer.roleID == 1}">
    <c:redirect url="admin.jsp" />
</c:if>
<c:if test="${sessionScope.customer eq null}">
    <c:redirect url="login.jsp" />
</c:if>
<c:if test="${sessionScope.customer.roleID == 3}">
    <c:redirect url="login.jsp" />
</c:if>
<%@ page import="java.util.Map" %>
<%@ page import="model.Cart, model.CartItem" %>
<%@ page import="model.Product" %>
<%@ page import="java.util.ArrayList, java.util.List" %>
<html lang="zxx">
    <%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

    <head>
        <meta charset="UTF-8">
        <meta name="description" content="Ogani Template">
        <meta name="keywords" content="Ogani, unica, creative, html">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <meta http-equiv="X-UA-Compatible" content="ie=edge">
        <title>Ogani | Template</title>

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

        <!-- Thêm CSS tùy ch?nh -->
        <style>
            /* CSS cho b?ng gi? hàng */
            .shoping__cart__table table {
                width: 100%;
                border-collapse: collapse;
            }

            .shoping__cart__table thead th {
                font-size: 16px;
                font-weight: 700;
                color: #1c1c1c;
                padding: 15px 0;
                border-bottom: 1px solid #ebebeb;
                text-align: center;
            }

            .shoping__cart__table tbody td {
                padding: 20px 10px;
                border-bottom: 1px solid #ebebeb;
                text-align: center;
                vertical-align: middle;
            }

            /* CSS cho ph?n quantity (input s? l??ng) */
            .shoping__cart__table tbody td form {
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 10px; /* Kho?ng cách gi?a input và nút */
            }

            .shoping__cart__table tbody td input[type="number"] {
                width: 60px;
                height: 40px;
                border: 1px solid #ebebeb;
                border-radius: 4px;
                text-align: center;
                font-size: 16px;
                color: #1c1c1c;
                outline: none;
                transition: border-color 0.3s;
            }

            .shoping__cart__table tbody td input[type="number"]:focus {
                border-color: #28a745; /* Màu vi?n khi focus */
            }

            /* CSS cho nút Update Cart */
            .shoping__cart__table tbody td form button[type="submit"]:first-child {
                padding: 8px 15px;
                background-color: #28a745; /* Màu xanh lá gi?ng nút search */
                color: white;
                border: none;
                border-radius: 4px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: background-color 0.3s;
            }

            .shoping__cart__table tbody td form button[type="submit"]:first-child:hover {
                background-color: #218838; /* Màu ??m h?n khi hover */
            }

            /* CSS cho nút Remove */
            .shoping__cart__table tbody td form button[type="submit"]:last-child {
                padding: 8px 15px;
                background-color: #dc3545; /* Màu ?? cho nút Remove */
                color: white;
                border: none;
                border-radius: 4px;
                font-size: 14px;
                font-weight: 600;
                cursor: pointer;
                transition: background-color 0.3s;
            }

            .shoping__cart__table tbody td form button[type="submit"]:last-child:hover {
                background-color: #c82333; /* Màu ??m h?n khi hover */
            }

            /* CSS cho s?n ph?m (?? c?n ch?nh ?nh và tên s?n ph?m) */
            .shoping__cart__item {
                display: flex;
                align-items: center;
                gap: 15px;
            }

            .shoping__cart__item img {
                width: 15%;
                object-fit: cover;
                border-radius: 4px;
            }

            .shoping__cart__item span {
                font-size: 17px;
                color: #1c1c1c;
            }
        </style>
    </head>

    <body>
        <!-- Page Preloder -->
        <div id="preloder">
            <div class="loader"></div>
        </div>

        <!-- Humberger Begin -->
        <div class="humberger__menu__overlay"></div>
        <div class="humberger__menu__wrapper">
            <div class="humberger__menu__logo">
                <a href="#"><img src="img/logo.png" alt=""></a>
            </div>
            <div class="humberger__menu__cart">
                <ul>
                    <li><a href="shoping-cart.jsp"><i class="fa fa-shopping-bag"></i> </a></li>
                    <li><a href="ordertotal"><i class="fa fa-file-text"></i> </a></li>
                </ul>
            </div>
            <div class="humberger__menu__widget">
                <div class="header__top__right__language">
                    <img src="img/language.png" alt="">
                    <div>English</div>
                </div>
                <div class="header__top__right__auth">
                    <c:if test="${sessionScope.customer eq null}">
                        <a href="login.jsp"><i class="fa fa-user"></i> Login</a>
                    </c:if>
                    <c:if test="${sessionScope.customer ne null}">
                        <a href="logout"><i class="fa fa-user"></i> Logout</a>
                    </c:if>
                </div>
            </div>
            <nav class="humberger__menu__nav mobile-menu">
                <ul>
                    <li class="active"><a href="home">Home</a></li>
                    <li><a href="shopgridcontroller">Shop</a></li>
                </ul>
            </nav>
            <div id="mobile-menu-wrap"></div>
            <div class="header__top__right__social">
                <c:if test="${sessionScope.customer ne null and sessionScope.customer.roleID == 1}">
                    <a href="manage-account.jsp"><i class="fa fa-user"> </i> Manage Account </a>
                </c:if>
                <a href="details-account.jsp"><i class="fa fa-user"> </i> Details Account </a>
            </div>
            <div class="humberger__menu__contact">
                <ul>
                    <li><i class="fa fa-envelope"></i> Snackexpress@gmail.com</li>
                    <li>Products are served with the best quality</li>
                </ul>
            </div>
        </div>
        <!-- Humberger End -->

        <!-- Header Section Begin -->
        <header class="header">
            <div class="header__top">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-6">
                            <div class="header__top__left">
                                <ul>
                                    <li><i class="fa fa-envelope"></i> Snackexpress@gmail.com</li>
                                    <li>Products are served with the best quality</li>
                                </ul>
                            </div>
                        </div>
                        <div class="col-lg-6">
                            <div class="header__top__right">
                                <div class="header__top__right__social">
                                    <c:if test="${sessionScope.customer ne null and sessionScope.customer.roleID == 1}">
                                        <a href="manage-account.jsp"><i class="fa fa-user"> </i> Manage Account </a>
                                    </c:if>
                                    <a href="details-account.jsp"><i class="fa fa-user"> </i> Details Account </a>
                                </div>
                                <div class="header__top__right__language">
                                    <img src="img/language.png" alt="">
                                    <div>English</div>
                                </div>
                                <div class="header__top__right__auth">
                                    <c:if test="${sessionScope.customer eq null}">
                                        <a href="login.jsp"><i class="fa fa-user"></i> Login</a>
                                    </c:if>
                                    <c:if test="${sessionScope.customer ne null}">
                                        <a href="logout"><i class="fa fa-user"></i> Logout</a>
                                    </c:if>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="container">
                <div class="row">
                    <div class="col-lg-3">
                        <div class="header__logo">
                            <a href="home"><img src="img/logo.png" alt=""></a>
                        </div>
                    </div>
                    <div class="col-lg-6">
                        <nav class="header__menu">
                            <ul>
                                <li><a href="home">Home</a></li>
                                <li class="active"><a href="shopgridcontroller">Shop</a></li>
                            </ul>
                        </nav>
                    </div>
                    <div class="col-lg-3">
                        <div class="header__cart">
                            <ul>
                                <li><a href="shoping-cart.jsp"><i class="fa fa-shopping-bag"></i> </a></li>
                                <li><a href="ordertotal"><i class="fa fa-file-text"></i> </a></li>
                            </ul>
                        </div>
                    </div>
                </div>
                <div class="humberger__open">
                    <i class="fa fa-bars"></i>
                </div>
            </div>
        </header>
        <!-- Header Section End -->

        <!-- Hero Section Begin -->
        <section class="hero hero-normal">
            <div class="container">
                <div class="row">
                    <div class="col-lg-3">
                        <div class="hero__categories">
                        </div>
                    </div>
                    <div class="col-lg-9">
                        <div class="hero__search">
                            <div class="hero__search__form">
                                <form action="#">
                                    <input type="text" placeholder="What do yo u need?">
                                    <button type="submit" class="site-btn">SEARCH</button>
                                </form>
                            </div>
                            <div class="hero__search__phone">
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- Hero Section End -->

        <!-- Breadcrumb Section Begin -->
        <section class="breadcrumb-section set-bg" data-setbg="img/breadcrumb.jpg">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12 text-center">
                        <div class="breadcrumb__text">
                            <h2>Shopping Cart</h2>
                            <div class="breadcrumb__option">
                                <a href="home">Home</a>
                                <span>Shopping Cart</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- Breadcrumb Section End -->

        <!-- Shoping Cart Section Begin -->


        <c:if test="${empty cart.allItems}">
            <p>No items in your cart.</p>
        </c:if>
        <c:if test="${not empty cart.allItems}">
            <section class="shoping-cart spad">
                <div class="container">
                    <div class="row">
                        <div class="col-lg-12">
                            <div class="shoping__cart__table">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Product</th>
                                            <th>Quantity</th>
                                            <th>Price</th>
                                            <th>Total</th>
                                            <th>Action</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:set var="totalPrice" value="0"/>
                                        <c:forEach var="item" items="${cart.allItems}">
                                            <tr>
                                                <td><img  src="img1/${item.product.imgURL}" alt="Product Image" width="50" height="50" style="margin-right: 10px">${item.product.productName}</td>
                                                <td>
                                                    <form action="CartController" method="post">
                                                        <input type="hidden" name="productID" value="${item.product.productID}" />
                                                        <input type="number" name="quantity" value="${item.quantity}" min="1" />
                                                        <input type="hidden" name="action" value="update" />
                                                        <input type="submit" value="Update" />
                                                    </form>
                                                </td>
                                                <td><fmt:formatNumber value="${item.product.unitPrice}" type="number" groupingUsed="true" /> VND</td>
                                                <td><fmt:formatNumber value="${item.product.unitPrice * item.quantity}" type="number" groupingUsed="true" /> VND </td>

                                                <c:set var="itemTotal" value="${item.product.unitPrice * item.quantity}" />
                                                <c:set var="totalPrice" value="${totalPrice + itemTotal}" />

                                                <td>
                                                    <form action="CartController" method="post">
                                                        <input type="hidden" name="productID" value="${item.product.productID}" />
                                                        <input type="hidden" name="action" value="remove" />
                                                        <input type="submit" value="Remove" />
                                                    </form>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </div>
                        </div>
                    </div>
                    <div class="row">
                        <div class="col-lg-12">
                            <div class="shoping__cart__btns">
                                <a href="home?cname=All" class="primary-btn cart-btn">CONTINUE SHOPPING</a>
                            </div>
                        </div>
                        <div class="col-lg-6">
                            <div class="shoping__continue">
                            </div>
                        </div>
                        <div class="col-lg-6">
                            <div class="shoping__checkout">
                                <h5>Cart Total</h5>
                                <ul>
                                    <li>Subtotal <span><fmt:formatNumber value="${totalPrice}" type="number" groupingUsed="true" /> VND </span></li>
                                    <li>Total <span> <fmt:formatNumber value="${totalPrice}" type="number" groupingUsed="true" /> VND </span></li>
                                </ul>
                                <a href="checkout.jsp" class="primary-btn">PROCEED TO CHECKOUT</a>
                            </div>
                        </div>
                    </div>
                </div>
            </section>
        </c:if>
        <!-- Shoping Cart Section End -->

        <!-- Footer Section Begin -->
        <footer class="footer spad">
            <div class="container">
                <div class="row">
                    <div class="col-lg-3 col-md-6 col-sm-6">
                        <div class="footer__about">
                            <div class="footer__about__logo">
                                <a href="home"><img src="img/logo.png" alt=""></a>
                            </div>
                            <ul>
                                <li>Address: Hola H Town</li>
                                <li>Phone: +84 668 752 04</li>
                                <li>Email: SnackExpess@gmail.com</li>
                            </ul>
                        </div>
                    </div>
                    <div class="col-lg-4 col-md-6 col-sm-6 offset-lg-1">
                    </div>
                    <div class="col-lg-4 col-md-12">
                        <div class="footer__widget">
                            <h6>Join Our Newsletter Now</h6>
                            <p>Sign up now for updates on our latest store and special offers.</p>
                        </div>
                    </div>
                </div>
                <div class="row">
                    <div class="col-lg-12">
                        <div class="footer__copyright">
                            <div class="footer__copyright__text"><p><!-- Link back to Colorlib can't be removed. Template is licensed under CC BY 3.0. -->
                                    Copyright ©<script>document.write(new Date().getFullYear());</script> All rights reserved | This template is made with <i class="fa fa-heart" aria-hidden="true"></i> by <a href="https://colorlib.com" target="_blank">Colorlib</a>
                                    <!-- Link back to Colorlib can't be removed. Template is licensed under CC BY 3.0. --></p></div>
                            <div class="footer__copyright__payment"><img src="img/payment-item.png" alt=""></div>
                        </div>
                    </div>
                </div>
            </div>
        </footer>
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