package com.nit.Service;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Service;

import com.nit.Entity.CartItem;
@Service
public class CartService {

    public List<CartItem> addItem(List<CartItem> cart, CartItem newItem) {

        if (cart == null) {
            cart = new ArrayList<>();
        }

        for (CartItem item : cart) {
            if (item.getFoodId() == newItem.getFoodId()) {
                item.setQuantity(item.getQuantity() + 1);
                return cart;
            }
        }

        cart.add(newItem);
        return cart;
    }

    public double calculateTotal(List<CartItem> cart) {
        double total = 0;
        for (CartItem item : cart) {
            total += item.getTotal();
        }
        return total;
    }
}

