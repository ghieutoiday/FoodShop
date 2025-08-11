/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dal.CategoryDAO;
import dal.OrderDetailDAO;
import dal.ProductDAO;
import dal.SupplierDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import model.Category;
import model.Product;
import model.Supplier;

@WebServlet(name = "ProductController", urlPatterns = {"/manageProduct"})

public class ProductController extends HttpServlet { //manageProduct

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        ProductDAO productDAO = new ProductDAO();
        OrderDetailDAO orderDetailsDao = new OrderDetailDAO();

        String productID = request.getParameter("productID");
        String action = request.getParameter("action");
        if ("delete".equals(action)) {
            if (productDAO.checkProduct(Integer.parseInt(productID)) == true) {
                if (productDAO.deleteProduct(Integer.parseInt(productID)) > 0) {
                    session.setAttribute("mesDelete", "DeleteSucces");
                    response.sendRedirect("manageProduct");
                    return;
                }
            } else {
                session.setAttribute("mesDelete", "The Product Have Exist In Order!!! Please Change Status To Deactive");
                response.sendRedirect("manageProduct");
                return;
            }
        }
        if (action != null) {
            session.setAttribute("action", action);
            // request.getRequestDispatcher("update-product.jsp").forward(request, response);
        }

        if ("create".equals(action)) {
            SupplierDAO supplierDao = new SupplierDAO();
            List<Supplier> listSupplier = supplierDao.getAllSupplier();

            CategoryDAO categoryDao = new CategoryDAO();
            List<Category> listCategory = categoryDao.getAllCategory();

            request.setAttribute("category", listCategory);
            request.setAttribute("supplier", listSupplier);
            request.setAttribute("action", "create");
            request.getRequestDispatcher("update-product.jsp").forward(request, response);
        }

        if (productID != null) {
            Product product = productDAO.getProductById(Integer.parseInt(productID));
            request.setAttribute("product", product);

            SupplierDAO supplierDao = new SupplierDAO();
            List<Supplier> listSupplier = supplierDao.getAllSupplier();

            CategoryDAO categoryDao = new CategoryDAO();
            List<Category> listCategory = categoryDao.getAllCategory();

            request.setAttribute("category", listCategory);
            request.setAttribute("supplier", listSupplier);
            request.getRequestDispatcher("update-product.jsp").forward(request, response);
        } else {
            List<Product> list = productDAO.getAllProduct();
            request.setAttribute("listProduct", list);
            request.getRequestDispatcher("manage-product.jsp").forward(request, response);
        }

    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        ProductDAO productDAO = new ProductDAO();
        SupplierDAO supplierDao = new SupplierDAO();
        CategoryDAO categoryDao = new CategoryDAO();

        String action = request.getParameter("action2");
        if ("edit".equals(action)) {
            int productID = Integer.parseInt(request.getParameter("productID"));
            String productName = request.getParameter("productName");
            int supplierID = Integer.parseInt(request.getParameter("supplierID"));
            Supplier supplier = supplierDao.getSupplierById(supplierID);

            int categoryID = Integer.parseInt(request.getParameter("categoryID"));
            Category category = categoryDao.getCategoryById(categoryID);

            int quantity = Integer.parseInt(request.getParameter("quantity"));
            double unitPrice = Double.parseDouble(request.getParameter("unitPrice"));
            String description = request.getParameter("description");
            String imgURL = request.getParameter("imgURL");
            String status = request.getParameter("status");
            Product productUpdate = new Product(productID, productName, supplier, category, quantity, unitPrice, imgURL, description, status);
            if (productDAO.updateProduct(productUpdate) > 0) {
                session.setAttribute("mesUpdate", "Update Success");
                response.sendRedirect("manageProduct");
            }

        }
        if ("create".equals(action)) {
            String productName = request.getParameter("productName");
            int supplierID = Integer.parseInt(request.getParameter("supplierID"));
            Supplier supplier = supplierDao.getSupplierById(supplierID);

            int categoryID = Integer.parseInt(request.getParameter("categoryID"));
            Category category = categoryDao.getCategoryById(categoryID);

            int quantity = Integer.parseInt(request.getParameter("quantity"));
            double unitPrice = Double.parseDouble(request.getParameter("unitPrice"));
            String description = request.getParameter("description");
            String imgURL = request.getParameter("imgURL");
            String status = request.getParameter("status");
            Product productUpdate = new Product(productName, supplier, category, quantity, unitPrice, imgURL, description, status);
            //if(productDAO.checkDupProduct2(productUpdate) == true){
            if (productDAO.addProduct(productUpdate) > 0) {
                session.setAttribute("mesCreate", "Add Product Success");
                response.sendRedirect("manageProduct");
            }

        }

    }

    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
