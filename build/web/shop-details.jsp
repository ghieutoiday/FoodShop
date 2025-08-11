<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<%@ page import="model.Product" %>
<c:if test="${sessionScope.customer.roleID == 1}">
    <c:redirect url="login.jsp" />
</c:if>

<c:if test="${sessionScope.customer.roleID == 3}">
    <c:redirect url="login.jsp" />
</c:if>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="description" content="Snack Express - Snack Store">
    <meta name="keywords" content="Snack, shopping, online">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Snack Express | Product Details</title>

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Cairo:wght@200;300;400;600;900&display=swap" rel="stylesheet">

    <!-- CSS Styles -->
    <link rel="stylesheet" href="css/bootstrap.min.css" type="text/css">
    <link rel="stylesheet" href="css/font-awesome.min.css" type="text/css">
    <link rel="stylesheet" href="css/elegant-icons.css" type="text/css">
    <link rel="stylesheet" href="css/nice-select.css" type="text/css">
    <link rel="stylesheet" href="css/jquery-ui.min.css" type="text/css">
    <link rel="stylesheet" href="css/owl.carousel.min.css" type="text/css">
    <link rel="stylesheet" href="css/slicknav.min.css" type="text/css">
    <link rel="stylesheet" href="css/style.css" type="text/css">
