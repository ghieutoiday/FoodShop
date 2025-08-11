package dal;

import java.util.ArrayList;
import java.util.List;
import model.Order;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.OrderDetail;
import model.Product;

/**
 *
 * @author Computer
 */
public class OrderDetailDAO extends DBContext {

    public OrderDetailDAO() {
        super();
    }

    public List<OrderDetail> getAllOrder() {
        List<OrderDetail> list = new ArrayList<>();

        String sql = "SELECT [OrderID]\n"
                + "      ,[ProductID]\n"
                + "      ,[UnitPrice]\n"
                + "      ,[Quantity]\n"
                + "  FROM [dbo].[OrderDetails]";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();

            ProductDAO productDao = new ProductDAO();
            OrderDAO orderDao = new OrderDAO();

            while (rs.next()) {

                Product product = productDao.getProductById(rs.getInt("ProductID"));
                Order order = orderDao.getOrderByID(rs.getInt("OrderID"));

                OrderDetail orderDetail = new OrderDetail(order, product,
                        rs.getDouble("UnitPrice"),
                        rs.getInt("Quantity"));
                list.add(orderDetail);
            }

        } catch (SQLException ex) {
            Logger.getLogger(OrderDetailDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return list;
    }

    public List<OrderDetail> getAllOrderDetailByCusIdAndOrderId(int cusID, int orderID) {
        List<OrderDetail> list = new ArrayList<>();

        String sql = """
                     select * from
                     \t\tOrderDetails od join Orders o on o.OrderID = od.OrderID 
                     \t\twhere CustomerID = ? and o.OrderID = ?""";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, cusID);
            ps.setInt(2, orderID);
            ResultSet rs = ps.executeQuery();

            ProductDAO productDao = new ProductDAO();
            OrderDAO orderDao = new OrderDAO();

            while (rs.next()) {

                Product product = productDao.getProductById(rs.getInt("ProductID"));
                Order order = orderDao.getOrderByID(rs.getInt("OrderID"));

                OrderDetail orderDetail = new OrderDetail(order, product,
                        rs.getDouble("UnitPrice"),
                        rs.getInt("Quantity"));
                list.add(orderDetail);
            }

        } catch (SQLException ex) {
            Logger.getLogger(OrderDetailDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return list;
    }

    public OrderDetail getOrderDetailsByID(int orderID, int productID) {
        OrderDetail orderDetail = null;

        String sql = """
                     SELECT [OrderID]
                           ,[ProductID]
                           ,[UnitPrice]
                           ,[Quantity]
                       FROM [dbo].[OrderDetails]
                       WHERE [OrderID] = ? AND [ProductID] = ?""";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, orderID);
            ps.setInt(2, productID);
            ResultSet rs = ps.executeQuery();

            ProductDAO productDao = new ProductDAO();
            OrderDAO orderDao = new OrderDAO();

            if (rs.next()) {

                Product product = productDao.getProductById(rs.getInt("ProductID"));
                Order order = orderDao.getOrderByID(rs.getInt("OrderID"));

                orderDetail = new OrderDetail(order, product,
                        rs.getDouble("UnitPrice"),
                        rs.getInt("Quantity"));
            }

        } catch (SQLException ex) {
            Logger.getLogger(OrderDetailDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return orderDetail;
    }

    public double getTotalPriceOfOrder(int orderID) {
        String sql = "SELECT SUM(UnitPrice * Quantity) as Total FROM OrderDetails  GROUP BY OrderID Having OrderID = ?";
        double total = -1;
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, orderID);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                total = rs.getDouble("Total");
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return total;
    }
    
    public int addOrderDetail(OrderDetail orderDetail) {
        int n = 0;
        String sql = "INSERT INTO [dbo].[OrderDetails] (OrderID, ProductID, UnitPrice, Quantity) VALUES (?, ?, ?, ?)";
        
        try {
            PreparedStatement pre = connection.prepareStatement(sql);
            pre.setInt(1, orderDetail.getOrder().getOrderID());
            pre.setInt(2, orderDetail.getProduct().getProductID());
            pre.setDouble(3, orderDetail.getUnitPrice());
            pre.setInt(4, orderDetail.getQuantity());
            
            n = pre.executeUpdate();
            
        } catch (SQLException ex) {
            Logger.getLogger(OrderDetailDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        return n;
    }

    public static void main(String[] args) {
        OrderDetailDAO od = new OrderDetailDAO();
        List<OrderDetail> list = od.getAllOrderDetailByCusIdAndOrderId(2, 29);

        System.out.println(list.get(0).getProductName());
    }

}
