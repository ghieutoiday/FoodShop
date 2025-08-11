package controller;

import dal.OrderDAO;
import model.Cart;
import model.Customer;
import dal.OrderDetailDAO;
import dal.ProductDAO;
import java.io.IOException;
import java.sql.Date;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import model.CartItem;
import model.Order;
import model.OrderDetail;
import model.Product;

@WebServlet(name = "CheckoutController", urlPatterns = {"/CheckoutController"})
public class CheckoutController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        Cart cart = (Cart) session.getAttribute("cart");
        Customer customer = (Customer) session.getAttribute("customer");

        // Lấy thông tin từ form
        String deliveryAddress = request.getParameter("deliveryAddress");
        String paymentMethod = request.getParameter("paymentForm");

        if (deliveryAddress == null || deliveryAddress.trim().isEmpty() || paymentMethod == null) {
            session.setAttribute("message", "Please provide all required information.");
            response.sendRedirect("checkout.jsp");
            return;
        }

        // Tạo ngày đặt hàng và ngày giao hàng
        LocalDate today = LocalDate.now();
        LocalDate fiveDaysLater = today.plusDays(5);
        Date orderDate = Date.valueOf(today);
        Date deliveryDate = Date.valueOf(fiveDaysLater);

        // Tạo đối tượng Order
        Order order = new Order(customer, deliveryAddress, paymentMethod, orderDate, deliveryDate, "Processing");

        // Xử lý đơn hàng
        OrderDAO orderDAO = new OrderDAO();
        OrderDetailDAO orderDetailsDao = new OrderDetailDAO();
        ProductDAO productDao = new ProductDAO();

        try {
            int result = orderDAO.addOrder(order);
            if (result > 0) {
                List<Order> listOrder = orderDAO.getAllOrders();
                List<CartItem> listCartItem = cart.getAllItems();
                List<OrderDetail> listOrderNew = new ArrayList<>();

                for (CartItem cartItem : listCartItem) {
                    int productID = cartItem.getProduct().getProductID();
                    Product productNew = productDao.getProductById(productID);
                    int quantity = cartItem.getQuantity();
                    double unitPrice = cartItem.getProduct().getUnitPrice();
                    OrderDetail orderNew = new OrderDetail(
                            listOrder.get(listOrder.size() - 1), productNew, unitPrice, quantity
                    );
                    orderDetailsDao.addOrderDetail(orderNew);
                    listOrderNew.add(orderNew);
                }

                // Cập nhật số lượng sản phẩm trong kho
                productDao.updateProductQuantityByOrderDetails(listOrderNew);

                // Xóa giỏ hàng sau khi đặt hàng thành công
                session.removeAttribute("cart");

                // Đặt biến session để kiểm tra trạng thái đặt hàng
                session.setAttribute("orderSuccess", true);
                session.setAttribute("message", "Order placed successfully!");
            } else {
                session.setAttribute("message", "Failed to place order. Please try again.");
            }
        } catch (Exception e) {
            session.setAttribute("message", "Error occurred: " + e.getMessage());
        }

        // Chuyển hướng về checkout.jsp để hiển thị thông báo
        response.sendRedirect("checkout.jsp");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("checkout.jsp").forward(request, response);
    }
}
