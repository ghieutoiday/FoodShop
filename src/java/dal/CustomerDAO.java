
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
import model.Customer;

/**
 *
 * @author gtrun
 */
public class CustomerDAO extends DBContext {

    public CustomerDAO() {
        super();
    }

    //Hàm getAll
    public List<Customer> getAllCustomers() {
        List<Customer> list = new ArrayList<>();
        String sql = """
                     SELECT [CustomerID]
                           ,[CustomerName]
                           ,[Sex]
                           ,[Email]
                           ,[Phone]
                           ,[Password]
                           ,[RoleID]
                           ,[Address]
                       FROM [dbo].[Customers]""";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Customer customer = new Customer(rs.getInt("CustomerID"), rs.getString("CustomerName"),
                        rs.getString("Sex"), rs.getString("Email"), rs.getString("Phone"),
                        rs.getString("Password"), rs.getInt("RoleID"), rs.getString("Address"));
                list.add(customer);
            }

        } catch (SQLException ex) {
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return list;
    }

    //Hàm getUserBy ID 
    public Customer getCustomersByID(int id) {
        Customer customer = null;
        String sql = """
                     SELECT [CustomerID]
                           ,[CustomerName]
                           ,[Sex]
                           ,[Email]
                           ,[Phone]
                           ,[Password]
                           ,[RoleID]
                           ,[Address]
                       FROM [dbo].[Customers]
                       WHERE CustomerID = ?""";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                customer = new Customer(rs.getInt("CustomerID"), rs.getString("CustomerName"),
                        rs.getString("Sex"), rs.getString("Email"), rs.getString("Phone"),
                        rs.getString("Password"), rs.getInt("RoleID"), rs.getString("Address"));
            }

        } catch (SQLException ex) {
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return customer;
    }

    //Hàm checkUser để login
    public Customer getCustomer(String email, String password) {
        Customer customer = null;
        String sql = """
                     SELECT [CustomerID]
                           ,[CustomerName]
                           ,[Sex]
                           ,[Email]
                           ,[Phone]
                           ,[Password]
                           ,[RoleID]
                           ,[Address]
                       FROM [dbo].[Customers]
                     WHERE Email = ? and Password = ? """;

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, email);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                customer = new Customer(rs.getInt("CustomerID"), rs.getString("CustomerName"),
                        rs.getString("Sex"), rs.getString("Email"), rs.getString("Phone"),
                        rs.getString("Password"), rs.getInt("RoleID"), rs.getString("Address"));
            }

        } catch (SQLException ex) {
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        return customer;
    }

    // Hàm thêm 1 tài khoản
    public int addCustomer(Customer customer) {
        int n = 0;
        String sql = """
                     INSERT INTO [dbo].[Customers]
                                ([CustomerName]
                                ,[Sex]
                                ,[Email]
                                ,[Phone]
                                ,[Password]
                                ,[RoleID]
                                ,[Address])
                          VALUES
                                (?,?,?,?,?,?,?)""";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, customer.getCustomerName());
            ps.setString(2, customer.getSex());
            ps.setString(3, customer.getEmail());
            ps.setString(4, customer.getPhone());
            ps.setString(5, customer.getPassword());
            ps.setInt(6, customer.getRoleID());
            ps.setString(7, customer.getAddress());
            n = ps.executeUpdate();

        } catch (SQLException ex) {
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        //Nếu n > 0 là add thành công;
        return n;
    }

    //Hàm update tài khoản
    public int updateCustomer(Customer customer) {
        int n = 0;
        String sql = """
                     UPDATE [dbo].[Customers]
                        SET [CustomerName] = ?
                           ,[Sex] = ?
                           ,[Email] = ?
                           ,[Phone] = ?
                           ,[Password] = ?
                           ,[RoleID] = ?
                           ,[Address] = ?
                      WHERE CustomerID = ?""";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ps.setString(1, customer.getCustomerName());
            ps.setString(2, customer.getSex());
            ps.setString(3, customer.getEmail());
            ps.setString(4, customer.getPhone());
            ps.setString(5, customer.getPassword());
            ps.setInt(6, customer.getRoleID());
            ps.setString(7, customer.getAddress());
            ps.setInt(8, customer.getCustomerID());
            n = ps.executeUpdate();
        } catch (SQLException ex) {
            Logger.getLogger(CustomerDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return n;
    }

    public boolean checkEmail(String email) {
        boolean a = true;
        List<Customer> list = getAllCustomers();

        for (Customer customer : list) {
            if( email.equals(customer.getEmail())){
                a =  false;
            }
        }
        return a;
    }

    public static void main(String[] args) {
        CustomerDAO cusDAO = new CustomerDAO();
        Customer customer = new Customer(22, "Nguyen Gia Huy", "male", "chinh@123", "01928", "123", 2, "Hung Yen");
        //int n = cusDAO.addCustomer(customer2);
        //int n = cusDAO.updateCustomer(customer);
        //int n = cusDAO.deleteCustomer(21);
        int n = cusDAO.updateCustomer(customer);
        List<Customer> list = cusDAO.getAllCustomers();
        System.out.println(n);
        
        System.out.println(cusDAO.getCustomer("dangkhuong28062004@gmail.com", "123").getRoleID());
    }

}
