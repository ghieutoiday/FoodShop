/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dal;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import model.Category;
import model.Customer;
import model.OrderDetail;
import model.Product;
import model.Supplier;

/**
 *
 * @author Computer
 */
public class ProductDAO extends DBContext {

    public ProductDAO() {
        super();
    }

    SupplierDAO supplierDAO = new SupplierDAO();
    CategoryDAO categoryDAO = new CategoryDAO();

    public Product getProductById(int id) {
        Product product = null;
        try {
            String sql = "select * from Products where ProductID = " + id;
            PreparedStatement st = connection.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {//Kiểm tra xem có tồn tại dữ liệu trong ResultSet hay ko
                int pId = rs.getInt("ProductID");
                String name = rs.getString("ProductName");
                Supplier supplier = supplierDAO.getSupplierById(rs.getInt("SupplierID"));
                Category category = categoryDAO.getCategoryById(rs.getInt("CategoryID"));
                int quantity = rs.getInt("Quantity");
                double price = rs.getDouble("UnitPrice");
                String img = rs.getString("ImgURL");
                String des = rs.getString("Description");
                String status = rs.getString("Status");

                product = new Product(pId, name, supplier, category, quantity, price, img, des, status);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return product;
    }
    
    //Hàm check Dup
    public int checkDup(Product product){
        int n = 1;
        List<Product> list = getAllProduct();
        for (Product product1 : list) {
            if( product.getProductName().equals(product1.getProductName()) && product.getSupplier().equals(product1.getSupplier())){
                n = 0;
            }
        }

        return n;
    }

    //Hàm getALL
    public List<Product> getAllProduct() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT TOP (1000) [ProductID]\n"
                + "      ,[ProductName]\n"
                + "      ,[SupplierID]\n"
                + "      ,[CategoryID]\n"
                + "      ,[Quantity]\n"
                + "      ,[UnitPrice]\n"
                + "      ,[ImgURL]\n"
                + "      ,[Description]\n"
                + "      ,[Status]\n"
                + "  FROM [FoodShop].[dbo].[Products]";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Supplier supplier = supplierDAO.getSupplierById(rs.getInt("SupplierID"));
                Category category = categoryDAO.getCategoryById(rs.getInt("CategoryID"));
                Product product = new Product(rs.getInt("ProductID"),
                        rs.getString("ProductName"),
                        supplier,
                        category,
                        rs.getInt("Quantity"),
                        rs.getDouble("UnitPrice"),
                        rs.getString("ImgURL"),
                        rs.getString("Description"),
                        rs.getString("Status"));

                list.add(product);
            }

        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return list;
    }

