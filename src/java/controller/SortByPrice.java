/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dal.ProductDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.util.List;
import model.Product;

/**
 *
 * @author admin
 */
@WebServlet(name = "SortByPrice", urlPatterns = {"/sortbyprice"})
public class SortByPrice extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        ProductDAO dao = new ProductDAO();
        String action = request.getParameter("action");
        
        if ("des".equals(action)) {
            List<Product> list = dao.getAllProductDecreasing();
            request.setAttribute("ListAllPS", list);
            request.getRequestDispatcher("shop-grid.jsp").forward(request, response);
        } else if ("asc".equals(action)) {
            List<Product> list = dao.getAllProductAscending();
            request.setAttribute("ListAllPS", list);
            request.getRequestDispatcher("shop-grid.jsp").forward(request, response);
        }
    }

}
