/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dal.ProductDAO;
import dal.ReportDAO;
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
import model.ProductReport;

/**
 *
 * @author admin
 */
@WebServlet(name = "HomeController", urlPatterns = {"/home"})
public class HomeController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        // init session
        HttpSession session = request.getSession();

        ProductDAO dao = new ProductDAO();
        
        
        //check sản phẩm còn hay hết
        List<Product> listProduct = dao.getAllProduct();
        for (Product product : listProduct) {
            if(product.getQuantity() == 0){
                dao.updateStatusProduct(product.getProductID(), "Deactive");
            }
        }
        
        //gui top 5
        ReportDAO reportDAO = new ReportDAO();
        List<ProductReport> list5Product = reportDAO.getTop5Product();        
        session.setAttribute("top5List", list5Product);

        List<Product> list = dao.getAllProduct();

        request.setAttribute("listP", list);

        request.getRequestDispatcher("index.jsp").forward(request, response);
    }

}
