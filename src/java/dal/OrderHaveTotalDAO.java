/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.Customer;
import model.Order;
import model.OrderHaveTotal;

/**
 *
 * @author Computer
 */
public class OrderHaveTotalDAO extends DBContext {

    public OrderHaveTotalDAO() {
        super();
    }
    OrderDetailDAO orderdetailDAO = new OrderDetailDAO();
    CustomerDAO customerDAO = new CustomerDAO();

    public List<OrderHaveTotal> getAllOrderTotalByCustomerID(int id) {
        List<OrderHaveTotal> list = new ArrayList<>();
        String sql = "SELECT * FROM [dbo].[Orders] where CustomerID = " + id;

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int orderId = rs.getInt("OrderID");
                Customer customer = customerDAO.getCustomersByID(rs.getInt("CustomerID"));
                String deliveryAddr = rs.getString("DeliveryAddress");
                String pay = rs.getString("PaymentForm");
                Date orderDate = rs.getDate("OrderDate");
                Date deliveryDate = rs.getDate("DeliveryDate");
                String status = rs.getString("Status");
                double total = orderdetailDAO.getTotalPriceOfOrder(orderId);

                OrderHaveTotal order = new OrderHaveTotal(orderId, customer, deliveryAddr, pay, orderDate, deliveryDate, status, total);
                list.add(order);
            }

        } catch (SQLException ex) {
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }

    //Hàm getAllTotalCustomer
    public List<OrderHaveTotal> getAllOrderTotal() {
        List<OrderHaveTotal> list = new ArrayList<>();
        String sql = "SELECT * FROM [dbo].[Orders]";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                int orderId = rs.getInt("OrderID");
                Customer customer = customerDAO.getCustomersByID(rs.getInt("CustomerID"));
                String deliveryAddr = rs.getString("DeliveryAddress");
                String pay = rs.getString("PaymentForm");
                Date orderDate = rs.getDate("OrderDate");
                Date deliveryDate = rs.getDate("DeliveryDate");
                String status = rs.getString("Status");
                double total = orderdetailDAO.getTotalPriceOfOrder(orderId);
                if (customer == null) {
                    //System.out.println("Customer không tồn tại cho OrderID: " + orderId);
                    continue;
                }
                OrderHaveTotal order = new OrderHaveTotal(orderId, customer, deliveryAddr, pay, orderDate, deliveryDate, status, total);
                list.add(order);
            }
        } catch (SQLException ex) {

            Logger.getLogger(OrderHaveTotalDAO.class.getName()).log(Level.SEVERE, null, ex);

        }
        return list;
    }

    public static void main(String[] args) {
        OrderHaveTotalDAO o = new OrderHaveTotalDAO();
        List<OrderHaveTotal> list = o.getAllOrderTotalByCustomerID(4);
        System.out.println(list.size());
    }
}
