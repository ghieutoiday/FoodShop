<%-- 
    Document   : order-cart
    Created on : Mar 16, 2025, 6:20:25 PM
    Author     : Computer
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<c:if test="${sessionScope.customer eq null}">
    <c:redirect url="login.jsp" />
</c:if>
<c:if test="${sessionScope.customer.roleID == 1}">
    <c:redirect url="login.jsp" />
</c:if>

<c:if test="${sessionScope.customer.roleID == 3}">
    <c:redirect url="login.jsp" />
</c:if>
<!DOCTYPE html>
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
        
        <style>
            .product-image {
                width: 20%;
                height: 150px;
                object-fit: contain; /* Hiển thị toàn bộ ảnh mà không bị cắt */
                border-radius: 8px;
                margin-bottom: 10px;
                background-color: white; /* Nếu ảnh không full khung, nền sẽ là trắng */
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
                    <li>
                        <a href="order-cart.jsp"><i class="fa fa-file-text"></i> </a>
                    </li>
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
                                <li><a href="shopgridcontroller">Shop</a></li>

                            </ul>
                        </nav>
                    </div>
                    <div class="col-lg-3">
                        <div class="header__cart">
                            <ul>

                                <li><a href="shoping-cart.jsp"><i class="fa fa-shopping-bag"></i> </a></li>
                                <li>
                                    <a href="order-cart.jsp"><i class="fa fa-file-text"></i> </a>
                                </li>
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
                            <h2>Order Cart</h2>
                            <div class="breadcrumb__option">
                                <a href="home">Home</a>
                                <span>Order Cart</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </section>
        <!-- Breadcrumb Section End -->

        <!-- Order Cart Section Begin -->
        <section class="shoping-cart spad">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12">
                        <div class="shoping__cart__table">
                            <c:if test="${listOrder ne null}">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Order ID</th>
                                            <th>Order Date</th>
                                            <th>Delivery Date</th>
                                            <th>Status</th>
                                            <th>Payment Method</th>
                                            <th>Total Price</th>
                                            <th>Detail</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${listOrder}" var="o">
                                            <tr>
                                                <td>
                                                    <h5>${o.orderID}</h5>
                                                </td>
                                                <td >
                                                    <h5>${o.orderDate}</h5>
                                                </td>
                                                <td >
                                                    <h5>${o.deliveryDate}</h5>
                                                </td>
                                                <td >
                                                    <h5>${o.status}</h5>
                                                </td>
                                                <td >
                                                    <h5>${o.paymentForm}</h5>
                                                </td>
                                                <td >
                                                    <h5>${o.totalPrice}</h5>
                                                </td>
                                                <td >
                                                    <h5><a href="orderdetail?orderid=${o.orderID}" style="color: red">Show detail</a></h5>
                                                </td>
                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </c:if>
                            <c:if test="${listOrderDetail ne null}">
                                <table>
                                    <thead>
                                        <tr>
                                            <th>Order ID</th>
                                            <th>Product Name</th>
                                            <th>Product Image</th>
                                            <th>Unit Price</th>
                                            <th>Quantity</th>
                                        </tr>
                                    </thead>
                                    <tbody>
                                        <c:forEach items="${listOrderDetail}" var="o">
                                            <tr>
                                                <td>
                                                    <h5>${o.orderID}</h5>
                                                </td>
                                                <td >
                                                    <h5>${o.productName}</h5>
                                                </td>
                                                <td>
                                                    <img src="img1/${o.productImg}" alt="${p.product.productName}" class="product-image">

                                                </td>
                                                <td >
                                                    <h5>${o.unitPrice}</h5>
                                                </td>
                                                <td >
                                                    <h5>${o.quantity}</h5>
                                                </td>

                                            </tr>
                                        </c:forEach>
                                    </tbody>
                                </table>
                            </c:if>

                        </div>
                    </div>
                </div>

            </div>
        </section>
        <!-- Order Cart Section End -->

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
                                    Copyright &copy;<script>document.write(new Date().getFullYear());</script> All rights reserved | This template is made with <i class="fa fa-heart" aria-hidden="true"></i> by <a href="https://colorlib.com" target="_blank">Colorlib</a>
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