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

/**
 *
 * @author Computer
 */
public class CategoryDAO extends DBContext {

    public CategoryDAO() {
        super();
    }

    public Category getCategoryById(int id) {
        Category category = null;
        try {
            String sql = "select * from Categories where CategoryID = " + id;
            PreparedStatement st = connection.prepareStatement(sql);
            ResultSet rs = st.executeQuery();
            if (rs.next()) {//Kiểm tra xem có tồn tại dữ liệu trong ResultSet hay ko
                int Cid = rs.getInt("CategoryID");
                String name = rs.getString("CategoryName");
                category = new Category(Cid, name);
            }
        } catch (SQLException e) {
            System.out.println(e);
        }
        return category;
    }

    //Hàm getALL
    public List<Category> getAllCategory() {
        List<Category> list = new ArrayList<>();

        String sql = "SELECT [CategoryID]\n"
                + "      ,[CategoryName]\n"
                + "  FROM [dbo].[Categories]";

        try {
            PreparedStatement ps = connection.prepareStatement(sql);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Category category = new Category(rs.getInt("CategoryID"), rs.getString("CategoryName"));
                list.add(category);
            }

        } catch (SQLException ex) {
            Logger.getLogger(CategoryDAO.class.getName()).log(Level.SEVERE, null, ex);
        }

        return list;
    }

    public static void main(String[] args) {
        CategoryDAO cd = new CategoryDAO();
        Category supplier = cd.getCategoryById(1);
        System.out.println(supplier.getCategoryName());
    }
}
