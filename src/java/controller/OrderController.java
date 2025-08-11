/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

package controller;

import dal.OrderDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import model.Order;

/**
 *
 * @author Computer
 */
@WebServlet(name="OrderController", urlPatterns={"/manageOrder"})
public class OrderController extends HttpServlet {
   
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        
        OrderDAO orderDao = new OrderDAO();
        List<Order> listOrder = orderDao.getAllOrders();

        request.setAttribute("listOrder", listOrder);
        request.getRequestDispatcher("manage-order.jsp").forward(request, response);
    } 

    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
    throws ServletException, IOException {
        HttpSession session = request.getSession();
        String status = request.getParameter("status");
        String action = request.getParameter("action");
        OrderDAO oderDao = new OrderDAO();
        
        
        if( "edit".equals(action)){
            //String orderID = request.getParameter("orderID");
            int orderID = Integer.parseInt(request.getParameter("orderID"));
            Order order = oderDao.getOrderByID(orderID);
            //String status = order.getStatus();
            if(oderDao.updateOrderStatus(order,status) > 0){
                session.setAttribute("mesCreate", "change Success");
                response.sendRedirect("manageOrder");
            }
        }
        
        
    }
    /** 
     * Returns a short description of the servlet.
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
