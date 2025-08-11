/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

/**quoc
 *
 * @author Computer
 */
public class OrderDetail {

    private Order order;
    private Product product;
    private double unitPrice;
    private int quantity;

    public OrderDetail() {
    }

    public OrderDetail(Order order, Product product, double unitPrice, int quantity) {
        this.order = order;
        this.product = product;
        this.unitPrice = unitPrice;
        this.quantity = quantity;
    }

    public Order getOrder() {
        return order;
    }

    public void setOrder(Order order) {
        this.order = order;
    }

    public Product getProduct() {
        return product;
    }

    public void setProduct(Product product) {
        this.product = product;
    }

    public double getUnitPrice() {
        return unitPrice;
    }

    public void setUnitPrice(double unitPrice) {
        this.unitPrice = unitPrice;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public int getOrderID() {
        return order.getOrderID();
    }
    
    public String getProductName() {
        return product.getProductName();
    }
    
    public String getProductImg() {
        return product.getImgURL();
    }
    
    @Override
    public String toString() {
        return "OrderDetail{" + "order=" + order + ", product=" + product + ", unitPrice=" + unitPrice + ", quantity=" + quantity + '}';
    }
}

