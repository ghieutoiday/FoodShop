package model;

import java.util.ArrayList;
import java.util.List;

public class Cart {

    private List<CartItem> items = new ArrayList<>();

    public void addItem(Product product, int quantity) {
        for (CartItem item : items) {
            if (item.getProduct().getProductID() == product.getProductID()) {
                item.increaseQuantity(quantity);
                return;
            }
        }
        items.add(new CartItem(product, quantity));
    }

    public List<CartItem> getAllItems() {
        return new ArrayList<>(items);
    }

    public void removeItem(int productID) {
        items.removeIf(item -> item.getProduct().getProductID() == productID);
    }

    public double getTotalPrice() {
        double total = 0;
        for (CartItem item : items) {
            total += item.getProduct().getUnitPrice() * item.getQuantity();
        }
        return total;
    }

    public void updateItem(int productID, int quantity) {
        for (CartItem item : items) {
            if (item.getProduct().getProductID() == productID) {
                if (quantity > 0) {
                    item.setQuantity(quantity);
                } else {
                    items.remove(item);
                }
                return;
            }
        }
    }
}
