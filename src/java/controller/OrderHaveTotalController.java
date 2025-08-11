/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dal.OrderHaveTotalDAO;
import java.io.IOException;
import java.io.PrintWriter;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import model.Customer;
import model.OrderHaveTotal;

/**
 * Quoc
 *
 * @author Computer
 */
@WebServlet(name = "OrderHaveTotalController", urlPatterns = {"/ordertotal"})
public class OrderHaveTotalController extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet OrderHaveTotalController</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet OrderHaveTotalController at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        OrderHaveTotalDAO oHD = new OrderHaveTotalDAO();
        List<OrderHaveTotal> list = null;
        HttpSession session = request.getSession();
        //Cần thêm 1 câu if để check null nữa vì lưu trong session nên đôi khi nó bị mất
        Customer cus = (Customer) session.getAttribute("customer");

        if (cus == null) {
            System.out.println("Session không có customer, redirect về login.jsp");
            response.sendRedirect("login.jsp");
            return;
        }

        int roleID = cus.getRoleID();
        int cusID = cus.getCustomerID();

        if (roleID == 1) {
            list = oHD.getAllOrderTotal();
            System.out.println("List size từ getAllOrderTotal: " + (list != null ? list.size() : "null")); // Debug
            request.setAttribute("listOrder", list);
            System.out.println("Forward tới manage-total.jsp");
            request.getRequestDispatcher("manage-total.jsp").forward(request, response);
        } else if (roleID == 2) {
            list = oHD.getAllOrderTotalByCustomerID(cusID);
            System.out.println("List size từ getAllOrderTotalByCustomerID: " + (list != null ? list.size() : "null"));
            request.setAttribute("listOrder", list);
            request.getRequestDispatcher("order-cart.jsp").forward(request, response);
        } else {
            System.out.println("cusID không hợp lệ: " + cusID);
            response.getWriter().write("ID khách hàng không hợp lệ!");
        }
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
