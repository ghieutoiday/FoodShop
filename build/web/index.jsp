<!DOCTYPE html>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<c:if test="${sessionScope.customer.roleID == 1}">
    <c:redirect url="admin.jsp" />
</c:if>


<c:if test="${sessionScope.customer.roleID == 3}">
    <c:redirect url="login.jsp" />
</c:if>

<html lang="zxx">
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

            .featured__item__pic {
                width: 250px; /* Kích th??c khung ?nh */
                height: 250px;
                border: 3px solid #ddd; /* Vi?n khung */
                border-radius: 10px; /* Bo góc khung */
                overflow: hidden; /* ??m b?o ?nh không b? tràn */
                display: flex;
                align-items: center;
                justify-content: center;
                background-size: contain; /* Gi? nguyên t? l? ?nh, hi?n th? ??y ?? */
                background-repeat: no-repeat;
                background-position: center;
                box-shadow: 0px 4px 10px rgba(0, 0, 0, 0.1); /* Hi?u ?ng ?? bóng */
                margin-left: 14%;
            }


            /* Style cho carousel container */
            .categories__slider {
                padding: 20px 0;
                background-color: #f9f9f9;
                border-radius: 10px;
            }

            /* Style cho m?i item trong slider */
            .categories__item {
                text-align: center;
                padding: 20px;
                background-color: #fff;
                border: 1px solid #ddd;
                border-radius: 10px;
                box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
                transition: transform 0.3s ease, box-shadow 0.3s ease;
                height: 300px; /* ??m b?o chi?u cao ??ng ??u */
                display: flex;
                flex-direction: column;
                justify-content: center;
                align-items: center;
            }

            /* Hi?u ?ng khi hover */
            .categories__item:hover {
                transform: translateY(-5px);
                box-shadow: 0 6px 12px rgba(0, 0, 0, 0.2);
            }

            /* Style cho hình ?nh s?n ph?m */
            .categories__item .set-bg {
                background-size: cover;
                background-position: center;
                height: 200px; /* ?i?u ch?nh chi?u cao hình ?nh */
                margin-bottom: 10px;
                display: flex;
                align-items: center;
            }

            /* Style cho tên s?n ph?m */
            .categories__item h5 {
                font-size: 18px;
                font-weight: bold;
                color: #2e7d32; /* Màu xanh lá gi?ng "N??c l?c" trong ?nh */
                margin: 10px 0;
                padding: 0 10px;
                text-align: center;
                word-wrap: break-word; /* ??m b?o tên dài s? xu?ng dòng */
            }

            /* Style cho link (n?u có) */
            .categories__item h5 a {
                color: #2e7d32;
                text-decoration: none;
            }

            .categories__item h5 a:hover {
                color: #1b5e20;
                text-decoration: underline;
            }

            /* Responsive design */
            @media (max-width: 768px) {
                .categories__item {
                    margin: 10px 0;
                    width: 100%;
                }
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
                <a href="#" onclick="location.href = 'home'"><img src="img/logo.png" alt="Logo"></a>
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
                    <li class="active" ><a href="home">Home</a></li>
                    <li><a href="shopgridcontroller">Shop</a></li>


                </ul>
            </nav>
            <div id="mobile-menu-wrap"></div>
            <div class="header__top__right__social">
                <c:if test="${sessionScope.customer ne null and sessionScope.customer.roleID == 1}">
                    <a href="manage-account.jsp"><i class="fa fa-user"> </i> Manage Account </a>
                </c:if>
                <a href="updatecustomer"><i class="fa fa-user"> </i> Details Account </a>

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
                        <div class="col-lg-6 col-md-6">
                            <div class="header__top__left">
                                <ul>
                                    <li><i class="fa fa-envelope"></i> Snackexpress@gmail.com</li>
                                    <li>Products are served with the best quality</li>
                                </ul>
                            </div>
                        </div>
                        <div class="col-lg-6 col-md-6">
                            <div class="header__top__right">
                                <div class="header__top__right__social">
                                    <c:if test="${sessionScope.customer ne null and sessionScope.customer.roleID == 1}">
                                        <a href="manage-account.jsp"><i class="fa fa-user"> </i> Manage Account </a>
                                    </c:if>
                                    <a href="updatecustomer"><i class="fa fa-user">  </i> Details Account </a>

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
                            <a href="#" onclick="location.href = 'home'"><img src="img/logo.png" alt="Logo"></a>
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
        <section class="hero">
            <div class="container">
                <div class="row">
                    <div class="col-lg-3">
                        <div class="hero__categories">


                        </div>
                    </div>
                    <div class="col-lg-9">
                        <div class="hero__search">
                            <div class="hero__search__form">
                                <form class="d-flex" action="shopgrid" method="get">
                                    <input class="form-control" name="name" type="search" placeholder="Search" aria-label="Search">
                                    <button type="submit" class="site-btn">SEARCH</button>
                                </form>

                            </div>

                        </div>
                    </div>


                    <div class="hero__item set-bg" data-setbg="img/hero/banner2.png">
                        <div class="hero__text">


                        </div>
                    </div>



                </div>
            </div>

        </section>
        <!-- Hero Section End -->

        <!-- Categories Section Begin -->
        <section class="categories">
            <div class="container">
                <div class="row">
                    <div class="categories__slider owl-carousel">
                        <c:forEach items="${top5List}" var="p">
                            <div class="col-lg-3">
                                <div class="categories__item set-bg" data-setbg="img1/${p.productImg}">
                                    <h5><a href="#">${p.productName}</a></h5>
                                </div>
                            </div>
                        </c:forEach>
                        <c:remove var="top5List" scope="session"/>
                    </div>
                </div>
            </div>
        </section>
        <!-- Categories Section End -->

        <!-- Featured Section Begin -->
        <section class="featured spad">
            <div class="container">
                <div class="row">
                    <div class="col-lg-12">
                        <div class="section-title">
                            <h2>Featured Product</h2>
                        </div>
                        <!-- 
                        <div class="featured__controls">
                            <ul>
                                <li class="active" data-filter="*">All</li>
                                <li data-filter=".oranges">Snack</li>
                                <li data-filter=".fresh-meat">Water</li>

                            </ul>
                        </div>
                        -->


                        <!-- Test -->

                        <div class="featured__controls">

                            <ul>
                                <li class="${param.cname == 'All' ? 'active' : ''}">
                                    <a class="dropdown-item" href="home?cname=All">All</a>
                                </li>
                                <li class="${param.cname == '1' ? 'active' : ''}">
                                    <a class="dropdown-item" href="category?cname=1">Food</a>
                                </li>
                                <li class="${param.cname == '2' ? 'active' : ''}">
                                    <a class="dropdown-item" href="category?cname=2">Water</a>
                                </li>
                            </ul>



                        </div>

                        <div class="row featured__filter">
                            <c:if test="${listP ne null}">
                                <c:forEach items="${listP}" var="o">
                                    <div class="col-lg-4 col-md-6 col-sm-12">
                                        <div class="featured__item">
                                            <div class="featured__item__pic set-bg" data-setbg="img1/${o.imgURL}" onclick="window.location.href = 'productDetail?pid=${o.productID}'">
                                                <ul class="featured__item__pic__hover">
                                                    <li><a href="#"><i class="fa fa-shopping-cart"></i></a></li>
                                                </ul>
                                            </div>

                                            <div class="featured__item__text">
                                                <h6><a>${o.productName}</a></h6>
                                                <fmt:setLocale value="vi_VN"/>
                                                <h5><fmt:formatNumber value="${o.unitPrice}" type="number" groupingUsed="true"/></h5>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </c:if>
                        </div>


                    </div>
                </div>
        </section>
        <!-- Featured Section End -->

        <!-- Banner Begin -->
        <div class="banner">
            <div class="container">
                <div class="row">
                    <div class="col-lg-6 col-md-6 col-sm-6">
                        <div class="banner__pic">
                            <img src="img/banner/banner-1.jpg" alt="">
                        </div>
                    </div>
                    <div class="col-lg-6 col-md-6 col-sm-6">
                        <div class="banner__pic">
                            <img src="img/banner/banner-2.jpg" alt="">
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <!-- Banner End -->

        <!-- Latest Product Section Begin -->
        <section class="latest-product spad">
            <div class="container">
                <div class="row">
                    <div class="col-lg-4 col-md-6">
                    </div> 
                </div>
            </div>
        </section>
        <!-- Latest Product Section End -->

        <!-- Blog Section Begin -->

        <!-- Blog Section End -->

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