</head>
<body>
    <!-- Redirect admin to admin.jsp -->
    <c:if test="${sessionScope.customer.roleID == 1}">
        <c:redirect url="admin.jsp" />
    </c:if>

    <!-- Page Preloader -->
    <div id="preloder">
        <div class="loader"></div>
    </div>

    <!-- Humberger Menu -->
    <div class="humberger__menu__overlay"></div>
    <div class="humberger__menu__wrapper">
        <div class="humberger__menu__logo">
            <a href="home"><img src="img/logo.png" alt="Snack Express Logo"></a>
        </div>
        <div class="humberger__menu__cart">
            <ul>
                <li><a href="shoping-cart.jsp"><i class="fa fa-shopping-bag"></i></a></li>
            </ul>
        </div>
        <div class="humberger__menu__widget">
            <div class="header__top__right__language">
                <img src="img/language.png" alt="Language">
                <div>English</div>
            </div>
            <div class="header__top__right__auth">
                <c:choose>
                    <c:when test="${sessionScope.customer == null}">
                        <a href="login.jsp"><i class="fa fa-user"></i> Login</a>
                    </c:when>
                    <c:otherwise>
                        <a href="logout"><i class="fa fa-user"></i> Logout</a>
                    </c:otherwise>
                </c:choose>
            </div>
        </div>
        <nav class="humberger__menu__nav mobile-menu">
            <ul>
                <li class="active"><a href="home">Home</a></li>
                <li><a href="shopgridcontroller">Shop</a></li>
            </ul>
        </nav>
        <div class="header__top__right__social">
            <c:if test="${sessionScope.customer != null && sessionScope.customer.roleID == 1}">
                <a href="manage-account.jsp"><i class="fa fa-user"></i> Manage Account</a>
            </c:if>
            <a href="details-account.jsp"><i class="fa fa-user"></i> Details Account</a>
        </div>
        <div class="humberger__menu__contact">
            <ul>
                <li><i class="fa fa-envelope"></i> Snackexpress@gmail.com</li>
                <li>Products are served with the best quality</li>
            </ul>
        </div>
    </div>

    <!-- Header Section -->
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
                                <c:if test="${sessionScope.customer != null && sessionScope.customer.roleID == 1}">
                                    <a href="manage-account.jsp"><i class="fa fa-user"></i> Manage Account</a>
                                </c:if>
                                <a href="details-account.jsp"><i class="fa fa-user"></i> Details Account</a>
                            </div>
                            <div class="header__top__right__language">
                                <img src="img/language.png" alt="Language">
                                <div>English</div>
                            </div>
                            <div class="header__top__right__auth">
                                <c:choose>
                                    <c:when test="${sessionScope.customer == null}">
                                        <a href="login.jsp"><i class="fa fa-user"></i> Login</a>
                                    </c:when>
                                    <c:otherwise>
                                        <a href="logout"><i class="fa fa-user"></i> Logout</a>
                                    </c:otherwise>
                                </c:choose>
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
                        <a href="home"><img src="img/logo.png" alt="Snack Express Logo"></a>
                    </div>
                </div>
                <div class="col-lg-6">
                    <nav class="header__menu">
                        <ul>
                            <li class="active"><a href="home">Home</a></li>
                            <li><a href="shopgridcontroller">Shop</a></li>
                        </ul>
                    </nav>
                </div>
                <div class="col-lg-3">
                    <div class="header__cart">
                        <ul>
                            <li><a href="shoping-cart.jsp"><i class="fa fa-shopping-bag"></i></a></li>
                        </ul>
                    </div>
                </div>
            </div>
            <div class="humberger__open">
                <i class="fa fa-bars"></i>
            </div>
        </div>
    </header>

    <!-- Breadcrumb Section -->
    <section class="breadcrumb-section set-bg" data-setbg="img/breadcrumb.jpg">
        <div class="container">
            <div class="row">
                <div class="col-lg-12 text-center">
                    <div class="breadcrumb__text">
                        <h2>Snack Express</h2>
                        <div class="breadcrumb__option">
                            <a href="home">Home</a>
                            <a href="shop-grid.jsp">Snack</a>
                            <span>Snack Package</span>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Product Details Section -->
    <section class="product-details spad">
        <div class="container">
            <div class="row">
                <div class="col-lg-6 col-md-6">
                    <div class="product__details__pic">
                        <div class="product__details__pic__item">
                            <img class="product__details__pic__item--large" src="img1/${pdetail.imgURL}" alt="${pdetail.productName}">
                        </div>
                    </div>
                </div>
                <div class="col-lg-6 col-md-6">
                    <div class="product__details__text">
                        <h3>${pdetail.productName}</h3>
                        <div class="product__details__rating">
                            <i class="fa fa-star"></i>
                            <i class="fa fa-star"></i>
                            <i class="fa fa-star"></i>
                            <i class="fa fa-star"></i>
                            <i class="fa fa-star-half-o"></i>
                            <span>(18 reviews)</span>
                        </div>
                        <fmt:setLocale value="vi_VN"/>
                        <div class="product__details__price">
                            <fmt:formatNumber value="${pdetail.unitPrice}" type="currency"/>
                        </div>
                        <p>${pdetail.description}</p>
                        <div class="product__details__quantity">
                            <!-- Bỏ trống khối này vì sẽ dời input xuống form -->
                        </div>
                        <%
                            Product product = (Product) request.getAttribute("pdetail");
                            if (product != null) {
                        %>
                        <form action="AddToCardController" method="post">
                            <input type="hidden" name="productID" value="<%= product.getProductID() %>">
                            <div class="quantity">
                                <div class="pro-qty">
                                    <input type="number" name="quantity" value="1" min="1" max="<%= product.getQuantity() %>" class="quantity-input">
                                </div>
                            </div>
                            <button type="submit" class="primary-btn">Add to Cart</button>
                        </form>
                        <%
                            } else {
                        %>
                        <p>Product not found!</p>
                        <%
                            }
                        %>
                        <ul>
                            <li><b>Availability:</b> <span>${pdetail.quantity}</span></li>
                        </ul>
                    </div>
                </div>
            </div>
        </div>
    </section>

    <!-- Footer Section -->
    <footer class="footer spad">
        <div class="container">
            <div class="row">
                <div class="col-lg-3 col-md-6 col-sm-6">
                    <div class="footer__about">
                        <div class="footer__about__logo">
                            <a href="home"><img src="img/logo.png" alt="Snack Express Logo"></a>
                        </div>
                        <ul>
                            <li>Address: Hola H Town</li>
                            <li>Phone: +84 668 752 04</li>
                            <li>Email: Snackexpress@gmail.com</li>
                        </ul>
                    </div>
                </div>
                <div class="col-lg-4 col-md-6 col-sm-6 offset-lg-1">
                    <div class="footer__widget">
                        <h6>Quick Links</h6>
                        <ul>
                            <li><a href="home">Home</a></li>
                            <li><a href="shopgridcontroller">Shop</a></li>
                            <li><a href="shoping-cart.jsp">Shopping Cart</a></li>
                        </ul>
                    </div>
                </div>
                <div class="col-lg-4 col-md-12">
                    <div class="footer__widget">
                        <h6>Join Our Newsletter</h6>
                        <p>Get updates on our latest store and special offers.</p>
                        <form action="#">
                            <input type="email" placeholder="Enter your email">
                            <button type="submit" class="primary-btn">Subscribe</button>
                        </form>
                    </div>
                </div>
            </div>
            <div class="row">
                <div class="col-lg-12">
                    <div class="footer__copyright">
                        <div class="footer__copyright__text">
                            <p>Copyright © <script>document.write(new Date().getFullYear());</script> All rights reserved | This template is made with <i class="fa fa-heart" aria-hidden="true"></i> by <a href="https://colorlib.com" target="_blank">Colorlib</a></p>
                        </div>
                        <div class="footer__copyright__payment">
                            <img src="img/payment-item.png" alt="Payment Methods">
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </footer>

    <!-- JS Plugins -->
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