    // Hàm Update Product
    public int updateProduct(Product product) {
        int n = 0;
        String sql = "UPDATE [dbo].[Products]\n"
                + "   SET [ProductName] = ?\n"
                + "      ,[SupplierID] = ?\n"
                + "      ,[CategoryID] = ?\n"
                + "      ,[Quantity] = ?\n"
                + "      ,[UnitPrice] = ?\n"
                + "      ,[ImgURL] = ?\n"
                + "      ,[Description] = ?\n"
                + "      ,[Status] = ?\n"
                + " WHERE ProductID = ?";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, product.getProductName());
            ps.setInt(2, product.getSupplier().getSupplierID()); // ID của Supplier
            ps.setInt(3, product.getCategory().getCategoryID());
            ps.setInt(4, product.getQuantity());
            ps.setDouble(5, product.getUnitPrice());
            ps.setString(6, product.getImgURL());
            ps.setString(7, product.getDescription());
            ps.setString(8, product.getStatus());
            ps.setInt(9, product.getProductID());
            n = ps.executeUpdate();

        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return n;
    }

    //Hàm addProduct
    public int addProduct(Product product) {
        int n = 0;

        String sql = "INSERT INTO [dbo].[Products]\n"
                + "           ([ProductName]\n"
                + "           ,[SupplierID]\n"
                + "           ,[CategoryID]\n"
                + "           ,[Quantity]\n"
                + "           ,[UnitPrice]\n"
                + "           ,[ImgURL]\n"
                + "           ,[Description]\n"
                + "           ,[Status])\n"
                + "     VALUES\n"
                + "           (?,?,?,?,?,?,?,?)";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, product.getProductName());
            ps.setInt(2, product.getSupplier().getSupplierID()); // ID của Supplier
            ps.setInt(3, product.getCategory().getCategoryID());
            ps.setInt(4, product.getQuantity());
            ps.setDouble(5, product.getUnitPrice());
            ps.setString(6, product.getImgURL());
            ps.setString(7, product.getDescription());
            ps.setString(8, product.getStatus());
            n = ps.executeUpdate();

        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return n;
    }

    //Hàm Xóa
    public int deleteProduct(int productID) {
        int n = 0;

        String sql = "DELETE FROM [dbo].[Products] WHERE ProductID = ?";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, productID);
            n = ps.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return n;
    }

    //Check xem có Product ở trong orderDetails hay k
    public boolean checkProduct(int productID) {
        OrderDAO orderDao = new OrderDAO();
        OrderDetailDAO orderDetailDao = new OrderDetailDAO();
        List<OrderDetail> listOrder = orderDetailDao.getAllOrder();
        ProductDAO productDao = new ProductDAO();

        for (OrderDetail orderDetail : listOrder) {
            if (productID == orderDetail.getProduct().getProductID()) {
                return false;
            }
        }

        return true;
    }

    //Check xem có sản phẩm trùng không
    public boolean checkDupProduct(Product product) {

        List<Product> listProduct = getAllProduct();

        for (Product product1 : listProduct) {
            if (product.equals(product1)) {
                return true;
            }
        }

        return false;
    }

    //Thịnh
    public List<Product> getAllProductDecreasing() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM [dbo].[Products] order by UnitPrice desc";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Supplier supplier = supplierDAO.getSupplierById(rs.getInt("SupplierID"));
                Category category = categoryDAO.getCategoryById(rs.getInt("CategoryID"));
                Product product = new Product(rs.getInt("ProductID"),
                        rs.getString("ProductName"),
                        supplier,
                        category,
                        rs.getInt("Quantity"),
                        rs.getDouble("UnitPrice"),
                        rs.getString("ImgURL"),
                        rs.getString("Description"),
                        rs.getString("Status"));

                list.add(product);
            }

        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return list;
    }

    public List<Product> getAllProductAscending() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM [dbo].[Products] order by UnitPrice asc";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Supplier supplier = supplierDAO.getSupplierById(rs.getInt("SupplierID"));
                Category category = categoryDAO.getCategoryById(rs.getInt("CategoryID"));
                Product product = new Product(rs.getInt("ProductID"),
                        rs.getString("ProductName"),
                        supplier,
                        category,
                        rs.getInt("Quantity"),
                        rs.getDouble("UnitPrice"),
                        rs.getString("ImgURL"),
                        rs.getString("Description"),
                        rs.getString("Status"));

                list.add(product);
            }

        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return list;
    }

    public List<Product> getProductByCategory(int cname) {
        List<Product> list = new ArrayList<>();
        String sql = "select * from Products where categoryID ='" + cname + "'";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Supplier supplier = supplierDAO.getSupplierById(rs.getInt("SupplierID"));
                Category category = categoryDAO.getCategoryById(rs.getInt("CategoryID"));
                Product product = new Product(rs.getInt("ProductID"),
                        rs.getString("ProductName"),
                        supplier,
                        category,
                        rs.getInt("Quantity"),
                        rs.getDouble("UnitPrice"),
                        rs.getString("ImgURL"),
                        rs.getString("Description"),
                        rs.getString("Status"));

                list.add(product);
            }

        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }

    //????? Lỗi hay k
    public int updateCustomers(Customer cus) {
        int n = 0;
        String sql = "UPDATE [dbo].[Customers]\n"
                + "   SET [CustomerName] = ?"
                + "      ,[Sex] = ?"
                + "      ,[phone] = ?"
                + "      ,[Password] = ?"
                + "      ,[Address] = ?"
                + " WHERE [customerID] = ?";
        try {
            PreparedStatement pre = connection.prepareStatement(sql);
            pre.setString(1, cus.getCustomerName());
            pre.setString(2, cus.getSex());
            pre.setString(3, cus.getPhone());
            pre.setString(4, cus.getPassword());
            pre.setString(5, cus.getAddress());
            pre.setInt(9, cus.getCustomerID());
            n = pre.executeUpdate();

        } catch (SQLException ex) {
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return n;
    }

    public List<Product> searchByName(String name) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Products WHERE ProductName = ?";

        try (PreparedStatement ps = connection.prepareStatement(sql)) {
            ps.setString(1, name);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Supplier supplier = supplierDAO.getSupplierById(rs.getInt("SupplierID"));
                    Category category = categoryDAO.getCategoryById(rs.getInt("CategoryID"));
                    Product product = new Product(rs.getInt("ProductID"),
                            rs.getString("ProductName"),
                            supplier,
                            category,
                            rs.getInt("Quantity"),
                            rs.getDouble("UnitPrice"),
                            rs.getString("ImgURL"),
                            rs.getString("Description"),
                            rs.getString("Status"));

                    list.add(product);
                }
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }

    //hàm xóa sản phẩm theo id và số lượng 
    public int updateProductQuantityByOrderDetails(List<OrderDetail> orderDetails) {
        int totalUpdated = 0;
        String sql = "UPDATE [dbo].[Products]\n"
                + "   SET [Quantity] = [Quantity] - ?\n"
                + " WHERE [ProductID] = ?";

        try {
            for (OrderDetail detail : orderDetails) {
                PreparedStatement pre = connection.prepareStatement(sql);
                pre.setInt(1, detail.getQuantity()); // Lấy số lượng từ OrderDetail
                pre.setInt(2, detail.getProduct().getProductID()); // Lấy ProductID từ object Product
                totalUpdated += pre.executeUpdate();
                pre.close();
            }
        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, "Update failed", ex);
        }

        return totalUpdated;
    }
    
    //update Status:
    public int updateStatusProduct(int productID, String status) {
        int n = 0;
        String sql = "UPDATE [dbo].[Products]\n"
                + "   SET [status] = ?\n"
                + " WHERE [productID] = ?";

        try {
            PreparedStatement pre = connection.prepareStatement(sql);
            pre.setString(1, status); // Set trạng thái mới
            pre.setInt(2, productID); // Set productID để xác định sản phẩm cần cập nhật
            n = pre.executeUpdate();
            pre.close();
        } catch (SQLException ex) {
            Logger.getLogger(ProductDAO.class.getName()).log(Level.SEVERE, "Update status failed", ex);
        }

        return n;
    }

    public static void main(String[] args) {
        ProductDAO sD = new ProductDAO();
        //int n = sD.updateProductQuantity(100, 1);
        System.out.println(1);
    }
}
