/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import dal.CustomerDAO;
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

/**
 *
 * @author gtrun
 */
@WebServlet(name = "LoginController", urlPatterns = {"/login"})

public class LoginController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        CustomerDAO customerDAO = new CustomerDAO();

        String service = request.getParameter("service");

        if ("login".equals(service)) {
            List<Customer> list = customerDAO.getAllCustomers();

            String email = request.getParameter("email");
            String password = request.getParameter("password");
            String mes = "";

            if (customerDAO.getCustomer(email, password) != null) {
                Customer customer = customerDAO.getCustomer(email, password);
                session.setAttribute("customer", customer);
                if (customerDAO.getCustomer(email, password).getRoleID() == 1) {

                    session.setAttribute("list", list);

                    request.getRequestDispatcher("admin.jsp").forward(request, response);
                    return;
                } else if (customerDAO.getCustomer(email, password).getRoleID() == 2) {
                    response.sendRedirect("home");
                } else if (customerDAO.getCustomer(email, password).getRoleID() == 3) {
                    //response.sendRedirect("login");
                    mes = "Your account are banned!!!!";
                    request.setAttribute("mes", mes);
                    request.getRequestDispatcher("login.jsp").forward(request, response);
                }

            } else {
                mes = "Invalid password or username, please re enter!!!";
                request.setAttribute("mes", mes);
                request.getRequestDispatcher("login.jsp").forward(request, response);
            }
        }

        if ("register".equals(service)) {
            CustomerDAO customerDao = new CustomerDAO();
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            String password = request.getParameter("password");

            if (customerDao.checkEmail(email) == true) {
                Customer customer = new Customer(username, null, email, null, password, 2, null);

                customerDao.addCustomer(customer);
                request.getRequestDispatcher("login.jsp").forward(request, response);
            } else {
                request.setAttribute("mesRegis", "Email Exis!!! Please enter new email!!!");
                request.getRequestDispatcher("register.jsp").forward(request, response);
            }
        }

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
