/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dal;

import model.Supplier;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 *
 * @author Computer
 */
public class SupplierDAO extends DBContext{

    public SupplierDAO() {
        super();
    }
    
    public Supplier getSupplierById(int id) {
        Supplier supplier = null;
        try {
            String sql = "select * from Suppliers where SupplierID = " + id;
            PreparedStatement st = connection.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {//Kiểm tra xem có tồn tại dữ liệu trong ResultSet hay ko
                int sId = rs.getInt("SupplierID");
                String name = rs.getString("SupplierName");
                String addr = rs.getString("Address");
                String hotline = rs.getString("Hotline");
                
                supplier = new Supplier(sId, name, addr, hotline);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return supplier;
    }
    
    //Hàm getAll
    public List<Supplier> getAllSupplier(){
        List<Supplier> list = new ArrayList<>();
        
        String sql = "SELECT [SupplierID]\n"
                + "      ,[SupplierName]\n"
                + "      ,[Address]\n"
                + "      ,[Hotline]\n"
                + "  FROM [dbo].[Suppliers]";
        
        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {                
                Supplier supplier = new Supplier(rs.getInt("SupplierID"), rs.getString("SupplierName"),
                        rs.getString("Address"), rs.getString("Hotline"));
                list.add(supplier);
            }
  
            
        } catch (SQLException ex) {
            Logger.getLogger(SupplierDAO.class.getName()).log(Level.SEVERE, null, ex);
        }
        
        return list;
    }
    
    
}
