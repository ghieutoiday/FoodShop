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
import jakarta.servlet.http.HttpSession;
import java.util.List;
import java.util.Vector;
import model.Product;

/**
 *
 * @author admin
 */
@WebServlet(name = "categoryController", urlPatterns = {"/category"})
public class CategoryController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        response.setContentType("text/html;charset=UTF-8");
        ProductDAO dao = new ProductDAO();
        int cname = Integer.parseInt(request.getParameter("cname"));
        List<Product> list = dao.getProductByCategory(cname);
        session.setAttribute("listP", list);
        session.setAttribute("caname", cname);

        // Thêm abc vào các thể loại 
        //session.setAttribute("caname", cname + "abc");
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }

}
