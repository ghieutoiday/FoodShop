/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.util.Date;

/**
 *
 * @author Computer
 */
public class OrderHaveTotal {
    private int orderID;
    private Customer customer;
    private String deliveryAddress, paymentForm;
    private Date orderDate;
    private Date deliveryDate;
    private String status;
    private double totalPrice;

    public OrderHaveTotal() {
    }

    public OrderHaveTotal(int orderID, Customer customer, String deliveryAddress, String paymentForm, Date orderDate, Date deliveryDate, String status, double totalPrice) {
        this.orderID = orderID;
        this.customer = customer;
        this.deliveryAddress = deliveryAddress;
        this.paymentForm = paymentForm;
        this.orderDate = orderDate;
        this.deliveryDate = deliveryDate;
        this.status = status;
        this.totalPrice = totalPrice;
    }

    public int getOrderID() {
        return orderID;
    }

    public void setOrderID(int orderID) {
        this.orderID = orderID;
    }

    public Customer getCustomer() {
        return customer;
    }

    public void setCustomer(Customer customer) {
        this.customer = customer;
    }

    public String getDeliveryAddress() {
        return deliveryAddress;
    }

    public void setDeliveryAddress(String deliveryAddress) {
        this.deliveryAddress = deliveryAddress;
    }

    public String getPaymentForm() {
        return paymentForm;
    }

    public void setPaymentForm(String paymentForm) {
        this.paymentForm = paymentForm;
    }

    public Date getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Date orderDate) {
        this.orderDate = orderDate;
    }

    public Date getDeliveryDate() {
        return deliveryDate;
    }

    public void setDeliveryDate(Date deliveryDate) {
        this.deliveryDate = deliveryDate;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public double getTotalPrice() {
        return totalPrice;
    }

    public void setTotalPrice(double totalPrice) {
        this.totalPrice = totalPrice;
    }
    
    @Override
    public String toString() {
        return "OrderHaveTotal{" + "orderID=" + orderID + ", customer=" + customer + ", deliveryAddress=" + deliveryAddress + ", paymentForm=" + paymentForm + ", orderDate=" + orderDate + ", deliveryDate=" + deliveryDate + ", status=" + status + ", totalPrice=" + totalPrice + '}';
    }
    
    public int getCustomerID() {
        return customer.getCustomerID();
    }
    
    
}
